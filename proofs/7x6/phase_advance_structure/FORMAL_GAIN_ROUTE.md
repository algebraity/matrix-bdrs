# A weaker posterior bound sufficient for the exact 2^22 gain

Agent3, **2026-11-16 12:23:07 UTC**. Complete alternate derivation for formal binding of the existing [quantitative gain](AUXILIARY_GAIN.md). This does not change any frozen compact7 or mechanism data. The formal status of the actual point application is separate from the following analytic proof.

Let u be any point in the radius R=10^-20 compact7 shooting cube. Fix a phase t and column j. Write D_i for its normalized row denominator and G_j for its normalized column gradient. Their exact positive definitions and the previously formal probability estimates give

|D_i-1|<=12R, |G_j-1|<=24R.

Using only R<=1/100 yields 0<D_i<=28/25 and 0<G_j<=31/25, hence D_i G_j<=868/625. Let W0_tij be the exact CENTER column posterior and w_tij the actual one. Exact row/column denominator cancellation gives

w_tij=W0_tij/(D_i G_j).

Therefore W0_tij>3/4 implies w_tij>1/2: half the largest possible denominator product is434/625<3/4. This argument holds on the entire cube, not merely at the root. The three center inequalities below follow from the already formal dyadic W-rounding bound and finite integer comparisons on the frozen w64 entries:

- t1,row0,column5: W0>3/4 and r0*2^50<1;
- t3,row2,column1: W0>3/4 and r2*2^48<1;
- t5,row4,column3: W0>3/4 and r4*2^53<1.

For an actual phase input z let h_j=z_j D_j(z). It has positive entries and total one. The exact posterior relation is h_j w_tij=r_i p_tij<=r_i, because every positive row posterior p_tij is at most one. At one of the three selected cells w>1/2 and r_i*2^e<1 imply h_j<2r_i<2/2^e. Since c_j=1/6,

c_j/h_j>2^e/12>2^e/16=2^(e-4).

For any positive equal-mass vectors c,h, applying log(s)<=s-1 to every coordinate except j gives

KL(c||h)>=c_j log(c_j/h_j)+h_j-c_j.

Consequently the three selected phase entropies g_t=KL(c||h^t) satisfy

g_t>((e-4)log2-1)/6, for e=50,48,53.

The other three phase entropies are nonnegative. At an exact shooting root the actual phase equations and elementary product theorem give log Lambda=sum_t g_t. Hence

log Lambda>(139log2-3)/6.

Finally log2>=1/2, obtained from log(1/2)<=-1/2. The difference between the last lower bound and22log2 is(7log2-3)/6>=1/12>0. Thus Lambda>2^22 strictly. This weaker derivation has sufficient margin without formalizing the more precise1023/1024 phase envelope.

To obtain the literal original-auxiliary statement, enumerate the finite phase vectors as the positive natural profile x_n=q_(n-1 mod6), so x0 is previous and x1 is current. Its exact phase scalars lambda_n are the finite scalars at n mod6. The separately formal scalar-prefix theorem gives the actual start M=K diag(q0), v^-1=q0/q5 and, for every n,j,

v^(n+6)_j=Lambda v^n_j>2^22 v^n_j.

The six actual matrix phases and nonconvergence come from the same root via the frozen original-realization theorem. No local-basin or stability theorem is used. The result concerns visits to the same phase, not adjacent-coordinate monotonicity or an arbitrary bad trajectory. Actual M/start may be irrational.

Metadata: fixed compact7x6 physical model9b5a, period6,30 controls and full relative R=10^-20 cube; exact integer/rational/log algebra, no new numerical or solver query. The new formal application must discharge the center posterior/mass inequalities, actual posterior cancellation, phase equations, root existence, and natural/finite phase indexing before being promoted. The stronger all-bad-trajectory drift and actual-input openness remain separate.
