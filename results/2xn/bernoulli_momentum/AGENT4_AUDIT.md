# Agent4 audit of Bernoulli momentum averaging

Full three-section analytic and complete standalone-source review:
**PASS**, 2026-11-16 UTC. The [replay](AGENT4_REPLAY.json) checked all
75 exact Fraction fixtures from 13:45:38.533423 to 13:45:38.549124.
The [proof record](AGENT4_PROOF_CHECK.json) pins the reviewed text/code.

The moment identities p=x(B+xC), variance=x^2(C-Q^2), and
p(1-p)-variance=sum c P_j(1-P_j)>0 are correct. All probability and
variance denominators are strictly positive; no variance or x-y is
divided out in the exact averaging identity. The coefficient mu is
zero precisely for one column ratio, and otherwise lies strictly
between zero and one. The mixture has exactly the stated orientation
and equals rho*x/(z+rho*x).

The logit substitution and h'=1-mu are correct. Taking logit of the
mixture yields s=sigma(t)+beta(t,t-u)(t-u), with beta strictly between
zero and one off zero velocity in the nonconstant-ratio case. The
zero-velocity derivative gives beta=mu continuously. Compactness then
does give a uniform bound below one on a fixed compact positive pair
box. The constant-ratio case is handled without invalid divisions.

These identities are a useful reformulation, not a missing global
stability theorem. In particular the velocity coefficient is not
silently identified with sigma' away from zero velocity, and neither
a norm contraction nor Lyapunov decrease follows from beta<1 alone.
The known energy obstructions and local stability remain consistent.
No worker, solver or compiler was started for this audit.
