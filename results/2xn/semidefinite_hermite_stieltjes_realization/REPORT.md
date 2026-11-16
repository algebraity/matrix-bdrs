# Complete bounded-pole realization from a shared Hermite matrix pair

Complete analytic proof before use; full Agent3/4 and coordinator
proof/source reviews and exact replays pass. Specialized Lean binding
remains pending. No feasible nonconstant cyclic
word, original counterexample or convergence theorem is asserted.

At distinct phase knots form `B=[[R,q^T],[q,G0]]` and
`A=[[h,r^T],[r,G1]]`, with `r_i=R-x_i*q_i`. There is a finite
positive Stieltjes measure of total mass R matching all values and
derivatives, with poles in a given interval `[eta,M]`, exactly when
`B>=0` and `eta*B<=A<=M*B` for some h. The construction restricts
the matrix pencil to its common range and works for singular data.
It uses at most `rank(B)<=m+1` positive support values.

Together with the exact linear phase equations this is a complete
fixed-word, fixed-row-ratio, fixed-pole-bounds semidefinite model.
Those parameters must be fixed for convexity. Allowing all positive
finite bounds covers every finite physical column support. See the
full [proof](../../../proofs/2xn/semidefinite_hermite_stieltjes_realization/PROOF.md).
Numerical feasibility requires a separate exact existence certificate;
no rational rounding claim is made for singular boundary slices.

The independent [exact checker](../../../code/2xn/semidefinite_hermite_stieltjes_realization/check.py)
passed **2026-11-16 15:31:54.240873–15:31:54.274302 UTC**, with
20 noncyclic strict/singular Gram fixtures and 840 principal-minor
checks. [Receipt](exact_check.json). Unbounded rational arithmetic,
zero solver variables/assertions, no numerical root, interval
precision, compiler or search worker. Earlier strict proof artifacts
remain unchanged.

The [Agent3 audit](AGENT3_AUDIT.md) additionally includes an independent
exact rational range-resolvent calculation on 20 strict/singular
fixtures, passed **15:44:50.466876–15:44:50.520869 UTC**. It checks
the projected interpolation vectors, all derivative jets and exact
mass on the common range, without eigenvector approximations. The
[Agent4 audit](AGENT4_AUDIT.md) and coordinator's separate
[replay](ROOT_EXACT_REPLAY.json) also pass. The frozen six-file
packet is `f3737389`. These checks construct no periodic witness.
