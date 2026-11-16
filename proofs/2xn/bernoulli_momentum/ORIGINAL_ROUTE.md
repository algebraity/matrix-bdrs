# Applying the exact identity to every original two-row start

Agent3, 2026-11-16 UTC. Complete derivation before implementing a
separate wrapper; the frozen14-module Bernoulli core is unchanged.
This is an exact identity interface, not universal convergence.

For any positive original K,r,c,v with two rows, put R=sum c>0,
cn_j=c_j/R,k_j=K_0j/K_1j and rho=r_0/r_1. Then cn is a
strictly positive probability vector. The frozen original reduction
supplies positive cumulative Q and scalar x with seed(K,Q)=(K,v),
the exact column recurrence, its positive image formula and the exact
scalar recurrence x_(n+2)=F_(k,c,rho)(x_(n+1),x_n).

The frozen mass-scaling lemma gives F_(k,cn,rho)=F_(k,c,rho),
because cn=(1/R)c and1/R is nonzero. Thus the same ACTUAL scalar
trajectory satisfies the probability-normalized recurrence. At every
n its three consecutive scalar states are positive, so the Bernoulli
core supplies p in(0,1),0<=mu<1, the exact probability mixture and
nonlinear logarithmic momentum identity. The next argument of that
identity is exactly x_(n+2), by the normalized recurrence. There is
no extra original-start, initial-image, period or rank assumption.

This proves existence of a fully tied positive actual scalar witness
and the identities on its entire recurrence, including the supplied
prefix. It does not assert that the scalar trajectory converges,
that any candidate energy decreases, that the auxiliary vectors have
a limit, or that the requested universal two-row theorem is proved.
The imported conditional-convergence file is used only for its
UNCONDITIONAL mass-scaling identity; its unresolved convergence
premise is not invoked or assumed.
