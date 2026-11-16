# Polynomial phase ordering for two-row periodic searches

Complete analytic proof written before use; independent reviews and
specialized Lean binding remain pending. No running query was changed.

Comparing the two actual positive column reweightings at input pairs
`(x,y)` and `(u,v)` reduces their likelihood-ratio derivative sign to
a quadratic Q(k). Its nonpositivity on every positive k has an exact
polynomial guard. A finite positive covariance identity then forces
`F(x,y)>=F(u,v)`, with strictness for a nonzero Q and a nonconstant
column-ratio support. The masses and row ratio cancel from this test.

This gives necessary temporal-state implications of degree at most
four, suitable for independently reviewed later solver propagation.
It does not prove feasibility of any word, exclude all periods or
establish global two-row convergence. See the complete
[proof](../../../proofs/2xn/likelihood_ratio_order/PROOF.md).

The [standalone checker](../../../code/2xn/likelihood_ratio_order/check.py)
passed **2026-11-16 15:10:24.788269–15:10:24.824960 UTC** on 72
rational fixtures, including the stronger guard's positive-middle
coefficient case, equal input pairs and constant supports. The
[receipt](exact_check.json) records exact source hashes. Arithmetic
uses unbounded integers/Fractions; no interval precision, solver,
parameter box, search worker or candidate orbit is involved.
There are zero solver variables and assertions.
