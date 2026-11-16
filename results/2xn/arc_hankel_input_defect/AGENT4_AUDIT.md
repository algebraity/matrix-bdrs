# Agent4 complete local arc/Hankel audit

2026-11-16 UTC. Full six-section `PROOF.md` (`a434e0bf`) and complete
standalone checker (`4ec6075b`) source read PASS. I did not duplicate
the author's finite exact replay, run quadrature, or start a compiler,
solver or numerical worker.

The arc is correctly identified with the previously studied centered
column-log arc h'(x)=sqrt G(x), rather than presented as a new coordinate.
All positivity and inverse-domain guards are present. At least two
distinct physical ratios give G>0 and nonzero lag/diagonal derivatives.
The first and second lag chain rules match the reflected diagonal jets;
the inverse derivatives and both composition Schwarzians have the
correct signs. Cancellation gives P_rrr+D'''=D' ST/G, hence the Taylor
coefficient in P(q,q-v)-D(q+v) is minus D' H/G^3. Its two velocity
orientations and the exact antitone comparison against D(q) are correct.

The finite moment formulas for all three derivatives of T and its
Schwarzian agree with the accepted positive Stieltjes identities.
The unit-determinant triangular transform sends
(1,k,k^2)/(1+kx)^2 to(1,k/(1+kx),k^2/(1+kx)^2), so its Gram determinant
is EXACTLY the physical conditional-moment H_y(x,x). The positive
triple expansion handles repeated ratio values and proves strictness
precisely at three distinct values. No determinant from another model
or measure is substituted. One/two-support degeneracies are explicit.

I read every symbolic identity and Fraction control in the checker.
Its abstract inverse/lag/outer-composition jets reproduce the stated
first three differences, the actual Schwarzian formula and the
triangular Gram congruence. The seven fixed-support controls and
positivity/zero guards check implementation and do not replace the
universal analytic argument. There is no finite-step trajectory test.

The scope is correct: a current-dependent LOCAL cubic input damping
identity. It does not prove D'<=1 (the older exact counterexample still
applies), a uniform lag radius, a safe reflected point outside the arc
domain, global convex implicit potential, finite work budget or any
unrestricted convergence theorem. The static arc-energy obstruction
also remains unchanged. No production assertion follows from this read.
