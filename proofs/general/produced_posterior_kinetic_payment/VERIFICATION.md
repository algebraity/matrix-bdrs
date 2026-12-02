The frozen Lean sources prove the actual produced-state posterior and fast-step kinetic laws for every strictly positive (3\times3\) kernel with uniform targets. They also construct the cumulative history of each positive original initialization and identify its entropy and auxiliary variables exactly. The theorem does not assert convergence or an infinite work budget.

The before-code source is [FORMAL_ROUTE.md](FORMAL_ROUTE.md), pinned by the [source manifest](../../../results/general/produced_posterior_kinetic_payment/LEAN_SOURCE_MANIFEST.json). Its root, Agent2 and Agent4 full mathematical and installed-API gates closed before implementation. The final source manifest has SHA256 `de301678391e32443f741647e9973e2a7e5b2bcf9a587dcbe964ad056672d2eb`: seven new files, 843 lines, a complete 21-module dependency closure, 26 pinned files, 26 local import edges and 22 printed named tops.

For a positive profile (z), the implementation uses the literal probabilities

\[
A_{ij}(z)=\frac{K_{ij}z_j}{\sum_\ell K_{i\ell}z_\ell},\qquad
\nu_j(z)=\sum_i A_{ij}(z),\qquad S_j(z)=z_j/\nu_j(z).
\]

[ProducedPosteriorBasic.lean](../../../lean/general/produced_posterior_kinetic_payment/ProducedPosteriorBasic.lean) proves that column normalization (B_{ij}=A_{ij}/\nu_j), followed by row normalization with (b_i=\sum_jB_{ij}), is the actual same-kernel row projection at (S(z)). Every column of (B) sums to one. The elementary defect identity gives (b_i\le7/3), so every produced state's raw column mass is at least (3/7). Total mass three gives the upper bound (15/7), the ratio bound five, and log oscillation at most \(\log5\). These statements concern the row projection of the produced cumulative profile, not the row projection at a bare extrapolated input.

[ProducedHarmonic.lean](../../../lean/general/produced_posterior_kinetic_payment/ProducedHarmonic.lean) uses arbitrary positive current and previous profiles (q,p). With (R_j=q_j/p_j), (z_j=q_j^2/p_j), and (m_i=\sum_jA_{ij}(q)R_j), it proves

\[
R_j^+=\frac{S_j(z)}{q_j}
=\left(\sum_i A_{ij}(q)/m_i\right)^{-1}.
\]

Positive weighted averages give \(\ell/\nu_j(q)\le R_j^+\le H/\nu_j(q)\) whenever \(0<\ell\le R_j\le H\). If the current profile is produced, summing the upper bound yields (T^+\le7T), (T=\sum_jR_j\). No incoming-velocity bound is assumed.

[ProducedKineticEntropy.lean](../../../lean/general/produced_posterior_kinetic_payment/ProducedKineticEntropy.lean) defines the normalized bare column divergence and the same kinetic storage as the analytic papers:

\[
K(\nu)=D_{\rm KL}((1/3,1/3,1/3)\Vert\nu/3)
=-\frac13\sum_j\log\nu_j,
\quad L(R)=\log J_0(R),\quad
J_0(R)=\frac{\sum_jR_j}{(\prod_jR_j)^{1/3}}.
\]

It proves (L\ge\log3), invariance under a common positive scaling, (R_j^+/R_j=1/\nu_j(z)), and the exact product and work laws

\[
\frac{\prod_jR_j^+}{\prod_jR_j}=e^{3K(\nu(z))},\qquad
L(R)-L(R^+)=K(\nu(z))-\log(T^+/T).
\]

Thus a produced current profile pays (K(\nu(z))-\log7\le L(R)-L(R^+)). All entropy masses are positive and have the correct common total. Real cube roots are implemented as positive real powers; their logarithm is proved to give exactly the displayed (L).

[ProducedHistoryPayment.lean](../../../lean/general/produced_posterior_kinetic_payment/ProducedHistoryPayment.lean) constructs arbitrary positive histories (Q_0=a,Q_1=b,Q_{k+2}=S(Q_{k+1}^2/Q_k)). The indexing is explicit:

| Lean index | Paper index | Meaning |
| --- | --- | --- |
| (Q_{k+1},Q_k) | current (Q_n), previous (Q_{n-1}), (n=k+1) | input pair |
| (R_k=Q_{k+1}/Q_k) | incoming (R_n) | velocity |
| (Q_{k+1}^2/Q_k) | bare input (z_n) | entropy input |
| (k\ge1) | (n\ge2) | current profile has been produced |

[ProducedOriginalPayment.lean](../../../lean/general/produced_posterior_kinetic_payment/ProducedOriginalPayment.lean) starts from the literal original matrix (K), arbitrary positive original auxiliary (v), and targets (r_i=c_j=C/3), (C>0). The existing exact original reduction constructs (Q_0=1/v,Q_1=1) and the same seed. The new source discharges the common target scaling and proves at every original time (k\ge0)

\[
v^{\rm orig}_k=R_k,\qquad
m^{\rm orig}_{k,j}=\frac C3\nu_j(Q_{k+1}^2/Q_k),\qquad
\frac{D_{\rm KL}(c\Vert m^{\rm orig}_k)}{C}=K(\nu(z_k)).
\]

The original payment top therefore starts at original time one. It does not silently apply the produced-current trace bound at time zero. The exact product/entropy identity itself has no such produced-prefix requirement.

[ProducedKineticBounds.lean](../../../lean/general/produced_posterior_kinetic_payment/ProducedKineticBounds.lean) adds nonnegativity, both harmonic comparisons, the actual log-velocity-change bound, rare-column payment, and the finite same-original ledger. The force statement concerns the change (\log R^+-\log R=-\log\nu(z)); it does not replace this change by incoming speed. A bare column of mass at most (e^{-3\eta}/3087) pays at least \(\eta\). The finite ledger retains every nonfast positive increase explicitly:

\[
\sum_{\rm fast}(K_k-\log7)
\le L_{s+1}-\log3+
\sum_{\rm nonfast}\max(0,L_{k+1}-L_k).
\]

The source has no near-diagonal, contrast, rank, local-stability, convergence, asymptotic-regularity, work-budget or supplied-history premise in its actual original payment tops. It imports no numerical status or solver result. The optional near-diagonal support classification, arbitrary unequal targets, infinite summability and unrestricted convergence remain outside this package.

The canonical check is [check_lean.sh](../../../code/general/produced_posterior_kinetic_payment/check_lean.sh). Both independent complete 21-module empty-project-cache rebuilds pass with all 26 source hashes, ordered compiler exits and actual objects checked. All 22 named tops print exactly the standard axioms `propext`, `Classical.choice`, `Quot.sound`; all 50 raw/unique axiom reports use only those axioms. The root/Agent2/Agent4 full seven-body semantic and frozen-source gates are closed. Exact timestamps and consumed-handle evidence are recorded in [LEAN_AUDIT.md](../../../results/general/produced_posterior_kinetic_payment/LEAN_AUDIT.md) and [AGENT3_FINAL_GATES.json](../../../results/general/produced_posterior_kinetic_payment/AGENT3_FINAL_GATES.json). This certification covers the stated step laws and finite ledger, not unrestricted convergence.
