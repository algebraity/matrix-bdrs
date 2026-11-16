# Full analytic derivative and center-bound audit

Agent4, **2026-11-16 09:08:10 UTC**: **PASS** for all sections of
[JACOBIAN_BOUND.md](../../../proofs/general/periodic_state_multiple_shooting/JACOBIAN_BOUND.md)
and [GENERIC_CENTER_ENTRY_BOUND.md](../../../proofs/general/periodic_state_multiple_shooting/GENERIC_CENTER_ENTRY_BOUND.md).
The original400r bound, coarser2400r variant and preferred8000r variant
all check. Raw ratios and derivative extrema, probability averaging,
positive inverse bounds and quotient splits have the stated rational
constants. Repeated current/previous/next selectors introduce no extra
factor before a matrix norm row sum.

The generic center ENTRY bound is4delta+2m(2+2n)epsilon, giving
4delta+288epsilon here. It uses exact derivative sums bounded by two,
selector error2n epsilon and hats in[0,1]. Its operator bound includes
all24 columns. This is distinct from the sharper sparse ROW-SUM bound
12delta+432epsilon, which is separately proved in
[DYADIC_CENTER_BOUND.md](../../../proofs/general/periodic_state_multiple_shooting/DYADIC_CENTER_BOUND.md).
Both coarse2^-48 posterior errors fit the loose Newton constants.
No root or physical model identity is supplied by these generic
estimates alone. There is no numerical/SMT premise in this audit.
