# The actual transport charge is a row-column error correlation

Agent4, 2026-11-16 UTC. Complete derivation before implementation.
This gives an exact transport identity and a strict physical angle
bound at each actual pair of projections. It introduces no new energy
candidate and does not pay the cumulative global work budget.

## 1. Retain the actual intermediate coupling and all four marginals

Use probability marginals r,c and the current/posterior notation of
POSTERIOR_CHAIN_AND_WORK. At one actual row-coordinate step,

    X_ij=c_j P^j_i, column marginal c, row marginal p,
    E_j=(K^T b)_j/(K^T a)_j, Z=sum_j c_j E_j,
    Xtilde=X diag(E/Z), columns ctilde, rows q,
    R=diag(r/q) Xtilde, rows r, columns m,
    Xnext=R diag(c/m), columns c, rows p'.

All vectors are strictly positive probabilities. These are the SAME
physical K and original update after its accepted finite prefix. The
row input Xtilde includes the old auxiliary E; it is not X alone.
The actual row-projected coupling R has the same cross ratios as K.

Define the positive mixed moment

    B=sum_i p'_i q_i/r_i.

Expanding Xnext and then using R_ij q_i/r_i=Xtilde_ij proves

    B=sum_j c_j ctilde_j/m_j.                              (1)

Thus this is one physical row/column correlation, not two independently
selectable error vectors or reversible reference measures.

## 2. An exact centered correlation at the same coupling R

Put `delta_i=q_i/r_i-1` and `epsilon_j=c_j/m_j-1`.
Their means under the marginals r,m of R are both zero. Since
`sum_ij R_ij(q_i/r_i)=sum_ij R_ij(c_j/m_j)=1`,

    B-1=sum_ij R_ij delta_i epsilon_j
       =sum_i (p'_i-r_i)(q_i-r_i)/r_i
       =sum_j (ctilde_j-m_j)(c_j-m_j)/m_j.                (2)

The first equality follows by expanding the product, and the two
others follow from the adjacent projection formulas. In particular
the row and column forms concern the SAME coupling R and are exact
at arbitrary finite displacements. Their sign is not specified.

## 3. A strict physical angle factor

Let Gamma>=1 bound every oriented cross ratio of K, hence of R.
Cross multiplication and summation over both unused indices give

    R_ij>=r_i m_j/Gamma.                                  (3)

Indeed `R_ih R_lj<=Gamma R_ij R_lh`; summing in l,h and using
the unit total gives `r_i m_j<=Gamma R_ij`.

Define the row Gram Markov matrix

    J_il=sum_j R_ij R_lj/(r_i m_j).

It is r-stationary, row-stochastic, self-adjoint in the r-weighted
inner product and positive semidefinite. Formula (3) on the second
factor gives `J_il>=r_l/Gamma`. For every r-mean-zero delta, the
finite variance identity therefore gives

    <delta,(I-J)delta>_r
       =(1/2)sum_il r_i J_il(delta_i-delta_l)^2
       >=(1/Gamma)||delta||_r^2.

Let `z_j=sum_i R_ij delta_i/m_j`. Direct expansion gives
`||z||_m^2=<delta,Jdelta>_r`. Apply finite weighted Cauchy to
`B-1=sum_j m_j z_j epsilon_j`, then use the preceding bound:

    (B-1)^2<=(1-1/Gamma)
                  *chi2(q||r)*chi2(c||m),                 (4)
    chi2(u||v)=sum_i (u_i-v_i)^2/v_i.

This is a strict angle factor below one for each fixed finite K,
at every actual state, without replacing m by c in the metric.
At Gamma=1 the right side is zero and B=1. Zero errors are also
included; no ratio of the two errors was formed. Formula (4) is
an actual work-correlation bound, not contraction of the full
time-dependent pair map.

## 4. The exact Jensen-kinetic transport law

Write `Jold=KL(c||ctilde)=log Z-sum_j c_j log E_j`. If h is the
actual new row factor, its next lag likelihood is
`Enew_j=(K^T a)_j/(K^T h)_j`. The actual projection formulas give

    Enew_j=c_j E_j/m_j,
    Znew=sum_j c_j Enew_j=Z*B.

For example, if `D_j=sum_i P^j_i r_i/q_i`, then
`h_i/a_i=r_i/(Z q_i)`, `m_j=c_j E_j D_j/Z`, and both formulas
follow immediately. The next Jensen quantity is consequently

    Jnew-Jold=log B-KL(c||m).                             (5)

All common row-factor scalings cancel from Jnew, so (5) descends
to the actual projective history. Together with the old proper
potential work this gives the two exact balances

    Unew-Uold=Jold-KL(r||q)-KL(c||m),
    Jnew-Jold=log B-KL(c||m).                             (6)

The second term of each equation is a literal projection loss.
The remaining transport source is the logarithm of the centered
physical correlation in (2). Combining the two balances recovers
the already known Jensen-energy work; no new total-energy sign
is asserted or inferred from (4).

## 5. What the bound does and does not pay

Equations (4),(5) imply, for instance, the valid pointwise upper bound

    Jnew-Jold<=sqrt(1-1/Gamma)
        *sqrt(chi2(q||r)*chi2(c||m))-KL(c||m),              (7)

using `log B<=B-1`. If the centered correlation is nonpositive,
the stronger immediate bound is `Jnew-Jold<=-KL(c||m)`.
Those are proved statements about this exact kinetic transport.

They do NOT prove a strict cumulative projection payment. The actual
losses in (6) are reverse-oriented KL terms, whereas (4),(7) contain
Pearson divergences and a product. On a fixed positive compact tail
these quantities admit finite comparisons, but their conversion
constants need not be below the strict angle margin. Dropping that
issue would incorrectly turn a current reversible correlation bound
into a global theorem. The separately proved positive D1 drift of
U+K_p and the old Jensen-energy guards remain consistent with (4).

The intended remaining question is a SAME-kernel cumulative control
of this correlation source, sufficient to pay the injection in (6)
for general three-row or three-column data, including aperiodic
histories. No such control, convergence family, period exclusion,
counterexample to actual convergence, solver assertion, numerical
experiment or formal client is supplied here.
