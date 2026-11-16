# Row-ratio half-space for future free-word queries

Complete analytic companions before use; independent reviews and
specialized formal binding are pending. All live builders, inputs
and drivers remain unchanged.

The [strict-word proof](../../../proofs/2xn/strict_hermite_periodic_search/RHO_NORMALIZATION.md)
shows that any feasible strict ordered Hermite witness has one with
`0<rho<=1`. Physical row exchange, rotation and positive state
scaling preserve the strict word order and invert rho. The strict
seven-dimensional mass Gram forces exactly seven distinct physical
support values; their count is preserved and proves that the
transformed Hermite matrices are again strictly positive definite.

The separate [free Stieltjes-word companion](../../../proofs/2xn/stieltjes_periodic_search/RHO_NORMALIZATION.md)
preserves an existing fixed-N family through physical realization,
row exchange, interlacing and positive repeated-pole padding. It
does not make a smaller-N family complete for all words or justify
discarding rho>1 at one fixed unmirrored numeric word.

The [exact checker](../../../code/2xn/strict_hermite_periodic_search/check_rho_normalization.py)
passed **2026-11-16 15:47:57.091342–15:47:57.113401 UTC**: 54
physical transformation identities and four noncyclic strict-Gram
controls. [Receipt](rho_normalization_exact_check.json). Unbounded
Fractions, no solver or floating point. It constructs no cyclic
witness and leaves the frozen live builder `b27684cb` unchanged.
