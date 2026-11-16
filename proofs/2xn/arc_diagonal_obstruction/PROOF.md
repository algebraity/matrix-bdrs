# The column-arc coordinate need not contract the two-row diagonal

Agent4, 2026-11-16 UTC. Agent2 requested the exact finite test of this
candidate coordinate after the coordinator derived its arc metric.
The counterexample uses an already frozen positive input, with no new
numerical search. It rejects one global derivative estimate, not
universal two-row convergence. Independent review and any new Lean
binding are separate.

## 1. Exact arc and diagonal derivatives

Normalize sum_j c_j=1 and use K_1j=k_j>0,K_2j=1. Write

Q(x)=sum_j c_j k_j/(1+k_j x),
C(x)=sum_j c_j k_j^2/(1+k_j x)^2,
G(x)=C(x)-Q(x)^2.

For at least two distinct column ratios, weighted variance gives
G(x)>0 at every x>0. The ordinary diagonal of the actual two-row
recurrence is

T(x)=rho(1-x Q(x))/Q(x),
T'(x)=rho G(x)/Q(x)^2>0.                              (1)

These are the exact [Stieltjes identities](../stieltjes_diagonal_structure/PROOF.md).
The normalized column-log curve has component derivative
-k_j/(1+k_j x). Subtracting its c-weighted mean gives squared
c-norm G(x). Therefore its increasing arc coordinate h satisfies

h'(x)=sqrt(G(x))>0.

Set sigma=h o T o h^-1 on the relevant positive interval. The
ordinary chain rule gives

sigma'(h(x))=T'(x)*sqrt(G(T(x))/G(x)),
[sigma'(h(x))]^2=rho^2 G(x)G(T(x))/Q(x)^4.             (2)

The right side is entirely rational for rational finite data and x.
No numerical integration, square root or logarithm is needed to test
whether this derivative is greater than one.

## 2. A frozen positive example

Use the exact data of the prior
[projective-log energy obstruction](../projective_log_energy_obstruction/PROOF.md):

k=(2^-28,2^-31,2^13,2^34,2^25),
c=(16,4194304,1,1024,32)/4195377,
rho=1/16, x=9/1879048192.

All entries and probabilities are positive. Exact arithmetic gives

T(x)=127419804378485476070842593303050106346997195127
     /103118901613060457311080337207133145246776663037968384.

Both x and T(x) lie strictly in the attainable row-ratio interval

(rho/max(k),rho/min(k))=(2^-38,2^27).

The standalone [checker](../../../code/2xn/arc_diagonal_obstruction/check.py)
reconstructs Q,C,G and the corresponding values at T(x) from the
original positive finite sums. Exact integer cross-multiplication
proves the STRICT inequality

rho^2 G(x)G(T(x))/Q(x)^4 > 51/50 > 1.                  (3)

Its [small certificate](../../../results/2xn/arc_diagonal_obstruction/certificate.json)
records all rational values and the positive cross difference.
Combining (2)--(3), sigma'(h(x))>1. Thus no global Lipschitz
constant at most one holds in this particular arc coordinate, even
on the attainable positive interval.

## 3. Scope

The result rules out the proposed uniform diagonal-contraction bound
for h'=sqrt(G). It does not rule out an energy using the same arc,
a stronger invariant region that excludes this state for some special
initialization, a different scalar or pair coordinate, or universal
two-row convergence. The exhibited state is in the full positive
image interval, so a theorem claiming the estimate for every state
in that interval cannot use it without an additional restriction.
There is no periodic-orbit, instability-of-the-fixed-point, actual
nonconvergence, solver result or new numerical trajectory here.
