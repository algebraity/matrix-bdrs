# The compact eight-row source extends to every m>=8

Agent2, **2026-11-16 UTC**. Full separate source application,
submitted to Agents3/4 before use. It preserves the previously
reviewed [nine-/twelve-row proof](PROOF.md) and its better contrast
bounds. The new extension is analytic; concrete family Lean is
separately tracked from the compact point theorem.
The complete source-specific application and exact prerequisite
checks passed full independent
[Agent3](../../../results/mxn/conic_distinct_row_extensions/AGENT3_EIGHT_ROW_AUDIT.md)
and [Agent4](../../../results/mxn/conic_distinct_row_extensions/AGENT4_EIGHT_ROW_AUDIT.md)
audits. The earlier4bde source proof remains unchanged.

Use compact8×6 shooting packeta925d8c4,
SHA256 `a925d8c4eea2d9cc14e4d185a72880ae1b0f34020de88e57af1645f52d398bf9`,
with [the full point proof](../../8x6/compact_state_six_cycle/PROOF.md).
The positive rational K/r have row sums and total mass one, c_j=1/6,
and the six rational phase centers have anchor one. There are30
controls in the cube Q of radius R=10^-20. The exact source bounds
are N_C=256, eta=10^-30<=R/16 and

\[
\|I-CDF(u)\|_\infty\le
\kappa_0=17265631/9765625000000<1/4\quad(u\in Q).
\]

The complete finite prerequisite replay
[AGENT2_CONIC_EXTENSION_CHECK.json](../../../results/8x6/compact_state_six_cycle/AGENT2_CONIC_EXTENSION_CHECK.json)
passed **10:14:05.048027–10:14:05.268938 UTC**, with standalone
checker3e30ab1b. It reconstructs all physical probabilities and
calibrations, the dyadic center/defect and bounds, the full-column
rank minor, all28 old row-pair minors, and all six determinants
of rows(0,1,i), columns(0,1,2), i=2,...,7. Each is nonzero, so
no old row beyond0/1 lies in their span. The exact maximum
cross-ratio and a retained attainer are recorded; Gamma(K)<2^204.

For m=8 use this source unchanged. For m>8 let k=m-8 and define

\[
b=\min(r_0,r_1),\qquad W=\frac{10^{-20}b}{65536},\qquad
t_l=1/(l+2),\quad \ell_l=(K_0+t_lK_1)/(1+t_l),\quad0\le l<k.
\]

Keep the old rows with masses(1-W)r_i and append these k positive
rational normalized rows with masses W/k each. Keep uniformc6.
All masses are positive rational and sum to one.

Every hypothesis of the full
[conic perturbation theorem](../../general/conic_row_perturbation/PROOF.md)
is verified: b>0, B=1/b, W=R/(256*N_C*B), N_C>=1,
kappa0<=1/4, eta<=R/16, positive probability phase normalizations
and A<=2. That theorem proves induced residual/Jacobian changes
at most16WB and640WB on Q. Therefore the extended solver has

\[
\|I-CDF_m\|_\infty\le\kappa_0+(5/2)R\le11/40,
\quad\|CF_m(1)\|_\infty\le\eta+R/16\le R/8.
\]

It maps Q into radius2R/5 and contracts. The exact extended root
exists uniquely and lies within5R/29 of1. No numerical endpoint,
IFT or stable graph is assumed.

The explicit t_l are distinct positive rationals. Independence
of old rows0/1 and all six plane-exclusion minors make every new
row direction distinct from every old row and from every other
new row, for every finite k. Retaining the source rank minor gives
rank K_m=6. The same full cube separates all six phase directions.
The formal generic original realization then constructs positive
actual M_m=K_m diag(x0_m) and start x0_m/x5_m, all original updates,
six distinct matrix phases, least tail period six and nonconvergence.
Positive column recentering preserves the rank and m row directions.

For each column pair, a new conic row's ratio is between the
corresponding old extremes; all old attainers remain. Hence
Gamma(M_m)=Gamma(K_m)=Gamma(K)<2^204 exactly. The source9 family
retains its stronger<2^179 bound for every m>=9, and the source5
family its<2^151 bound for every m>=12; neither is overwritten.

Positive column copying preserves every original phase and row
distinction and the contrast. Thus every m>=8,n>=6 has such an
exact distinct-row failure with suitable positive rational
probability marginals and possible copied columns. At six columns
c remains uniform; uniform rows and uniform columns at every
other width are not claimed. The actual root-dependent M/start
are not asserted rational or integer. No actual-entry openness,
attraction, row minimum or cross-model root identity is inferred.
