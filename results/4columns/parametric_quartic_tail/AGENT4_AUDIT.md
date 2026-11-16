# Agent4 complete pure-four-column tail audit

**PASS**, recorded **2026-11-16 06:23 UTC**. I independently read the
entire [proof](../../../proofs/4columns/parametric_quartic_tail/PROOF.md).
It correctly derives the four-column result directly, with a fresh
positive uniform marginal, rather than taking a zero-mass limit of
the five-column problem.

Restricting the exact five-variable quartic to f=0 removes the fifth
numerator and gives exactly the positive four-row denominator and
posterior response. All inherited noncentral coefficient signs hold
throughout the already checked real tail. The uniform value remains
4*S(t)^4*Y4(t)>0, where Y4 is only an auxiliary polynomial here.
The central-quartic inequality therefore gives a strictly positive
separator value for every strictly positive four-entry seed.

The new target denominator is65t^3+4096t^2+1024>0, and its separator
numerator is exactly T(t)−256t^2*Y4(t)<0. These follow by a separate
uniform four-column Euler normalization. They do not discard a
coordinate of an old probability vector without renormalizing.

The full actual-phase interface checks: in inverse phase labels the
gradient at coordinate j−k is R*c_j/(alpha4*Q4_j); finite averaging
constructs the same positive weights r_i/R for every coordinate.
The positive input scale cancels. No old-kernel covariance or
initialization reachability premise is needed. The resulting signs
contradict the actual row mixture at all positive row counts.

The frozen f8b5f8ae tail data and all translated polynomial signs
were independently reconstructed by sparse convolution/Horner
composition in [the five-column audit](../../5columns/parametric_quartic_tail/AGENT4_AUDIT.md).
This corollary requires no new solver, sampled value or numerical
root. Solver variables/assertions0/0, exact finite algebra;
interval precision not used. Specialized Lean remains pending.

The excluded class is Q4(t)=(2t,t,1,t/8), every real t≥4096,
uniform c=1/4 and arbitrary positive row masses/kernels. The
threshold is sufficient; no universal four-column convergence,
all-profile exclusion or positive periodic matrix is claimed.
