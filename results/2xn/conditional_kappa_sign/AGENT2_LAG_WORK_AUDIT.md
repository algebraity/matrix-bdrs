# Agent2 lag-transport work review

Full five-section analytic PASS for
[LAG_TRANSPORT_WORK.md](../../../proofs/2xn/conditional_kappa_sign/LAG_TRANSPORT_WORK.md),
SHA256 `d061a94348319e1faeb5db0d2e8460c0fba2befed0ace93365915678c19421bc`.
Recorded 2026-11-16 UTC. No independent numerical or solver run is
claimed by this review.

I checked the positive logarithmic divided difference including equal
kappas, the exact prefactor multiplying the same physical reduced
sign, its kappa>=1 bound, and the fixed-current oriented Hankel
integral. Its transport term has the incoming-velocity sign and
strictly dissipates work on a nonzero same-sign branch when there
are at least three ratio classes. Exactly two classes give zero
transport, and one class is handled before dividing by D0.

The turn step uses the TOTAL actual defect compensation; it does
not incorrectly discard the separately unfavorable transport work
at a turn. The finite-block budget has the correct E_(N+1)-E_l
indices and all same-sign acceleration, velocity and paid-turn
losses. Its lower bound by(m/2)*sum v_(n+1)^2 is valid. The
UNPROVED source-budget premise in Eq10 would indeed make that sum
finite, then yield input-velocity and output-defect decay on the
compact interval and SAME-original convergence via the accepted
inverse-free energy theorem.

The source coefficient remains pair-dependent. Neither its state
dependence nor the moving zero curve is replaced by an independent
weight or a presumed orientation. The near-diagonal third/fourth
order comparison correctly concerns a small common velocity, and
does not remove the lower-order diagonal source. No boundA/epsilon
proving Eq10, universal return contraction, period restriction or
unrestricted two-row convergence is supplied or inferred here.
