#!/usr/bin/env python3
"""Exact source checks for every-size distinct conic-row extensions.

Reconstructs physical posterior/calibration data, center J/C defect,
leading determinant, row/triple minors, source contrast and explicit
extension constants. No production, emitter or other checker import.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from itertools import permutations
import json
from pathlib import Path
import sys


def det(matrix):
    n = len(matrix)
    answer = Q(0)
    for sigma in permutations(range(n)):
        term = Q((-1)**sum(sigma[i] > sigma[j] for i in range(n) for j in range(i+1,n)))
        for i in range(n):
            term *= matrix[i][sigma[i]]
        answer += term
    return answer


def main():
    sys.set_int_max_str_digits(0)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("packet",type=Path)
    parser.add_argument("--sha256",required=True)
    parser.add_argument("--preconditioner-bound",type=int,required=True)
    parser.add_argument("--contrast-log2",type=int,required=True)
    parser.add_argument("--output",type=Path,required=True)
    args = parser.parse_args()
    started = datetime.now(timezone.utc).isoformat()
    raw = args.packet.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == args.sha256
    data = json.loads(raw)
    m,n = data["shape"]
    p,D = data["period"],data["unknowns"]
    K = [list(map(Q,row)) for row in data["kernel"]]
    r,c = list(map(Q,data["row_marginals"])),list(map(Q,data["column_marginals"]))
    s = [list(map(Q,row)) for row in data["phase_centers"]]
    R,delta,eps = Q(data["normalized_shooting_radius"]),Q(1,10**38),Q(1,2**48)
    N = Q(args.preconditioner_bound)
    assert D == p*(n-1) and p == 6 and m >= n >= 3 and N >= 1
    assert len(K) == len(r) == m and len(c) == n and len(s) == p
    assert all(len(row) == n and min(row) > 0 and sum(row) == 1 for row in K)
    assert min(r) > 0 and sum(r) == 1 and c == [Q(1,n)]*n
    assert all(len(row) == n and min(row) > 0 and row[-1] == 1 for row in s)
    assert R == Q(1,10**20) <= Q(1,100)
    L = data["dyadic_scale"]
    assert L == 2**64
    pi,wi,C = [data[k] for k in ("dyadic_row_posterior_numerators","dyadic_column_posterior_numerators","dyadic_inverse_numerators")]
    for t in range(p):
        z = [s[t][j]**2/s[(t-1)%p][j] for j in range(n)]
        a = [[K[i][j]*z[j] for j in range(n)] for i in range(m)]
        P = [[x/sum(row) for x in row] for row in a]
        H = [sum(r[i]*P[i][j] for i in range(m)) for j in range(n)]
        W = [[r[i]*P[i][j]/H[j] for j in range(n)] for i in range(m)]
        A = [(c[j]/c[-1])*H[-1]*z[j]/(H[j]*z[-1]*s[(t+1)%p][j]) for j in range(n-1)]
        assert P == [list(map(Q,row)) for row in data["row_posteriors"][t]]
        assert W == [list(map(Q,row)) for row in data["column_posteriors"][t]]
        assert A == list(map(Q,data["one_step_center_ratios"][t]))
        assert all(0 < a <= 2 and abs(a-1) < delta for a in A)
        for i in range(m):
            for j in range(n):
                assert 0 <= pi[t][i][j] <= L and 0 <= wi[t][i][j] <= L
                assert abs(P[i][j]-Q(pi[t][i][j],L)) <= eps
                assert abs(W[i][j]-Q(wi[t][i][j],L)) <= eps
    J = [[0]*D for _ in range(D)]
    for t in range(p):
        for j in range(n-1):
            for h in range(n-1):
                b = sum((wi[t][i][j]-wi[t][i][-1])*pi[t][i][h] for i in range(m))
                J[(n-1)*t+j][(n-1)*t+h] += 2*b
                J[(n-1)*t+j][(n-1)*((t-1)%p)+h] -= b
            J[(n-1)*t+j][(n-1)*((t+1)%p)+j] -= L**2
    E = [[int(i == j)*L**3-sum(C[i][h]*J[h][j] for h in range(D)) for j in range(D)] for i in range(D)]
    Cnorm = Q(max(sum(map(abs,row)) for row in C),L)
    Enorm = Q(max(sum(map(abs,row)) for row in E),L**3)
    assert Cnorm <= N and Enorm <= Q(1,10**6)
    entry_error = 4*delta+2*m*(2+2*n)*eps
    assert entry_error <= Q(1,10**10)
    kappa = Q(1,10**6)+N*D*(Q(1,10**10)+8000*R)
    eta = Q(1,10**30)
    assert kappa <= Q(1,4) and N*delta <= eta <= R/16
    leading = det([row[:n] for row in K[:n]])
    assert leading != 0
    pairs = []
    for i in range(m):
        for j in range(i):
            value = K[i][0]*K[j][1]-K[i][1]*K[j][0]
            assert value != 0
            pairs.append({"rows":[i,j],"minor":str(value)})
    triples = []
    for i in range(2,m):
        value = det([K[0][:3],K[1][:3],K[i][:3]])
        assert value != 0
        triples.append({"rows":[0,1,i],"columns":[0,1,2],"minor":str(value)})
    ratios = []
    for j in range(n):
        for k in range(j+1,n):
            values = [row[j]/row[k] for row in K]
            imax = max(range(m),key=values.__getitem__)
            imin = min(range(m),key=values.__getitem__)
            ratios.append((values[imax]/values[imin],imax,imin,j,k))
    contrast,imax,imin,j,k = max(ratios)
    assert contrast < 2**args.contrast_log2
    theta = min(r[0],r[1])
    B = 1/theta
    mass = R*theta/(256*N)
    assert 0 < mass < 1 and mass <= 1/(2*B)
    new_kappa = kappa+N*640*mass*B
    new_eta = eta+N*16*mass*B
    assert new_kappa == kappa+Q(5,2)*R <= Q(11,40)
    assert new_eta == eta+R/16 <= R/8
    assert new_eta+new_kappa*R <= Q(2,5)*R < R
    assert new_eta/(1-new_kappa) <= Q(5,29)*R
    result = {"status":"PASS","started_utc":started,"stopped_utc":datetime.now(timezone.utc).isoformat(),
        "source_shape":[m,n],"period":p,"source_control_variables":D,"source_control_radius":str(R),
        "shooting_packet_sha256":args.sha256,"checker_sha256":hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "source_C_norm":str(Cnorm),"source_defect_norm":str(Enorm),"source_entry_error":str(entry_error),
        "source_preconditioner_bound":str(N),"source_contraction_upper":str(kappa),"source_center_displacement_upper":str(eta),
        "leading_full_rank_minor":str(leading),"source_row_pairs":pairs,"forbidden_plane_exclusion_minors":triples,
        "theta_min_r0_r1":str(theta),"B":str(B),"explicit_total_added_row_mass":str(mass),
        "new_contraction_upper":str(new_kappa),"new_center_displacement_upper":str(new_eta),
        "uniform_new_contraction_bound":"11/40","uniform_self_image_radius_fraction":"2/5",
        "root_control_displacement_bound":str(Q(5,29)*R),"source_exact_maximum_crossratio":str(contrast),
        "contrast_attaining_rows":[imax,imin],"contrast_attaining_columns":[j,k],"crossratio_strictly_below_power_of_two":args.contrast_log2,
        "new_row_formula":"(K[0]+t_l*K[1])/(1+t_l), t_l=1/(l+2)",
        "new_mass_formula":"old rows (1-W)*r; each of k>0 new rows W/k; k=0 uses source unchanged",
        "solver":None,"solver_variables":0,"solver_assertions":0,
        "arithmetic":"Unbounded exact integers/Fractions; full physical posterior and signed-minor reconstructions",
        "scope":"Finite prerequisites and constants for the proved conic-row extension for every finite new row count. Actual root-dependent M/start are real; family proof and generic derivative estimates are separate."}
    args.output.write_text(json.dumps(result,indent=2)+"\n")
    print(json.dumps({k:result[k] for k in ("status","started_utc","stopped_utc","source_shape",
          "source_contraction_upper","new_contraction_upper","explicit_total_added_row_mass","checker_sha256")}))


if __name__ == "__main__":
    main()
