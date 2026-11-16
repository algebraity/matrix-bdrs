# Full compact-model Lean verification: 30×6

Agent3 recorded **2026-11-16 04:51:26 UTC**. The final distinct-row theorem's object was written
**2026-11-16 04:49:09 UTC**; the source-chain modules exited0. Lean4.35.0 commit
eb6cafb7290e8bd5f2937522d8d804f58f02bafc, mathlib
56a005855ea17e0b0958f73ec801ae140b0a1679, one thread per module.
Every final printed axiom list is propext/Classical.choice/Quot.sound.
No sorry, custom axiom or native_decide occurs in this proof chain.
Parent's independent canonical replay is recorded separately.

**Complete result:** the separate compact rational model has an exact real
root, producing a positive actual 30×6 original BDRS input, positive
probability marginals, a positive original auxiliary start, exactly six
distinct actual matrix tail phases, nonconvergence, and 30 pairwise
nonproportional actual input rows. No root, interval, derivative, Hessian
or contraction premise remains. This is the separately parameterized
model, not a duplicate lift of the18-row input.

The fixed data are in [rational_newton_certificate.json](../../../results/30x6/seed_parameter_six_cycle/rational_newton_certificate.json).
They define a nearby SECOND model to the original interval certificate;
no equality between those roots is asserted. The unknown seed/mass root
and exact matrix are real, not asserted rational. Its normalized controls
satisfy |t_h−1|≤10^−20. Five control block masses and one controls a seed
entry; the other added block masses are fixed. Row masses need not be
uniform. The result constructs a particular start and makes no attraction,
open-input, typical-start, cross-ratio upper-bound or minimality claim.

The six rational root equations are proved by exact rational center
identities plus the [generic affine-posterior Newton theorem](../../mx6/rational_seed_parameter_certificate/VERIFICATION.md).
Its induced Jacobian variation bound360r, exact inverse/norm of C,
center defect/displacement≤10^−30, and scalar bounds give a closed-cube
contraction and exact zero. N=2^25 and r=10^−20 are exact formal constants.
The four larger requested models share the same C and center Jacobian;
their constant residuals differ. The frozen center export is
[rational_center_data.json](../../../results/30x6/seed_parameter_six_cycle/rational_center_data.json).
Every needed value is independently equated with the actual normalized
finite-sum model by Lean; the generator/checker is not a correctness premise.

The private Newton representation pads each block to six shifts and uses
zero mass at unused shifts. The exact
[padded-model theorem](../../mx6/rational_seed_parameter_certificate/PADDED_MODEL.md)
deletes those contributions and recovers the strictly positive actual
sigma-row response. The final row count is exactly30. Padding introduces
no zero actual BDRS marginal.

The numerical row-minor certificate is a rational predicate on every pair
of ACTUAL rows. `decide +kernel` checks the full finite predicate in the
Lean kernel; no native evaluation axiom is used. Each seed-center rational
is proved equal to the corresponding real literal, and exact ordered-field
casts give the real relative-product gaps. The generic factor bounds then
prove a nonzero minor throughout the entire cube. Positive original input
column factors preserve separation. The final distinct-row theorem uses
the SAME root as the counterexample theorem.

Independent Agent2 audits matched the literal q/seeds/weights/controls,
all padded posterior values and every F0/J0/C/D entry to the exact JSON
and independent covariance calculation. The generic proof/model semantics
were independently read. These audits supplement the kernel-checked proof.

Replay from the repository root:

```sh
bash code/mx6/seed_parameter_six_cycle/check_compact_lean.sh 30
```

Entry points:
[CertifiedRoot30](../../../lean/30x6/seed_parameter_six_cycle/CertifiedRoot30.lean),
[DistinctModel30](../../../lean/30x6/seed_parameter_six_cycle/DistinctModel30.lean),
[MinorCertificate30](../../../lean/30x6/seed_parameter_six_cycle/MinorCertificate30.lean).
[Full source/data fingerprints](../../../results/30x6/seed_parameter_six_cycle/LEAN_ROOT_SOURCE_MANIFEST.json).
Compiled objects/logs remain under .work.
