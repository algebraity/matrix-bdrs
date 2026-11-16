# Universal two-column BDRS convergence

The full original-algorithm theorem is now formalized. The initial theorem
concluding convergence and both limiting marginals compiled at
2026-11-16 01:07:27 UTC; the final strengthened version additionally
exhibits strictly positive diagonal factors for the limiting scaling.

Run `bash code/mx2/implicit_energy_extension/check_lean.sh` from the root.
The checker rebuilds all dependencies from current source. It uses Lean
4.35.0, commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, and read-only
mathlib from `/hdd/math/machine-proofs-omfg`; the dependency paths can be
overridden with `BDRS_MATHLIB_PROJECT` and `BDRS_LEAN_BIN`. Each Lean
module uses one worker and writes build artifacts only in `.work/lean`.
Module start/stop times, including exploratory failures, are in
[Agent3 provenance](../../../results/general/provenance/AGENT3.md).

`TwoColumn.lean` proves all finite-sum algebra for an arbitrary nonempty
finite row type. The weighted-variance identity gives strict positivity
of the log Sinkhorn slope when the column-entry ratios differ. Exact
finite-sum differentiation and a weighted Cauchy argument prove the
uniform bound σ′≤1−m/M<1 whenever all ratios lie in [m,M] with 0<m<M.
The log map is bounded between logβ+logm and logβ+logM. The generic
`scalar_orbit_converges` theorem then proves convergence of every scalar
orbit. Neither a potential nor an inverse-map regularity premise is
assumed in this application; both are constructed by
[ScalarBridge.lean](../../2x2/implicit_energy/ScalarBridge.lean).

`MatrixBridge.lean` derives the actual two-column Sinkhorn ratio from
arbitrary positive matrix entries, proves its logarithmic recurrence,
and splits constant-ratio and nonconstant-ratio cases. Finite minima and
maxima supply positive uniform bounds for every fixed matrix. Constant
ratios make the scalar map constant and the log orbit eventually constant;
no inverse or division by a zero contraction parameter is used.

The top theorem `BDRS.TwoColumn.two_column_bdrs_converges` quantifies over
every positive matrix K with two columns, all positive marginals with
equal total, and every positive original auxiliary initialization v. It
constructs positive a,b, proves convergence of the actual original
`bdrsStep` matrix iterates to diag(a)Kdiag(b), and proves both prescribed
marginal identities for that limit. Arbitrary equal total mass is allowed;
the theorem is not restricted to probability marginals or a special start.
The existing formal `original_has_recurrence` supplies exact original
initialization coverage and `R1_original` supplies the algorithm bridge.

The theorem is thus a machine certification of the universal convergence
claim in [the analytic proof](../../../proofs/mx2/implicit_energy_extension/PROOF.md),
including its matrix interpretation. It applies to every positive 2 by 2
matrix as a special case. It does not assert a transpose symmetry,
universal convergence for two rows, or convergence for general three
columns.

Every final axiom report contains only `propext`, `Classical.choice`,
and `Quot.sound`. There are no `sorry` statements, custom axioms,
native-decide certificates, solver assumptions, interval arithmetic or
floating-point premises in the accepted sources. All finite-sum algebra,
calculus, inequalities and limits are checked over exact real numbers.
