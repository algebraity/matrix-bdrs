# Agent2 full compact weighted seven-by-five source and literal audit

Full semantic PASS for all nine new source bodies. The
[frozen check](AGENT2_FROZEN_CHECK.json) passed
2026-11-16 17:53:06.208478 UTC: all 41 files match manifest
3fc86a077e27220659f110b1ef0d3a2ba6cfc288beb151e4b60bfa455fdf13b6,
and the 22 generic modules are byte-identical to the frozen eight-by-five
dependencies. Agent2 started no compiler or solver. Author and
coordinator cold rebuilds are separate receipts.

The full Data module structure and every nonliteral definition were
read. All 25 literal definitions were independently parsed with the
safe AST checker, without importing the emitter, and compared with
the exact rounding/center packets. The
[literal receipt](AGENT2_LEAN_LITERAL_CHECK.json) passed
17:52:53.475977-17:52:53.822278 UTC, checking 2,844 integers, including
the new columnNum/columnDen fields, all p8192 values and 576-entry
C/J/E tables. The notation p512 is only an identifier: its exact
scale is 2^8192 in this new packet. Compatibility AGENT4 packet names
do not change Agent3's recorded export authorship; Agent4's independent
physical/table audit is separately recorded.

`IntegerChecks` has kernel-computed positivity and exact probability
totals for BOTH marginals. Its physical products bind posterior
numerators and center extrapolation to the literal K. The weighted
prefactor cross identity includes columnNum at the free coordinate
and anchor4, with the correct sides. Positive posterior roundings,
Hhat-minus-mass denominators, p/w64 interval inequalities and weighted
A enclosures are checked with exact integers. There is no inferred
positivity floor from numerical tiny-posterior estimates.

`Probabilities` derives exact physical probabilities and sums, center
input equations, and the prefactor
`(c_j/c_4)*centerInput_j/(centerInput_4*nextCenter_j)`. Its field
cancellation explicitly handles the common positive column denominator.
`Rounding` then applies the existing general enclosure lemmas to
the SAME physical P/W/A, using the new 8192 scale and the deliberately
looser 2^-48 error. Dyadic hats need not be strictly positive.

`SelectorCheck` binds the literal 24-by-24 Jacobian to current, previous
and next cyclic selectors. `CenterBounds` binds all C/J/E integer
identities, cap64, center defect1e-6 and center-entry error1e-10.
`Root` applies the frozen arbitrary-finite Newton/shooting theorem
with radius1e-20, center displacement parameter1e-30, calibration
delta1e-38 and all 24 control columns. It yields a true root with no
root-existence or interval-library assumption in its conclusion.

`Physical` proves literal row/column denominator factorization and
the WEIGHTED normalized Sinkhorn identity. The factor c_j/c_4 is
retained both there and in the exact center prefactor. It derives all
six actual phase equations from a shooting zero, including the anchor.
No uniform-marginal template identity is silently reused.

`Counterexample` uses current-first states `(x^t,x^(t-1))`, explicit
time modulo six and the full original realization. All fifteen phase
pairs are separated by exact full-cube coordinate0 gaps. The actual
input is K diag(x0) and the auxiliary start is x0/x5. Its unconditional
top gives positive original data, the fixed positive probability r
and WEIGHTED c, every six-periodic matrix-tail equality, six distinct
actual phases, least tail period six and nonconvergence.

The top does not assert uniform c, rational actual M/start, explicit
rank or row distinctions, the analytic sharper root displacement,
the separate SAME632 eight-state identity, stability or openness.
It identifies no incoming 300-digit or unrounded guidance model.
Those distinctions agree with the three complete analytic application
texts and the final frozen manifest. No old source or query was edited.
