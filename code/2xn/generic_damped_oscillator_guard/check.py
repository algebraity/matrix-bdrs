"""Exact no-solver audit of the generic restoring-oscillator construction.

The finite graph and all rational construction margins are checked here.
The companion proof supplies the explicit smooth interpolation and bump
estimates. No physical BDRS representation or solver result is inferred.
"""

import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
from hashlib import sha256
import json
from pathlib import Path


def now():
    return datetime.now(timezone.utc).isoformat()


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def sign(q):
    return (q > 0) - (q < 0)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    if args.output.exists():
        raise FileExistsError(args.output)
    started = now()
    root = Path(__file__).resolve().parents[3]
    rel = 'results/2xn/generic_damped_oscillator_guard/'
    params = json.loads((root / rel / 'CURATED_INPUT.json').read_text())
    proposal_path = root / rel / 'SAT_PROPOSAL.json'
    proposal = json.loads(proposal_path.read_text())
    proposal_source = root / rel / 'PROPOSAL_SOURCE.py'
    assert digest(proposal_path) == params['original_proposal_sha256']
    assert digest(proposal_source) == proposal['source_sha256']
    assert proposal['single_proposal_check'] is True
    assert proposal['variables'] == 8 and proposal['assertions'] == 45
    assert proposal['logic'] == 'QF_LRA'
    # The old proposal/source are read only as provenance and exact data.
    # This program does not import or execute its solver source.
    t = F(params['theta'])
    assert t == F(99, 100) == F(proposal['theta'])
    positive = list(map(F, params['positive_word']))
    assert len(positive) == 8 and min(positive) > 0
    original = list(map(F, proposal['positive_word']))
    assert len(original) == 8
    denominator = params['denominator']
    assert denominator == 10000
    for a, b in zip(original, positive):
        assert abs(a - b) <= F(1, 2 * denominator)

    word = positive + [-x for x in positive]
    n = len(word)
    inputs = [(1+t)*word[(i-1) % n]-t*word[(i-2) % n]
              for i in range(n)]
    assert min(inputs[:8]) > 0
    assert all(inputs[i+8] == -inputs[i] for i in range(8))
    assert all(word[i+8] == -word[i] for i in range(8))
    assert all(inputs[i] > word[i] > 0 for i in range(8))
    pairwise_comparisons = 0
    for i in range(n):
        for j in range(n):
            assert sign(inputs[i]-inputs[j]) == sign(word[i]-word[j])
            pairwise_comparisons += 1
    knots = sorted(zip(inputs[:8], word[:8]))
    assert len(set(u for u, _ in knots)) == len(knots)
    displayed = [(999986, 28), (1002644, 10000), (1026209, 10184),
                 (1039782, 10370), (1050655, 10479), (1058927, 10561),
                 (1127957, 10616), (1992772, 10643)]
    assert knots == [(F(u, 10**6), F(v, 10**4)) for u, v in displayed]
    assert min(u-v for u, v in knots) == F(661, 250000)
    secants = [(knots[i+1][1]-knots[i][1]) /
               (knots[i+1][0]-knots[i][0]) for i in range(7)]
    radial = knots[0][1] / knots[0][0]
    assert min([radial] + secants) == F(1400, 499993)
    epsilon = min([F(1), radial] + secants) / 8
    assert epsilon == F(175, 499993) and 0 < epsilon <= F(1, 8)
    anchor = (knots[0][0]/2, epsilon*knots[0][0]/2)
    assert anchor == (F(499993, 10**6), F(175, 10**6))
    smooth_knots = [anchor] + knots
    gap = min(u-v for u, v in smooth_knots)
    assert gap > 0
    smooth_intervals = []
    for (u0, v0), (u1, v1) in zip(smooth_knots, smooth_knots[1:]):
        length, rise = u1-u0, v1-v0
        slope = rise/length
        delta = min(F(1, 8), gap/(32*rise))
        assert length > 0 and rise > 0 and slope > epsilon
        assert 0 < delta <= F(1, 8)
        assert 1-2*delta > 0
        assert 4*delta*rise <= gap/8
        smooth_intervals.append({
            'left_input': str(u0), 'right_input': str(u1),
            'rise': str(rise), 'slope': str(slope),
            'smoothing_delta': str(delta),
            'uniform_interpolation_error_bound': str(4*delta*rise),
        })

    def piecewise_rational_d(x):
        if x < 0:
            return -piecewise_rational_d(-x)
        previous = (F(0), F(0))
        for current in knots:
            u0, v0 = previous
            u1, v1 = current
            if x <= u1:
                return v0+(v1-v0)*(x-u0)/(u1-u0)
            previous = current
        u, v = knots[-1]
        s = x-u
        return v+F(1, 4)*s/(1+s)

    # A separate implementation evaluates the direct rational interpolant,
    # rather than using membership of the required graph as its definition.
    recurrence_checks = 0
    for i in range(n):
        assert piecewise_rational_d(inputs[i]) == word[i]
        assert piecewise_rational_d(word[i]+t*(word[i]-word[(i-1) % n])) \
            == word[(i+1) % n]
        recurrence_checks += 2
    # Off-knot exact controls exercise segment and tail orientation only.
    # Universal sign/monotonicity and smooth existence are proved in the MD.
    test_points = [F(0)]
    previous = F(0)
    for u, _ in knots:
        test_points.extend([previous+(u-previous)*F(k, 7) for k in range(1, 8)])
        previous = u
    test_points.extend(knots[-1][0]+F(k, 5) for k in range(1, 31))
    for x in test_points:
        assert piecewise_rational_d(-x) == -piecewise_rational_d(x)
        if x > 0:
            assert 0 < piecewise_rational_d(x) < x
    ordered_controls = sorted(set(test_points))
    assert all(piecewise_rational_d(a) < piecewise_rational_d(b)
               for a, b in zip(ordered_controls, ordered_controls[1:]))

    velocities = [word[i]-word[(i-1) % n] for i in range(n)]
    minimum_velocity = min(map(abs, velocities))
    assert minimum_velocity == F(27, 10000)
    reflection_delta = F(params['reflection_bump_radius'])
    assert reflection_delta == minimum_velocity/2 == F(27, 20000)
    assert all(abs(v) > reflection_delta for v in velocities)
    # At every prescribed cycle velocity, the compact bump and all of its
    # derivatives vanish, so the smooth patch has these exact rational jets.
    assert F(99, 100)-F(6, 100) == F(93, 100) > 0
    for factor in [t, F(1)]:
        discriminant = epsilon**2*(1+factor)**2-4*epsilon*factor
        determinant = epsilon*factor
        assert discriminant < 0 and 0 < determinant < 1
    rejected_periods = []
    for period in range(1, n):
        assert any(word[(i+period) % n] != word[i] for i in range(n))
        rejected_periods.append(period)

    sources = [
        'proofs/2xn/generic_damped_oscillator_guard/PROOF.md',
        'code/2xn/generic_damped_oscillator_guard/check.py',
        rel+'CURATED_INPUT.json', rel+'SAT_PROPOSAL.json',
        rel+'PROPOSAL_SOURCE.py',
    ]
    out = {
        'status': 'PASS exact finite generic oscillator realization checks',
        'started_utc': started, 'stopped_utc': now(),
        'arithmetic': 'Unbounded exact Fraction; no floating point or intervals',
        'matrix_size': None,
        'model': 'Generic real scalar pair map, no physical BDRS kernel',
        'period_of_exact_constructed_orbit': 16,
        'theta': str(t), 'positive_word': list(map(str, positive)),
        'positive_inputs_in_word_order': list(map(str, inputs[:8])),
        'sorted_graph_knots': [{'input': str(u), 'output': str(v)} for u, v in knots],
        'pairwise_order_comparisons': pairwise_comparisons,
        'exact_recurrence_checks': recurrence_checks,
        'piecewise_control_points': len(test_points),
        'all_smaller_periods_rejected': rejected_periods,
        'minimum_positive_restoring_gap': str(min(u-v for u, v in knots)),
        'epsilon_for_smooth_construction': str(epsilon),
        'smooth_anchor': list(map(str, anchor)),
        'minimum_anchor_and_graph_gap': str(gap),
        'smooth_intervals': smooth_intervals,
        'minimum_absolute_cycle_velocity': str(minimum_velocity),
        'reflection_bump_radius': str(reflection_delta),
        'smooth_reflection_derivative_lower_bound': '93/100',
        'local_jacobian_discriminants': {
            str(f): str(epsilon**2*(1+f)**2-4*epsilon*f) for f in [t, F(1)]
        },
        'smooth_realization_status': 'Explicit analytic integral/bump construction in proof; finite rational parameters audited here',
        'solver_called_by_this_checker': False,
        'solver_variables': 0, 'solver_assertions': 0,
        'proposal_provenance': {
            'solver': proposal['solver'], 'version': proposal['version'],
            'logic': proposal['logic'], 'variables': proposal['variables'],
            'assertions': proposal['assertions'],
            'started_utc': proposal['started_utc'], 'stopped_utc': proposal['stopped_utc'],
            'verdict': 'SAT proposal only; graph and realization checked separately',
        },
        'source_hashes': {p: digest(root/p) for p in sources},
        'scope': 'Generic insufficiency of separate restoring-diagonal and damped-reflection assumptions. No positive matrix, physical orbit, BDRS nonconvergence theorem, query mutation or global convergence conclusion.',
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps({k: out[k] for k in ['status', 'started_utc', 'stopped_utc',
        'period_of_exact_constructed_orbit', 'pairwise_order_comparisons',
        'exact_recurrence_checks', 'epsilon_for_smooth_construction',
        'minimum_absolute_cycle_velocity', 'solver_called_by_this_checker']}))


if __name__ == '__main__':
    main()
