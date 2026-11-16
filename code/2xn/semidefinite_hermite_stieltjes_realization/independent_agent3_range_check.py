#!/usr/bin/env python3
"""Exact nonorthogonal range-resolvent checks, including singular Hermite pencils."""
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


def dot(u, v):
    return sum((a*b for a, b in zip(u, v)), F(0))


def solve(A, b):
    rows = [list(row)+[value] for row, value in zip(A, b)]
    for j in range(len(rows)):
        pivot = next(i for i in range(j, len(rows)) if rows[i][j])
        rows[j], rows[pivot] = rows[pivot], rows[j]
        scale = rows[j][j]
        rows[j] = [a/scale for a in rows[j]]
        for i in range(len(rows)):
            if i != j:
                scale = rows[i][j]
                rows[i] = [a-scale*b for a, b in zip(rows[i], rows[j])]
    return [row[-1] for row in rows]


def column_basis(A):
    rows = [list(row) for row in A]
    pivots = []
    for j in range(len(rows[0])):
        pivot = next((i for i in range(len(pivots), len(rows)) if rows[i][j]), None)
        if pivot is None:
            continue
        h = len(pivots)
        rows[h], rows[pivot] = rows[pivot], rows[h]
        scale = rows[h][j]
        rows[h] = [a/scale for a in rows[h]]
        for i in range(len(rows)):
            if i != h:
                scale = rows[i][j]
                rows[i] = [a-scale*b for a, b in zip(rows[i], rows[h])]
        pivots.append(j)
        if len(pivots) == len(rows):
            break
    return [[row[j] for j in pivots] for row in A]


def restrict(M, Z):
    n, r = len(M), len(Z[0])
    return [[sum(Z[i][a]*M[i][j]*Z[j][b] for i in range(n) for j in range(n))
             for b in range(r)] for a in range(r)]


def positive_pivots(M):
    rows = [list(row) for row in M]
    for j in range(len(rows)):
        pivot = rows[j][j]
        assert pivot > 0
        for i in range(j+1, len(rows)):
            for h in range(j+1, len(rows)):
                rows[i][h] -= rows[i][j]*rows[j][h]/pivot


def main():
    root = Path(__file__).resolve().parents[3]
    directory = root/'results/2xn/semidefinite_hermite_stieltjes_realization'
    started = datetime.now(timezone.utc).isoformat()
    manifest = json.loads((directory/'SOURCE_MANIFEST.json').read_text())
    sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
    for path, expected in manifest['files'].items():
        assert sha(root/path) == expected, path
    supports = [[F(3)], [F(1, 3), F(7)], [F(1, 3), F(1, 3), F(7)],
                [F(1, 4), F(2), F(16)], [F(1, 8), F(1), F(4), F(32), F(128)]]
    records = []
    checks = 0
    for poles in supports:
        raw = [F(2*j+1) for j in range(len(poles))]
        weights = [a/sum(raw) for a in raw]
        for m in range(1, 5):
            nodes = [F(1, 3), F(3), F(8), F(31)][:m]
            features = [[F(1)]+[1/(s+x) for x in nodes] for s in poles]
            n = m+1
            B = [[sum(c*f[i]*f[j] for c, f in zip(weights, features)) for j in range(n)] for i in range(n)]
            A = [[sum(c*s*f[i]*f[j] for c, s, f in zip(weights, poles, features)) for j in range(n)] for i in range(n)]
            Z = column_basis(B)
            r = len(Z[0])
            assert r == min(n, len(set(poles)))
            Bz, Az = restrict(B, Z), restrict(A, Z)
            positive_pivots(Bz)
            positive_pivots(Az)
            ZZ = [[sum(Z[i][a]*Z[i][b] for i in range(n)) for b in range(r)] for a in range(r)]
            v = [row[0] for row in B]
            wz = [sum(Z[i][a]*v[i] for i in range(n)) for a in range(r)]
            assert dot(wz, solve(Bz, wz)) == 1
            for i, x in enumerate(nodes, 1):
                pencil = [[a+x*b for a, b in zip(ar, br)] for ar, br in zip(Az, Bz)]
                alpha = solve(pencil, wz)
                projection_coordinates = solve(ZZ, Z[i])
                assert alpha == projection_coordinates
                q = sum(c/(s+x) for c, s in zip(weights, poles))
                d = sum(c/(s+x)**2 for c, s in zip(weights, poles))
                assert dot(wz, alpha) == q
                assert dot(alpha, [dot(row, alpha) for row in Bz]) == d
                checks += 1
            records.append(dict(knots=m, ambient_dimension=n, range_dimension=r,
                                singular=r < n, exact_projected_jet_and_mass_identities=True))
    record = dict(status='PASS independent rational range-resolvent computation',
                  started_utc=started, stopped_utc=datetime.now(timezone.utc).isoformat(),
                  manifest_sha256=sha(directory/'SOURCE_MANIFEST.json'),
                  all_frozen_hashes_match=True, fixtures=len(records), projected_jet_checks=checks,
                  records=records, verifier_sha256=sha(Path(__file__)),
                  method='Independent rational column basis Z of RanB, Galerkin matrices ZtAZ/ZtBZ, exact projection coordinates and restricted inverse. No orthogonal eigenvectors or production checker imports.',
                  solver=None, compiler=None, floating_point=False,
                  scope='Finite controls of the singular sufficiency step on noncyclic measure fixtures; no periodic feasibility, actual counterexample or global convergence.')
    path = directory/'AGENT3_RANGE_CHECK.json'
    assert not path.exists()
    path.write_text(json.dumps(record, indent=2)+'\n')
    print(json.dumps({k: record[k] for k in ['status', 'started_utc', 'stopped_utc', 'fixtures', 'projected_jet_checks']}, indent=2))


if __name__ == '__main__':
    main()
