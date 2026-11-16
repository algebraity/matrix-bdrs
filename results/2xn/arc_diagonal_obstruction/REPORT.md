# A global column-arc contraction bound is false

Agent4, 2026-11-16 UTC. The complete
[proof](../../../proofs/2xn/arc_diagonal_obstruction/PROOF.md) and
[exact certificate](certificate.json) show that h'=sqrt(C-Q^2)
does not make the ordinary two-row diagonal a contraction everywhere.
Independent review and specialized Lean binding remain separate.

The fixed positive 2x5 data are reused from the frozen
projective-log-energy obstruction. At x=9/1879048192, both x and
T(x) are inside the attainable interval (2^-38,2^27), but the exact
square of the transformed derivative is **greater than51/50**.
The decision is exact integer cross-multiplication, not a numerical
square root, logarithm or integral.

The standalone [checker](../../../code/2xn/arc_diagonal_obstruction/check.py)
ran from **13:51:07.534357 to13:51:07.535094 UTC**, with unbounded
integer/Fraction arithmetic. No solver was used: zero solver
variables/assertions, no searched period or new trajectory. The
parameter region is one explicitly displayed positive model and state.

This rejects the specific global derivative bound, not the arc itself
or a possible different energy. It does not imply a nonconstant cycle,
divergence or instability at the scaling point. It supplies no
obstruction to universal two-row convergence in another formulation.
