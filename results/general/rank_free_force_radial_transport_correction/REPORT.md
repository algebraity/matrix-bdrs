# A bounded correction for actual changing-mass work

For every positive finite kernel and positive equal-total prescribed
targets, one part of the actual logarithmic-mean mass transport has a
duration-independent signed bound. The [complete proof](../../../proofs/general/rank_free_force_radial_transport_correction/PROOF.md)
retains the same actual bare-input marginals, column velocities,
Jeffreys entropy and conditional-information loss.

After common target normalization, put `f_n=p_n-c`,
`g_n=Pi log(p_n/c)` and `J_n=Jeff(c,p_n)`. The derived minimal
nonnegative mass is `A_n=f_n*f_n^T/J_n`, defined as zero when
`p_n=c`. It satisfies `A_n*g_n=f_n` and
`0<=A_n<=M_n<=Id/2`, where `M_n` is the canonical actual mass.

The difference `N_n=M_n-A_n` annihilates the actual entropy force.
Consequently, on every honest finite block starting at `e>=3`,

\[
\sum_{n=e}^{T}(T_n-T_n^{rad})=C_{T+1}-C_e,
\qquad C_n=\tfrac12v_n^TN_nv_n,\qquad
0\le C_n\le B^2/4.
\]

Here `B` is the data-derived bound on actual velocities after the
ordinary-output prefix. Thus the absolute value of this **signed
block sum** is at most `B^2/4`, independently of block duration and
the positive starting pair. None of the existing entropy or
conditional-information loss is spent or counted twice. In exactly
three columns, `N_n` has rank one away from `p_n=c`.

The remaining transport is explicitly

\[
T_n^{rad}=\tfrac12\left[
\frac{(v_n\cdot f_{n+1})^2}{J_{n+1}}-
\frac{(v_n\cdot f_n)^2}{J_n}\right],
\]

with a zero-force quotient defined as zero. Its variables remain
coupled by the same physical recurrence. It is not an autonomous
scalar iteration. Its sign and cumulative absorption remain open;
absolute summability of the removed component is also not claimed.
The corrected energy can be degenerate at zero force and supplies
no new terminal-entry or convergence theorem.

Root, Agent2 and Agent4 independently reviewed the complete four-section,
169-line derivation. Their exact receipts and the
[final analytic gates](ANALYTIC_FINAL_GATES.json) are bound by the
[source manifest](ANALYTIC_SOURCE_MANIFEST.json). The
[verification record](VERIFICATION.md) states the actual index and
measure checks. This is an analytic result; specialized Lean verification
remains pending. No solver, numerical test or compiler was run.
Unrestricted positive `3x3`, `3xn` and `mx3` convergence remains open.
