#!/usr/bin/env python3
"""Independent exact weighted-column 8192-bit physical/selector packet audit.

No exporter, search or other checker is imported. Physical column weights
are rebuilt from row posterior masses. The dyadic Jacobian is rebuilt by
one directional-selector formula over every control, not sparse blocks.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    sys.set_int_max_str_digits(0)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path)
    parser.add_argument("--shooting-sha", required=True)
    parser.add_argument("--state-sha", required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--norm-bound", type=int, required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    started = datetime.now(timezone.utc).isoformat()
    norm_bound = Q(args.norm_bound)
    assert norm_bound > 0
    folder = args.folder
    sp, st = folder / "shooting_packet.json", folder / "interval_certificate.json"
    cp, rp = folder / "AGENT4_DYADIC_CENTER_PACKET.json", folder / "AGENT4_ROUNDING512_PACKET.json"
    assert sha(sp) == args.shooting_sha and sha(st) == args.state_sha
    data, state, center, rounding = [json.loads(path.read_text()) for path in (sp, st, cp, rp)]
    m, n = data["shape"]
    period, dim, d = data["period"], data["unknowns"], n - 1
    assert dim == period * d and n >= 2 and period >= 2
    assert data["shape"] == state["shape"] and period == state["period"]
    assert data["source_state_certificate_sha256"] == sha(st)
    for key in ("kernel", "row_marginals", "column_marginals"):
        assert data[key] == state[key]
    K = [list(map(Q, row)) for row in data["kernel"]]
    r, c = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    phases = [list(map(Q, row)) for row in data["phase_centers"]]
    assert len(K) == len(r) == m and len(c) == n and len(phases) == period
    assert all(len(row) == n and min(row) > 0 for row in K)
    assert min(r) > 0 and min(c) > 0 and sum(r) == sum(c) == 1
    assert all(sum(row) == 1 for row in K)
    col_num = rounding['column_probability_numerators']
    col_den = rounding['column_probability_denominator']
    assert isinstance(col_den,int) and col_den > 0
    assert len(col_num) == n and all(isinstance(v,int) and v > 0 for v in col_num)
    assert sum(col_num) == col_den and [Q(v,col_den) for v in col_num] == c
    assert all(len(row) == n and min(row) > 0 and row[-1] == 1 for row in phases)
    L, LP = data["dyadic_scale"], rounding["posterior_512_scale"]
    assert L == 2**64 and LP == 2**8192
    assert rounding['posterior_rounding_bits'] == 8192
    assert rounding['posterior_rounding_mode'] == 'nearest'
    assert rounding['schema'] == 'weighted-P8192-H-interval-v1'
    assert norm_bound == 64 and (m,n,period,dim) == (7,5,6,24)
    pi, wi, Cnum = [data[key] for key in ("dyadic_row_posterior_numerators",
                    "dyadic_column_posterior_numerators", "dyadic_inverse_numerators")]
    assert len(pi) == len(wi) == period
    assert all(len(phase) == m and all(len(row) == n and all(isinstance(k, int) and 0 <= k <= L for k in row)
               for row in phase) for phase in pi + wi)
    assert len(Cnum) == dim and all(len(row) == dim and all(isinstance(k, int) for k in row) for row in Cnum)
    eps, delta, radius = Q(1, 2**48), Q(1, 10**38), Q(1, 10**20)
    assert Q(data["posterior_error_upper"]) == Q(1, 2*L)
    assert 0 < Q(data["center_defect_upper"]) <= delta
    assert Q(data["normalized_shooting_radius"]) == radius <= Q(1, 100)
    assert rounding["posterior_64_scale"] == L
    assert rounding["posterior_64_row_numerators"] == pi and rounding["posterior_64_column_numerators"] == wi
    assert Q(rounding["coarse_posterior_error_bound"]) == eps
    assert rounding["posterior_64_error_integer_slack"] == L * eps
    rn, rd = rounding["row_probability_numerators"], rounding["row_probability_denominator"]
    assert [Q(k, rd) for k in rn] == r
    assert [[Q(k, den) for k in row] for row, den in zip(rounding["row_kernel_numerators"],
            rounding["row_kernel_denominators"])] == K
    assert [[Q(a, b) for a, b in zip(rowa, rowb)] for rowa, rowb in zip(
            rounding["phase_center_numerators"], rounding["phase_center_denominators"])] == phases
    max_defect = Q(0)
    for t in range(period):
        z = [phases[t][j]**2 / phases[(t-1) % period][j] for j in range(n)]
        assert [Q(k, rounding["phase_input_denominators"][t])
                for k in rounding["phase_input_numerators"][t]] == z
        masses = [[K[i][j] * z[j] for j in range(n)] for i in range(m)]
        P = [[x/sum(row) for x in row] for row in masses]
        H = [sum(r[i]*P[i][j] for i in range(m)) for j in range(n)]
        W = [[r[i]*P[i][j]/H[j] for j in range(n)] for i in range(m)]
        T = [(c[j]/c[-1])*z[j]/z[-1]/phases[(t+1) % period][j] for j in range(d)]
        A = [T[j]*H[-1]/H[j] for j in range(d)]
        assert P == [list(map(Q, row)) for row in data["row_posteriors"][t]]
        assert W == [list(map(Q, row)) for row in data["column_posteriors"][t]]
        assert A == list(map(Q, data["one_step_center_ratios"][t]))
        assert all(sum(row) == 1 and min(row) > 0 for row in P)
        assert all(sum(W[i][j] for i in range(m)) == 1 for j in range(n))
        assert all(0 < a <= 2 and abs(a-1) < delta for a in A)
        max_defect = max(max_defect, max(abs(a-1) for a in A))
        p512 = rounding["posterior_512_numerators"][t]
        assert all(1 <= k <= LP for row in p512 for k in row)
        assert [sum(rn[i]*p512[i][j] for i in range(m)) for j in range(n)] == rounding[
                "row_mass_times_posterior_512_column_sums"][t]
        hn = rounding["row_mass_times_posterior_512_column_sums"][t]
        assert min(hn) > rd
        for i in range(m):
            assert [Q(k, rounding["posterior_exact_denominators"][t][i]) for k in rounding[
                "posterior_exact_numerators"][t][i]] == P[i]
            for j in range(n):
                k = p512[i][j]
                assert abs(P[i][j]-Q(k,LP)) <= Q(1,2*LP)
                assert abs(P[i][j]-Q(pi[t][i][j],L)) <= Q(1,2*L)
                assert abs(W[i][j]-Q(wi[t][i][j],L)) <= Q(1,2*L)
                plo, phi = Q(k-1,LP), Q(k+1,LP)
                wlo, whi = Q(rn[i]*(k-1),hn[j]+rd), Q(rn[i]*(k+1),hn[j]-rd)
                assert plo <= P[i][j] <= phi and wlo <= W[i][j] <= whi
                assert Q(pi[t][i][j],L)-eps <= plo and phi <= Q(pi[t][i][j],L)+eps
                assert Q(wi[t][i][j],L)-eps <= wlo and whi <= Q(wi[t][i][j],L)+eps
        for j in range(d):
            nt = rounding['center_ratio_prefactor_numerators'][t][j]
            dt = rounding['center_ratio_prefactor_denominators'][t][j]
            zz = rounding['phase_input_numerators'][t]
            nextq = phases[(t+1)%period][j]
            assert nt*col_num[-1]*zz[-1]*nextq.numerator == dt*col_num[j]*zz[j]*nextq.denominator
            assert Q(rounding["center_ratio_prefactor_numerators"][t][j],
                     rounding["center_ratio_prefactor_denominators"][t][j]) == T[j]
            alo = T[j]*Q(hn[-1]-rd,hn[j]+rd)
            ahi = T[j]*Q(hn[-1]+rd,hn[j]-rd)
            assert 1-delta <= alo <= A[j] <= ahi <= 1+delta
    assert max_defect == Q(data["actual_max_center_defect"])
    assert max_defect <= Q(data["center_defect_upper"])

    # Different reconstruction from the phase-block exporter: contract the
    # directional selector with every row probability, for every control.
    J = [[0]*dim for _ in range(dim)]
    for t in range(period):
        for j in range(d):
            for h in range(dim):
                ht, hj = divmod(h,d)
                raw = [sum(pi[t][i][l]*(2*int(ht == t and hj == l)-int(ht == (t-1)%period and hj == l))
                           for l in range(n)) for i in range(m)]
                J[d*t+j][h] = sum((wi[t][i][j]-wi[t][i][-1])*raw[i] for i in range(m))
                J[d*t+j][h] -= L**2*int(ht == (t+1)%period and hj == j)
    E = [[L**3*int(i == j)-sum(Cnum[i][h]*J[h][j] for h in range(dim))
          for j in range(dim)] for i in range(dim)]
    assert center["preconditioner_numerators"] == Cnum
    assert center["jacobian_numerators"] == J and center["defect_numerators"] == E
    assert center["preconditioner_scale"] == L and center["jacobian_scale"] == L**2 and center["defect_scale"] == L**3
    cnorm, enorm = Q(max(sum(map(abs,row)) for row in Cnum),L), Q(max(sum(map(abs,row)) for row in E),L**3)
    assert cnorm == Q(center["actual_preconditioner_infinity_norm"]) < norm_bound
    assert enorm == Q(center["actual_approximate_jacobian_error"]) < Q(1,10**14)
    entry_error = 4*delta+2*m*(2+2*n)*eps
    assert entry_error == Q(center["actual_center_jacobian_entry_error_upper"]) < Q(1,10**10)
    assert entry_error == Q(rounding["coarse_center_jacobian_entry_error_upper"])
    eta = Q(1,10**30)
    kappa = Q(1,10**6)+norm_bound*dim*(Q(1,10**10)+8000*radius)
    assert kappa == Q(center["contraction_upper_from_loose_bounds"]) < Q(1,2)
    assert norm_bound*delta < eta and eta+kappa*radius < radius and eta/(1-kappa) < 2*eta
    pairs = []
    for a in range(period):
        for b in range(a):
            coords = [j for j in range(d) if phases[a][j]*(1-radius) > phases[b][j]*(1+radius)
                      or phases[b][j]*(1-radius) > phases[a][j]*(1+radius)]
            assert coords
            pairs.append([a,b,coords[0]])
    assert pairs == center["all_phase_pairs_separated_on_full_shooting_cube"]
    # Root identity is licensed by the separately checked unique state cube.
    paired = phases[0][:d]+phases[-1][:d]
    state_centers = list(map(Q,state["state_centers"]))
    assert len(state_centers) == 2*d
    pair_errors = [abs(a/b-1) for a,b in zip(paired,state_centers)]
    assert max(pair_errors) < delta
    combined = delta*(1+2*eta)+2*eta
    old_radius = Q(state["normalized_state_radius"])
    assert combined < old_radius
    for packet in (center,rounding):
        assert packet["shooting_packet_sha256"] == sha(sp) and packet["state_packet_sha256"] == sha(st)
        assert packet["shape"] == [m,n] and packet["period"] == period
    result = {"status":"PASS","started_utc":started,"stopped_utc":datetime.now(timezone.utc).isoformat(),
        "shape":[m,n],"period":period,"unknowns":dim,"shooting_packet_sha256":sha(sp),"state_packet_sha256":sha(st),
        "checker_sha256":sha(Path(__file__)),"center_packet_sha256":sha(cp),"rounding_packet_sha256":sha(rp),
        "exact_row_probabilities":period*m*n,"exact_column_probabilities":period*m*n,"exact_calibrations":period*d,
        "P8192_roundings_and_enclosures":period*m*n,"W8192_H_enclosures":period*m*n,"column_probability_integer_binding":True,"weighted_prefactor_cross_controls":period*d,
        "all_Jhat_C_E_entries_exactly_matched":dim*dim,"C_infinity_norm":str(cnorm),"preconditioner_bound":str(norm_bound),"I_minus_C_Jhat_norm":str(enorm),
        "coarse_center_entry_error":str(entry_error),"contraction_upper":str(kappa),"strict_self_map":True,
        "shooting_root_control_error_bound":str(2*eta),"phase_pairs_separated":pairs,
        "phase_pair_center_ratio_errors":list(map(str,pair_errors)),"same_model_root_inclusion_bound":str(combined),
        "inside_state_uniqueness_cube":True,"arithmetic":"Unbounded exact integers and Fraction interval endpoints",
        "solver":None,"solver_variables":0,"solver_assertions":0,
        "scope":"Exact physical/center/rounding/phase and root-inclusion data. Root existence follows from the separately proved Banach theorem; identity uses separately checked state uniqueness. No stability or identity with a different physical model."}
    args.output.write_text(json.dumps(result,indent=2)+"\n")
    print(json.dumps({k:result[k] for k in ("status","started_utc","stopped_utc","shape","unknowns",
          "checker_sha256","contraction_upper","inside_state_uniqueness_cube")}))


if __name__ == "__main__":
    main()
