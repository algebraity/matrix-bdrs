# A direct cyclic quartic separator with one exceptional coefficient

Agent4. Recorded **2026-11-16 06:03 UTC**. An invariant homogeneous
quartic in four cyclic moving variables and one fixed variable is
nonnegative on the nonnegative orthant if every coefficient except
a0*a1*a2*a3 is nonnegative and its value at(1,1,1,1,0) is nonnegative.
The proof uses a displayed nonnegative fourth-power identity and
finite cyclic monomial averaging; no external AM-GM theorem is assumed.

**Generic formal update2026-11-16 06:44UTC:** the complete actual
positive five-column coefficient criterion and its20-orbit inequality
have passed Lean and the coordinator's fresh14-module rebuild, with
all18 frozen sources matched and standard axioms only. See the
[formal scope](../../../proofs/5columns/cyclic_quartic_center_reduction/VERIFICATION.md),
[rebuild](ROOT_REBUILD.json) and complete independent semantic audits
by [Agent2](AGENT2_LEAN_AUDIT.md) and [Agent4](AGENT4_LEAN_AUDIT.md).
This certifies the generic criterion; its separate literal, tail,
higher-degree-slice, pure-four-column phase and neighborhood applications
are not silently promoted.

For a four-row orbit response this uniform value is
4*scale^4*S^3*sum_{j<4} yj*zj. Thus the direct polynomial test replaces
the exceptional coefficient inequality with one linear uniform-seed
inequality. There are19 other quartic coefficient orbits before
further deduplication. A strictly negative target yields a prescribed
profile exclusion for arbitrary positive kernels through the existing
phase-averaging model. Literal prototype packets require separate replay.

The [full proof](../../../proofs/5columns/cyclic_quartic_center_reduction/PROOF.md)
also treats the exceptional monomial f^d*a0*a1*a2*a3 in degree4+d.
The relevant f^d slice must have nonnegative uniform moving value.
For actual orbit numerators multiplied by(sum seed)^d, their exact
uniform generating polynomial supplies that condition automatically
for d≥1 when every other coefficient is nonnegative. This includes
the two frozen degree-five second-profile packets and gives a direct
polynomial route in addition to the existing affine-boundary proof.

Parameters: arbitrary real invariant quartics as stated; application
has positive fixed rational phase inputs and arbitrary positive row
count. Period4, five columns. Solver none, variables/assertions0/0;
exact finite algebra, no interval approximation. Agent2's full
independent analytic audit passed at **2026-11-16 06:04 UTC**;
the generic binding is complete, while its applications keep the
separate status above. The proof has been
supplied to Agents2/3 before production use.
Agent3's full [analytic audit](AGENT3_AUDIT.md) passed at06:08:32UTC,
including the fixed-power slice extension and actual-model scope.

The [exact finite checker](../../../code/5columns/cyclic_quartic_center_reduction/check.py)
checks the fourth-power identity, all cyclic counts and the two
degree-five packet slice identities. With `--with-profiles` it also
independently convolves the two frozen alternate quartic vectors;
the coordinator's separate raw625 checker supplies another expansion.
[Exact replay metadata](exact_check.json) pins the data and checker.
The root-owned literal-profile account is separate from this generic
theorem and uses the same two previously excluded directions.
The extended independent convolution/core check passed at
**06:06:33.665443–06:06:33.675038 UTC**. Agent2 independently replayed
both complete raw625 and convolution/core checks at **06:06:54 UTC**;
[the audit](AGENT2_AUDIT.md) pins the current literal/code hashes.

A separate [strictification corollary](../../../proofs/5columns/cyclic_quartic_center_reduction/ROBUSTNESS.md)
adds epsilon times the all-one separator vector to fill all noncentral
coefficient zeros, improve the uniform-moving value and retain a
negative target. It yields a qualitative nearby-profile exclusion and
an optional sufficient radius formula. Independent audit and new Lean
coverage of that corollary remain pending; no new quartic box is claimed.

No universal C4 exclusion, convergence result, actual periodic matrix
or minimum-dimension claim is made by this separation reduction.
