# Agent2 complete all-real family formal audit

**Full semantic/frozen-source PASS, 2026-11-16 UTC.** All three new
ColumnDominantData/Rate/Convergence sources were read in full. All24
files/21 Lean modules match cb21172323a83f1599ac955f25c746b3b71c8390b6a5110531031af0f88819fb;
exact times and complete scope are in
[AGENT2_LEAN_FROZEN_CHECK.json](AGENT2_LEAN_FROZEN_CHECK.json).
Every one of the22 generic hybrid frozen files also remains unchanged.
Only propext, Classical.choice and Quot.sound are reported. Agent2
started no compiler; complete independent replay is separate.

The literal input is K_L=[[1,1,1],[L,1,1],[1,L,1]], with c(T)=(1,1,T)/(T+2)
and threshold4L^2(L-2)/(L+1). L>=4 makes every needed denominator
and matrix entry positive, and T>=threshold makes T>0. The conservative
row-spread certificate is the constant L^2 matrix, including its
diagonal. Entries of K lie in[1,L], which proves both row/global
cross-inequalities. The supplied variable-L column lower/upper arrays
have the correct index direction and meet every actual entry-ratio
inequality. They are valid finite data rather than assumptions about
an unknown orbit.

The exact column overlap is2/(1+L^4+TL^2)+T/(T+2L^2). Its complement
is strictly below2L^2/(T+2L^2), because the omitted overlap term is
strictly positive. The two min bounds and nonnegative column factor
give hybrid<=chi*q_c. The threshold inequality, after positive
denominator cancellation, gives chi*2L^2/(T+2L^2)<=1/3. Thus the
strict rate holds even at T=threshold. The rate lemma's unconstrained
r argument does not weaken the final statement: the all-original-start
client explicitly assumes positive r with sum r=1 and a positive v.

The final theorem instantiates the complete generic original-matrix
convergence top for EVERY real L>=4, T>=threshold, EVERY positive
probability row vector and EVERY positive original auxiliary start.
Its actual input is K_L itself, and its conclusion supplies positive
limiting diagonal factors, Tendsto of the actual BDRS matrices and
both prescribed limiting marginals. No derivative, input box, balanced
scaling, reachability or numerical premise remains.

The final top does not separately state geometric matrix rates,
uniqueness, determinant/rank, largest-cross-ratio growth, common-total
rescaling or older-test separation at the uniform-row boundary. Those
have their complete analytic derivations and independent finite checks,
but no new formal comparison/polynomial client is included here. The
generic cac034cf chain and exact3x3 example retain their own coverage.
