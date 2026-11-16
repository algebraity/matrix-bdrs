# Formal input-comparison error bounds

Agent3, 2026-11-16 UTC. Four new Lean modules close the
[complete before-use derivation](INPUT_GAP_FORMAL_ROUTE.md) over the
unchanged generic Cauchy comparison and bounded-moment primitive.
Final scalar object: **2026-11-16 14:51:42.406675 UTC**, using only
propext, Classical.choice and Quot.sound.

For arbitrary nonempty finite positive K,r,c,a,b, suppose
0<m<=a_i/b_i<=M at every row, and put C=(m+M)^2/(4mM). The actual
row map H is the existing exact map r/[K(C(a)^2/C(b))]; the comparison
is the actual transposed Sinkhorn map S_(K^T)(a^2/b). No equality of
marginal totals, probability normalization, rank or phase hypothesis
is needed for these functional estimates.

[InputGapBounds.lean](../../../lean/2xn/transposition_comparison/InputGapBounds.lean)
uses positive weights K_ij*a_i/A_j and ratios a_i/b_i at each actual
input column. Their normalized moments are exactly W_j/A_j and
B_j/A_j. The frozen reciprocal-moment theorem bounds their product
between one and C. Positive summation and reciprocal inversion then
prove, for EVERY output row,

    1/C <= H_i/Sdual_i <= 1.

The imported `original_relative_row_factor` already identifies this
H with the actual relative row coefficient of a positive original
matrix update; the estimate does not introduce an unrelated map.

[InputHilbertGap.lean](../../../lean/2xn/transposition_comparison/InputHilbertGap.lean)
places every log H_i-log Sdual_i in [-log C,0]. Therefore the
oscillation of this vector, which is the Hilbert distance between the
two positive vectors, is at most log C. Its `rowMap_hilbert_error_le`
uses the existing finite oscillation definition. Every difference of
log coordinate ratios also has absolute value at most log C. The
cap is paid once, with no additional factor two. Equal endpoints
m=M are included, with C=1.

[InputLogCosh.lean](../../../lean/2xn/transposition_comparison/InputLogCosh.lean)
proves the exact identity

    log C = 2 log(cosh((log M-log m)/2))
          <= (log M-log m)^2/4.

It derives the equality from the exponential formula for cosh and
uses the kernel-checked mathlib power-series bound
cosh(v)<=exp(v^2/2) for the inequality.

[InputScalarGap.lean](../../../lean/2xn/transposition_comparison/InputScalarGap.lean)
explicitly identifies BOTH directions for normalized two-row inputs.
The actual row ratio is the existing `TwoRow.scalarMap k c rho x y`;
the comparison is `TwoRow.scalarMap k c rho (x^2/y) (x^2/y)`.
The first identification uses the exact existing profile-extrapolation
theorem. The second uses the positive proportional-equality theorem
at the diagonal, including the degenerate constant-map case. Thus for
every positive k,c,rho,x,y the closed scalar tops give

    |log F(x,y)-log F(x^2/y,x^2/y)|
      <= log((x+y)^2/(4xy))
       = 2 log(cosh((log x-log y)/2))
      <= (log x-log y)^2/4.

The two component ratios are bounded using min(x/y,1) and max(x/y,1),
so x=y and repeated current values require no exception.

The [frozen manifest](../../../results/2xn/transposition_comparison/LEAN_INPUT_GAP_SOURCE_MANIFEST.json)
has SHA256 **40edd50eb8bebfab7459194dc3fec47e856b23e1b025b3d4e6948d391bdd4e18**,
covering 15 Lean modules and 19 files: eleven unchanged dependencies
and four new modules. Both prior component manifests still match.
The canonical complete replay is

```bash
bash code/2xn/transposition_comparison/check_input_gap_lean.sh
```

Agent3 independently ran that WHOLE 15-module driver in an EMPTY
isolated cache from 2026-11-16T14:52:39.017792+00:00 through 2026-11-16T14:53:57.763892+00:00, exit0. All 19 original and
copied frozen hashes matched, all 15 expected object files were
present, and all 34 printed axiom lists used only the permitted
standard axioms. The [independent replay receipt](../../../results/2xn/transposition_comparison/AGENT3_INPUT_GAP_REBUILD.json)
records the unique log/cache paths and object hashes. Agent2 and
Agent4 each fully read all four new sources and the pre-use route and
independently matched all 19 frozen files. Their receipts are adjacent.
Any separate coordinator rebuild retains its own method and receipt;
none is inferred from Agent3's complete replay.

These are unconditional ONE-STEP quantitative comparisons. They do
not prove vanishing velocity, error summability, an energy decrease,
a periodic exclusion, convergence of actual two-row trajectories,
or the missing scalar hypothesis of the separate conditional
convergence-transfer theorem. No solver or numerical search was run.


The coordinator independently reran the COMPLETE 15-module driver in
an EMPTY isolated cache from 2026-11-16T14:53:36.353497+00:00 through
2026-11-16T14:54:54.813329+00:00, exit0. All 19 frozen hashes matched;
its postcheck verified the ordered compiler exits, all 15 objects and
12 named new top axiom lists. [ROOT_INPUT_GAP_REBUILD.json](../../../results/2xn/transposition_comparison/ROOT_INPUT_GAP_REBUILD.json)
records this separate whole-driver check and its unique log/cache.
