"""Generate Lean modules for the kernel replay of the cross-ratio-43 interval certificate.

The plan tree mirrors the adaptive subdivision of verify_cross_ratio_43.py. Each subtree
with at most BUDGET cell evaluations is deferred to its own kernel theorem.
"""
import json
import sys
from pathlib import Path

sys.setrecursionlimit(10000)
sys.path.insert(0, str(Path(__file__).resolve().parent))
import verify_cross_ratio_43 as v

UNIT = v.UNIT
FUEL = 80
CHARTS = [(False, -1), (False, 1), (True, -1), (True, 1)]


def ok(fa, s, cell):
    radius, coordinate, fraction = cell
    fixed = v.rational(s)
    a, b = (fixed, coordinate) if fa else (coordinate, fixed)
    return v.scalar_lower_bound(radius, a, b, fraction) >= 0


def split(cell):
    widths = [u - l for l, u in cell]
    widths[2] //= 7
    d = max(range(3), key=widths.__getitem__)
    lo, hi = cell[d]
    m = (lo + hi) // 2
    return [cell[:d] + (br,) + cell[d + 1:] for br in ((lo, m), (m, hi))]


def build(fa, s, cell, depth=0):
    """Return (evals, tree) with tree = 'L' | (left, right)."""
    if depth > FUEL - 2:
        raise ValueError('too deep')
    if ok(fa, s, cell):
        return 1, 'L'
    l, r = split(cell)
    el, tl = build(fa, s, l, depth + 1)
    er, tr = build(fa, s, r, depth + 1)
    return 1 + el + er, (tl, tr, el, er)


def plan(tree, evals, cell, budget, out):
    """Return a Lean plan term; collect deferred cells with their eval counts."""
    if evals <= budget:
        out.append((cell, evals))
        return '.defer'
    tl, tr, el, er = tree
    l, r = split(cell)
    return f'(.node {plan(tl, el, l, budget, out)} {plan(tr, er, r, budget, out)})'


def cell_lit(c):
    (a, b), (cl, ch), (fl, fh) = c
    return f'⟨⟨{a}, {b}⟩, ⟨{cl}, {ch}⟩, ⟨{fl}, {fh}⟩⟩'


def main():
    # Usage: gen_plan.py BUDGET OUTDIR EVALS_PER_MODULE  (the repository copy used 40, lean/general/cross_ratio_43_convergence/certificate, 3500)
    budget = int(sys.argv[1])
    outdir = Path(sys.argv[2])
    per_module = int(sys.argv[3])
    outdir.mkdir(parents=True, exist_ok=True)
    summary = []
    data = ['import Checker', '', 'namespace BDRS.CR43.Checker', '']
    chunk_modules = []
    for fa, s in CHARTS:
        name = f"{'A' if fa else 'B'}{'n' if s < 0 else 'p'}"
        root = ((0, v.L[1]), (-UNIT, UNIT), (0, UNIT))
        total, tree = build(fa, s, root)
        deferred = []
        p = plan(tree, total, root, budget, deferred)
        v.series_at.cache_clear()
        summary.append({'chart': name, 'fixedA': fa, 'sign': s, 'evals': total,
                        'deferred': len(deferred),
                        'max_deferred_evals': max([e for _, e in deferred], default=0)})
        print(summary[-1], flush=True)
        data.append(f'def plan{name} : Plan := {p}')
        data.append('')
        # chunk the deferred cells into modules of roughly equal work
        chunks, cur, work = [], [], 0
        target = per_module
        for c, e in deferred:
            cur.append((c, e))
            work += e
            if work >= target:
                chunks.append(cur)
                cur, work = [], 0
        if cur:
            chunks.append(cur)
        names = []
        for k, ch in enumerate(chunks):
            cname = f'cells{name}_{k}'
            names.append(cname)
            data.append(f'def {cname} : List Cell := [' + ',\n  '.join(cell_lit(c) for c, _ in ch) + ']')
            mod = f'Chunk{name}{k}'
            chunk_modules.append((mod, sum(e for _, e in ch)))
            fa_l = 'true' if fa else 'false'
            sg = f'({s})'
            lines = ['import CertData', '', 'namespace BDRS.CR43.Checker',
                     'set_option maxRecDepth 100000', '']
            for i, (c, e) in enumerate(ch):
                lines.append(f'-- {e} evaluations')
                lines.append(f'theorem ok{name}_{k}_{i} : cover {fa_l} {sg} {FUEL} {cell_lit(c)} = true := by')
                lines.append('  decide +kernel')
                lines.append('')
            hyps = ', '.join(f'ok{name}_{k}_{i}' for i in range(len(ch)))
            lines.append(f'theorem chunk{name}_{k} : {cname}.all (cover {fa_l} {sg} {FUEL}) = true := by')
            lines.append(f'  simp only [{cname}, List.all_cons, List.all_nil, {hyps}, Bool.and_self]')
            lines.append('')
            lines.append('end BDRS.CR43.Checker')
            (outdir / f'{mod}.lean').write_text('\n'.join(lines) + '\n')
        if names:
            data.append(f'def cells{name} : List Cell := ' + ' ++ '.join(names))
        else:
            data.append(f'def cells{name} : List Cell := []')
        data.append('')
    data.append('end BDRS.CR43.Checker')
    (outdir / 'CertData.lean').write_text('\n'.join(data) + '\n')
    json.dump({'budget': budget, 'charts': summary, 'modules': chunk_modules},
              open(outdir / 'plan_summary.json', 'w'), indent=1)
    print('modules', len(chunk_modules))


if __name__ == '__main__':
    main()
