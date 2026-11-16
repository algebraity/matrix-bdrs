"""Independent exact physical-mass and automatic-derivative controls.

Imports neither the production checker nor any search code. No solver runs.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path


class Dual:
    def __init__(self, value, dx=0, dy=0):
        self.v, self.dx, self.dy = map(Q, (value, dx, dy))

    @staticmethod
    def lift(value):
        return value if isinstance(value, Dual) else Dual(value)

    def __add__(self, other):
        b = self.lift(other)
        return Dual(self.v+b.v, self.dx+b.dx, self.dy+b.dy)

    __radd__ = __add__

    def __neg__(self):
        return Dual(-self.v, -self.dx, -self.dy)

    def __sub__(self, other):
        return self+-self.lift(other)

    def __rsub__(self, other):
        return self.lift(other)+-self

    def __mul__(self, other):
        b = self.lift(other)
        return Dual(self.v*b.v, self.dx*b.v+self.v*b.dx,
                    self.dy*b.v+self.v*b.dy)

    __rmul__ = __mul__

    def __truediv__(self, other):
        b = self.lift(other)
        assert b.v != 0
        return Dual(self.v/b.v, (self.dx*b.v-self.v*b.dx)/b.v**2,
                    (self.dy*b.v-self.v*b.dy)/b.v**2)

    def __rtruediv__(self, other):
        return self.lift(other)/self


def raw(k, mass, x, y, rho):
    # Literal column response from K=(k;1), with no component formula.
    terms = [c*(1+a*y)/((1+a*x)*(1+a*x))
             for a, c in zip(k, mass)]
    denominator = sum(a*t for a, t in zip(k, terms))
    return rho*sum(terms)/denominator, denominator


def mm(a, b):
    return [[sum(a[i][h]*b[h][j] for h in range(2))
             for j in range(2)] for i in range(2)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    start = datetime.now(timezone.utc).isoformat()
    fixtures = [
        ([Q(1,4), Q(1), Q(4)], [Q(2,7), Q(3,7), Q(2,7)], Q(1)),
        ([Q(1,4), Q(1,4), Q(3,2), Q(4)],
         [Q(1,14), Q(1,7), Q(1,7), Q(9,14)], Q(2)),
        ([Q(1,19), Q(19)], [Q(1,2)]*2, Q(1)),
        ([Q(9,11), Q(11,9)], [Q(1,2)]*2, Q(1)),
        ([Q(5), Q(5), Q(5)], [Q(1,9), Q(2,9), Q(2,3)], Q(3,7)),
        ([Q(1,128), Q(1,7), Q(3), Q(2)**40],
         [Q(1,11), Q(2,11), Q(3,11), Q(5,11)], Q(17,13)),
    ]
    components_checked = transitions_checked = singleton_entries = 0
    for k, mass, star in fixtures:
        rho = star*sum(c*a/(1+a*star) for a,c in zip(k,mass)) / sum(
            c/(1+a*star) for a,c in zip(k,mass))
        h = [(a*star-rho)/(1+a*star) for a in k]
        assert sum(c*v for c,v in zip(mass,h)) == 0
        lo = [i for i,v in enumerate(h) if v < 0]
        hi = [i for i,v in enumerate(h) if v > 0]
        total = sum(mass[j]*h[j] for j in hi)
        components = []
        for i in lo:
            for j in hi:
                # Marginal-product transport, expressed directly in masses.
                ci = mass[i]*mass[j]*h[j]/total
                cj = -mass[i]*mass[j]*h[i]/total
                assert ci > 0 and cj > 0 and ci*h[i]+cj*h[j] == 0
                components.append(((i,j),(ci,cj)))
        for i,v in enumerate(h):
            if v == 0:
                components.append(((i,),(mass[i],)))
                singleton_entries += 1
        assert components
        recovered = [Q(0)]*len(k)
        for ids, cs in components:
            kk = [k[i] for i in ids]
            for i,c in zip(ids,cs):
                recovered[i] += c
            fixed,_ = raw(kk,cs,star,star,rho)
            assert fixed == star
            components_checked += 1
        assert recovered == mass
        for x,y in [(Q(1,17),Q(31)),(Q(13,2),Q(2,19)),(star,star),
                    (star,Q(2)*star),(Q(2)**-20,Q(2)**-26)]:
            actual,denominator = raw(k,mass,x,y,rho)
            weighted,den_sum = Q(0),Q(0)
            for ids,cs in components:
                f,d = raw([k[i] for i in ids],cs,x,y,rho)
                assert d > 0
                weighted += d*f
                den_sum += d
            assert den_sum == denominator and weighted/den_sum == actual
            transitions_checked += 1
    derivatives = []
    for a,mu in [(Q(1,19),Q(81,100)),(Q(9,11),Q(1,100))]:
        f,_ = raw([a,1/a],[Q(1,2)]*2,Dual(1,1,0),Dual(1,0,1),Q(1))
        # At x=y=F=1 these are also the two logarithmic derivatives.
        assert (f.v,f.dx,f.dy) == (Q(1),2*mu,-mu)
        derivatives.append([[f.dx,f.dy],[Q(1),Q(0)]])
    product = mm(mm(derivatives[0],derivatives[0]),derivatives[1])
    trace = product[0][0]+product[1][1]
    determinant = product[0][0]*product[1][1]-product[0][1]*product[1][0]
    assert trace == -Q(80757,62500)
    assert determinant == Q(6561,1000000)
    assert 1+trace+determinant == -Q(285551,1000000)
    root = Path(__file__).resolve().parents[3]
    manifest_path = root/'results/2xn/balanced_two_atom_decomposition/SOURCE_MANIFEST.json'
    manifest_bytes = manifest_path.read_bytes()
    manifest = json.loads(manifest_bytes)
    observed = {}
    for p,expected in manifest['files'].items():
        observed[p] = hashlib.sha256((root/p).read_bytes()).hexdigest()
        assert observed[p] == expected
    record = {
        'status':'PASS independent exact balanced two-atom audit',
        'started_utc':start,'stopped_utc':datetime.now(timezone.utc).isoformat(),
        'arithmetic':'Unbounded exact Fraction, automatic dual derivatives',
        'fixtures':len(fixtures),'balanced_components':components_checked,
        'actual_raw_map_identities':transitions_checked,
        'retained_zero_balance_entries':singleton_entries,
        'local_log_derivatives':derivatives,'switched_trace':trace,
        'switched_determinant':determinant,
        'characteristic_at_minus_one':1+trace+determinant,
        'source_manifest_sha256':hashlib.sha256(manifest_bytes).hexdigest(),
        'source_hashes':observed,
        'auditor_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        'solver_checks':0,
        'scope':'Pointwise physical mass decomposition and local arbitrary-switching obstruction; no fixed-model bad orbit or global convergence theorem.',
    }
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record,indent=2,default=str)+'\n')
    print(json.dumps({k:v for k,v in record.items() if k not in
                      ['source_hashes','local_log_derivatives']},default=str))


if __name__ == '__main__':
    main()
