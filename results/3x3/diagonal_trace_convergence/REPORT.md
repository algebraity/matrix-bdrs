# Verified convergence from a finite positive 3×3 input test

**Complete Lean verification closed 2026-11-17T05:09:59.038259+00:00.** All three independent full mathematical and source reviews passed, and both independent canonical 62-module builds passed with empty project caches. The theorem concerns the explicit sufficient condition below; unrestricted positive 3×3, 3×n and m×3 convergence remains open.

For any strictly positive original 3×3 matrix H, set Kij=Hij/Hii. Let alpha and beta be the minimum and maximum of its six off-diagonal entries, chi=beta²/alpha and tau=1/65536. Define

    B=log(1/alpha), N=ceil(2048sqrt3*B)+1,
    d=min(1/[4096*(N+1)],tau/1536,1/16).

The sufficient conditions are

    chi<1/82944, beta<=tau/1152,
    4chi<=d²/(288N).

The first condition implies 0<alpha<=beta<1, so these expressions are well defined. When they hold, the matrix iteration converges from EVERY positive original auxiliary initialization, for ANY common total C>0 with both original target vectors equal to C/3. Its limit admits positive row and column scaling factors of the SAME original H and has BOTH prescribed margins. The result has no symmetry, rank, supplied history, energy, work-budget, terminal-entry, equilibrium or future-velocity premise. No numerical threshold was evaluated.

The [actual original theorem](../../../lean/3x3/diagonal_trace_convergence/TraceOriginalConvergence.lean) constructs the raw cumulative history from H and the original auxiliary, proves convergence of its direction, and applies the original reduction directly to H. Row normalization is used to verify the coefficient condition and convergence; the final matrix and scaling factors refer to the original input. The [semantic verification](../../../proofs/3x3/diagonal_trace_convergence/VERIFICATION.md) details every interface.

The proof derives global curvature, a genuine energy storage and an invariant convergence region. The SAME actual delayed trace loses at least the full column entropy minus 4chi on every produced step. A finite detector proves that each block avoiding the invariant region has a definite entropy cost. The input condition pays the ENTIRE error on each such block. Avoiding entry forever would force a bounded-below storage to decrease without bound. After entry, compact TWO-step descent derives a stationary direction and convergence of the WHOLE tail. No period bound or assumption that failure is periodic is used.

The trace also has a literal original-state formula, after the first matrix output:

    Gamma=log[(C/3)*sum_j v_j/X_jj]-(1/3)*sum_j log v_j.

The [original trace theorem](../../../lean/3x3/diagonal_trace_convergence/TraceOriginalGamma.lean) binds this formula and its entropy payment to the SAME original matrix, auxiliary and targets. The finite detector starts after both cumulative directions have been produced; every omitted prefix is finite and explicitly accounted for.

The [frozen source manifest](LEAN_SOURCE_MANIFEST.json), hash ac1b6a6f, records 62 modules, 68 files, 36 new bodies with 3,833 lines, 89 actual custom import edges and 20 named top theorems. All three independent full source reviews passed. The author build completed at 05:04:52 UTC and the independent root build at 05:08:07 UTC on 2026-11-17. Each unchanged complete canonical driver ran in a separate private copy with an empty project cache; installed Mathlib objects were reused read-only. Both runs have 62 zero compiler exits, nonempty objects and 150 distinct allowed axiom reports. Every named top uses exactly propext, Classical.choice and Quot.sound. BOTH complete logs and ALL 62 compiled objects are byte-identical. All main and both private source copies and the prior 153-file and 26-file packages were rechecked. [Root final gates](ROOT_FINAL_GATES.json) and [author final gates](AGENT3_FINAL_GATES.json) retain the complete evidence. No extra rebuild was needed during reconciliation.

The [complete six-section analytic proof](../../../proofs/3x3/diagonal_trace_convergence/PROOF.md) remains frozen at 35135063. Its three full mathematical reviews are retained in [analytic final gates](ANALYTIC_FINAL_GATES.json). Every fixed positive off-diagonal pattern satisfies the finite test for all sufficiently small positive epsilon. This family-wide nonvacuity statement and its symbolic epsilon threshold remain reviewed analytic corollaries; they are distinct from the completed pointwise Lean theorem.

A fully reviewed [completed-square companion](../../../proofs/3x3/diagonal_trace_convergence/QUADRATIC_CIRCULATION_BOUND.md) improves the circulation error. For every positive square diagonal-one kernel of dimension p>=2, define

    b_j=sum_(i!=j)Kij*Kji,
    theta_j=max_(k!=j)[sum_(i!=j,k)Kij*Kki]/Kkj,
    delta=max_j[b_j+theta_j^2/4].

The same actual storage loses at least KL-log(1+delta) at every produced step without a prior-ratio or off-diagonal-size bound. In 3×3, delta<=2beta²+chi²/4, quadratic in epsilon for every fixed pattern. The sufficient convergence test may replace the old last condition by delta<=d²/(144N), keeping the curvature and beta conditions. All three full mathematical reviews passed; [companion final gates](QUADRATIC_ANALYTIC_FINAL_GATES.json) preserve that analytic scope. Its specialized Lean verification is pending and is not part of the frozen 351 theorem. No README edit was made.
