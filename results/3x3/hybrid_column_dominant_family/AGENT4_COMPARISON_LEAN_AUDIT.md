# Agent4 audit of the real boundary comparison

Complete source and frozen-closure audit: **PASS**, 2026-11-16 UTC.
The [check record](AGENT4_COMPARISON_FROZEN_CHECK.json) pins manifest
c27216570cc822976c9e70849936295c218cd4d2a50bd2eae0bc0193bcb43522,
all 27 files and the unchanged 24-file baseline. No compiler or search
worker was started for this audit.

I read the complete new `ColumnDominantComparison.lean`. Its actual
row-cross inequalities and explicit attainers justify the exact spread
array, not an arbitrary weaker surrogate. The uniform-row overlap is
1/(2L+1)+2/(L^2+L+1), and its complement has the stated positive
rational form. The exact column complement at T=4L^2(L-2)/(L+1)
is obtained from the inherited actual column-overlap formula, with
all canceled denominators proved positive for L>=4.

The older combined-rate gap is exactly the degree-seven numerator
divided by 3 times the two positive denominators. The ring-verified
shift about L=4 has coefficients
198813,366940,287210,123835,31821,4880,414,15. Their positivity
proves strict failure of that old test throughout the real boundary.
The other old test fails because (L-1)/(L+1)>=3/5. The final conjunction
uses the already proved coarse new hybrid bound for uniform r and
this exact boundary, while the old combined test uses the exact
row-spread array. This is a valid comparison of sufficient tests.

The scope is **uniform r and the threshold boundary** for the old-test
separation. The unchanged family already proves actual all-start
convergence for arbitrary positive probability r and every T at or
above the threshold. This new module does not prove nonconvergence,
optimality of any criterion, a rate or uniqueness theorem, or literal
auxiliary-factor convergence. Its compilation and independent root
rebuild are separately owned and recorded by Agent3 and the parent.
