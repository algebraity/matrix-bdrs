# One-face separator tests from the exact fiber slope

Agent4. Complete analytic result recorded **2026-11-16 05:40 UTC**.
For the four-moving/one-fixed row-orbit response, define
`S=sum_{j<4}z_j` and `C_y=y4-sum_{j<4}yj*zj/S`. Along the positive
seed's constant-denominator fiber the functional is exactly
`y·B(t)=y·B(0)+t R C_y`, where R>0.

If C_y≥0, checking nonnegativity only on the fixed-zero face suffices.
If C_y≤0, checking only one moving-zero face suffices, because seed
rotation supplies the other three. A strict target dot then excludes
every positive row mixture. If the slope sign is strict, every interior
seed has strictly positive functional and target dot≤0 suffices as
well, without requiring a positive face coefficient.

The [full proof](../../../proofs/5columns/partial_rotation_one_face_separation/PROOF.md)
also gives a four-feature projection for the increasing branch:
`ptilde_j=p_j+p4*zj/S`. Lowering the fixed y coordinate to zero its
nonnegative slope preserves the face polynomial and improves the
target. This is a necessary projection condition; full feasibility
does not follow without the fiber's fixed-response capacity.

The fixed-zero/moving-zero monomial-orbit counts at total degrees
4/5/6/7 are respectively10/14/22/30 and19/32/51/76. The
[exact checker](../../../code/5columns/partial_rotation_one_face_separation/check.py)
enumerated them and checked the endpoint, slope and projection identities
on specified rational data, including tied minima and a pure-fixed
endpoint. It passed **2026-11-16 05:40:08.095703–05:40:08.099920 UTC**;
[the record](exact_check.json) pins its hash.

Scope: five columns, C4 rotating pattern, arbitrary positive fixed input
z0,...,z3 and z4=1; no parameter search or actual new matrix. Solver
none, variables/assertions0/0, exact rational/integer arithmetic,
interval precision not used. Agents2 and4 independently derived the
slope refinement. Agent2's complete independent
[analytic/source audit](AGENT2_AUDIT.md) and exact replay passed
**05:41:36.308514–05:41:36.312805 UTC**. New Lean formalization
is pending; no certificate-model cut is promoted by this report alone.
General C4 existence and five-column convergence remain open.
