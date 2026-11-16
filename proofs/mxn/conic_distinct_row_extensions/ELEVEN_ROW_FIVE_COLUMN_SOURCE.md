# The compact eleven-row five-column source extends to every m>=11

Agent2, **2026-11-16 UTC**. Full separate analytic application,
submitted to Agents3/4 before use. Earlier source proofs and
their exact point data remain unchanged. The source point has
its own formal chain; this explicit all-distinct-row family is
separately analytic pending independent application review.

Use compact11×5 shooting packetf2dc87fe,
SHA256 `f2dc87fe7c68e67464389e2d5c0cc44f6fd4258836c3dc6d7035dd96520dcf57`,
and its [full point proof](../../11x5/compact_state_six_cycle/PROOF.md).
K is positive rational with normalized rows, r is a positive
rational probability vector and c_j=1/5. The six positive rational
centers have anchor one; there are24 controls in Q, radius R=10^-20.
The exact source bounds are N_C=64, eta=10^-30<=R/16 and

\[
\|I-CDF(u)\|_\infty\le
\kappa_0=56328131/48828125000000<1/4\quad(u\in Q).
\]

The complete independent finite prerequisite check
[AGENT2_CONIC_EXTENSION_CHECK.json](../../../results/11x5/compact_state_six_cycle/AGENT2_CONIC_EXTENSION_CHECK.json)
passed **11:29:42.706317–.947493 UTC**. Standalone checker3e30ab1b
reconstructed the physical probabilities/calibrations, all center
arrays/bounds, rank5 minor, all55 old-row minors and all nine
determinants of rows(0,1,i), columns(0,1,2), i=2,...,10. Every
plane-exclusion determinant is nonzero. The source maximum
cross-ratio and a retained attainer are exact; Gamma(K)<2^151.

For m=11 keep this source. For m>11 put k=m-11 and

\[
b=\min(r_0,r_1),\qquad W=\frac{10^{-20}b}{16384},\qquad
t_l=1/(l+2),\quad\ell_l=(K_0+t_lK_1)/(1+t_l),\quad0\le l<k.
\]

Keep old rows with masses(1-W)r and append ell_l with masses W/k.
All physical rows and masses are positive rational; masses sum
to one. Keep uniformc5. Here B=1/b and
W=R/(256*N_C*B), exactly the explicit mass in the full
[conic perturbation theorem](../../general/conic_row_perturbation/PROOF.md).
All its other hypotheses were checked above. On Q it bounds
residual/Jacobian perturbations by16WB/640WB in induced norm.
Consequently

\[
\|I-CDF_m\|_\infty\le\kappa_0+(5/2)R\le11/40,\qquad
\|CF_m(1)\|_\infty\le\eta+R/16\le R/8.
\]

The new solver contracts Q and sends it into radius2R/5. It has
a true unique root within5R/29 of1, without a numerical endpoint,
IFT or stable graph. No equality or inequality with the old
control root is asserted.

Independence of old rows0/1 and the nine plane-exclusion minors
show that every new row is nonproportional to every old row.
Distinct t_l give distinct new directions. The retained source
minor gives rank5 for every m. The same full Q separates the six
directions. The generic original realization constructs positive
actual M_m=K_m diag(x0_m) and start x0_m/x5_m with every original
update, six distinct matrix phases, least period six and
nonconvergence. Positive column recentering preserves rank and
all m distinct row directions.

Each new row's column ratio is between the corresponding old
extrema and all old attainers remain. Hence exactly
Gamma(M_m)=Gamma(K_m)=Gamma(K)<2^151 for every m>=11.
Positive [column copying](../positive_column_splitting/PROOF.md)
gives every m>=11,n>=5 with suitable positive rational probability
marginals, the same contrast and all row directions distinct;
columns may repeat. At five columns c is uniform. No arbitrary
uniform row/column prescription, actual-input openness, attraction,
rational/integer actual M or rational start follows. The explicit
family's full Lean closure remains separate from the source point.
