"""Exact third-order jets for the positive full-excursion work obstruction.

One fixed physical model, no search, floats, quadrature, intervals or solver.
The positive-near-zero conclusion is justified by the analytic proof.
"""

import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


N = 3


class Jet:
    def __init__(self, coefficients):
        values = tuple(F(v) for v in coefficients)
        self.c = (values+(F(0),)*(N+1))[:N+1]

    @staticmethod
    def of(value):
        return value if isinstance(value, Jet) else Jet((F(value),))

    def __add__(self, other):
        other = Jet.of(other)
        return Jet(tuple(a+b for a, b in zip(self.c, other.c)))

    __radd__ = __add__

    def __neg__(self):
        return Jet(tuple(-a for a in self.c))

    def __sub__(self, other):
        return self+-Jet.of(other)

    def __rsub__(self, other):
        return Jet.of(other)+-self

    def __mul__(self, other):
        other = Jet.of(other)
        return Jet(tuple(sum(self.c[i]*other.c[n-i] for i in range(n+1))
                         for n in range(N+1)))

    __rmul__ = __mul__

    def inverse(self):
        assert self.c[0] != 0
        out = [1/self.c[0]]
        for n in range(1, N+1):
            out.append(-sum(self.c[i]*out[n-i] for i in range(1, n+1))/self.c[0])
        return Jet(tuple(out))

    def __truediv__(self, other):
        return self*Jet.of(other).inverse()

    def __rtruediv__(self, other):
        return Jet.of(other)*self.inverse()

    def log_unit(self):
        assert self.c[0] == 1
        z = self-1
        return z-z*z/2+z*z*z/3


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    assert not args.output.exists()
    started = datetime.now(timezone.utc).isoformat()
    k, c, rho = (F(22, 3), F(2, 3)), (F(1, 2), F(1, 2)), F(16, 9)
    a = rho/(1+rho)
    P = tuple(kk/(1+kk) for kk in k)
    p = sum(cc*pp for cc, pp in zip(c, P))
    assert p == a == F(16, 25)
    mu = sum(cc*(pp-p)**2 for cc, pp in zip(c, P))/(p*(1-p))
    assert mu == F(1, 4)
    conditional = [tuple(cc*pp/p for cc, pp in zip(c, P)),
                   tuple(cc*(1-pp)/(1-p) for cc, pp in zip(c, P))]
    variances = []
    for weights in conditional:
        mean = sum(w*pp for w, pp in zip(weights, P))
        variances.append(sum(w*(pp-mean)**2 for w, pp in zip(weights, P)))
    gamma = variances[1]-variances[0]
    assert variances == [F(99, 2000), F(4, 125)] and gamma == F(-7, 400)

    def physical(x, y):
        weights = [cc*(1+kk*y)/((1+kk*x)*(1+kk*x)) for cc, kk in zip(c, k)]
        return rho*sum(weights)/sum(kk*ww for kk, ww in zip(k, weights))

    theta = Jet((0, 1))
    scalars = [(1+theta).inverse(), 1+theta]
    for _ in range(6):
        scalars.append(physical(scalars[-1], scalars[-2]))
    logstates = [z.log_unit() for z in scalars]
    coefficients = [z.c[1] for z in logstates]
    expected = [F(-1), F(1), F(3, 4), F(1, 8), F(-1, 8), F(-3, 32), F(-1, 64), F(1, 64)]
    assert coefficients == expected
    b = [expected[i+1]-expected[i] for i in range(7)]
    cubic_sum = sum(b[i]*b[i]*b[i+1] for i in range(6))
    assert cubic_sum == F(-148701, 131072)
    work = Jet((0,))
    defects = []
    for n in range(6):
        previous, current, new = scalars[n:n+3]
        Tp, Tc, Tn = physical(previous, previous), physical(current, current), physical(new, new)
        defect = (new*Tp/(Tc*Tc)).log_unit()
        velocity = (Tn/Tc).log_unit()
        assert defect.c[0] == defect.c[1] == 0
        assert defect.c[2] == gamma*b[n]*b[n]
        assert velocity.c[1] == mu*b[n+1]
        defects.append([str(v) for v in defect.c])
        work = work+defect*velocity
    leading = F(1040907, 209715200)
    assert work.c == (0, 0, 0, leading)
    assert leading == gamma*mu*cubic_sum and leading > 0
    repo = Path(__file__).resolve().parents[3]
    proof = repo/'proofs/2xn/threshold_jump_energy/POSITIVE_EXCURSION_WORK.md'
    out = {
        'status': 'PASS exact full-excursion signed-work Taylor coefficient',
        'started_utc': started, 'stopped_utc': datetime.now(timezone.utc).isoformat(),
        'arithmetic': 'Unbounded Fraction jets modulo theta^4; raw rational physical recurrence and unit logarithms',
        'physical_ratios': [str(v) for v in k], 'column_masses': [str(v) for v in c],
        'row_masses': [str(a), str(1-a)], 'rho': str(rho), 'fixed_scalar': '1',
        'mu_at_fixed': str(mu), 'conditional_variances': [str(v) for v in variances],
        'gamma': str(gamma), 'linear_log_phases': [str(v) for v in coefficients],
        'cubic_velocity_sum': str(cubic_sum), 'work_coefficients': [str(v) for v in work.c],
        'defect_coefficients': defects, 'recurrence_steps': 6, 'jet_order': N,
        'proof_sha256': hashlib.sha256(proof.read_bytes()).hexdigest(),
        'checker_sha256': hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        'solver_checks': 0, 'searches': 0, 'quadrature_calls': 0,
        'scope': 'Strictly positive signed injection over a complete upper/lower excursion for sufficiently small valid starts of one already-convergent2x2 model. No explicit finite theta, energy-increase, periodic-orbit, divergence or global-convergence claim.'
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps({key: out[key] for key in ['status', 'started_utc', 'stopped_utc', 'work_coefficients', 'solver_checks']}))


if __name__ == '__main__':
    main()
