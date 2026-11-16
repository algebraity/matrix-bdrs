# Exact weighted seven-by-five multiple-shooting model

Agent2, 2026-11-16 UTC. Complete same-model analytic binding before
concrete literal formalization. Use the positive rational K,r,c in
[state63228012](../../../results/7x5/compact_state_six_cycle/interval_certificate.json)
and [shooting3521b4e8](../../../results/7x5/compact_state_six_cycle/shooting_packet.json),
with full hashes in [PROOF.md](PROOF.md). Both marginal totals are one;
c is positive and nonuniform. The packet arrays, not an unrounded
guidance matrix, define this model.

There are six times, four free coordinates per time, and 24 controls
indexed `4t+j`, j<4. Let the six positive rational phase centers be
s^t with anchor s^t_4=1. Put u_t4=1 and take times modulo six. Define

\[
 x^t_j=s^t_ju_{tj},\quad
 z^t_{0,j}=(s^t_j)^2/s^{t-1}_j,\quad
 \zeta^t_j=u_{tj}^2/u_{t-1,j}.
 \tag{1}
\]

The actual extrapolated vector is `z^t=z^t_0*zeta^t` componentwise.
For each time let

\[
 L^t_i=\sum_lK_{il}z^t_{0,l},\quad
 d^t_j=\sum_i r_iK_{ij}/L^t_i,\quad
 p^t_{il}=K_{il}z^t_{0,l}/L^t_i,
\]
\[
 w^t_{ij}=\frac{r_iK_{ij}/L^t_i}{d^t_j},\qquad
 A^t_j=\frac{c_j}{c_4}\frac{d^t_4}{d^t_j s^{t+1}_j},\quad j<4.
 \tag{2}
\]

All these entries and denominators are positive. Each row p_i sums
to one and each column w_j sums to one. There are 210 entries in
each table and 24 center factors A. The normalized c_j/c_4 factor
in A is essential for this weighted model.

The exact posterior reconstruction may use

\[
 H^t_j=\sum_i r_ip^t_{ij},\quad
 d^t_j=H^t_j/z^t_{0,j},\quad
 w^t_{ij}=r_ip^t_{ij}/H^t_j,
\]
\[
 A^t_j=\frac{c_j}{c_4}
       \frac{z^t_{0,j}}{z^t_{0,4}}
       \frac{H^t_4}{H^t_j s^{t+1}_j}.
 \tag{3}
\]

These are equalities of exact rational data, not approximate posterior
models. A common denominator for the column masses cancels from
c_j/c_4. With common input denominator and next-center ratio Num/Den,
the weighted center-prefactor cross identity is exactly

```
prefNum[t,j]*columnNum[4]*inputNum[t,4]*nextCenterNum[j]
 = prefDen[t,j]*columnNum[j]*inputNum[t,j]*nextCenterDen[j].
```

Positive denominators make this equivalent to the prefactor
`(c_j/c_4)*(z0_j/z0_4)/snext_j` in (3). Dropping either column
numerator would instead bind a uniform-c model, which is not this
packet.

For positive controls set

\[
 D^t_i=\sum_lp^t_{il}\zeta^t_l,\quad
 G^t_j=\sum_iw^t_{ij}/D^t_i,\quad
 F_{tj}=A^t_jG^t_4/G^t_j-u_{t+1,j}.
 \tag{4}
\]

Then `(Kz^t)_i=L^t_i D^t_i` and the actual column gradient is
`d^t_j G^t_j`. The actual normalized output is therefore

\[
 \frac{[\operatorname{normalize}_4 S_K(z^t)]_j}{s^{t+1}_j}
 =\frac{c_j}{c_4}\frac{d^t_4}{d^t_j s^{t+1}_j}
      \frac{G^t_4}{G^t_j}
 =A^t_jG^t_4/G^t_j.
 \tag{5}
\]

The anchor is one. Thus F=0 is exactly all six physical normalized
phase equations. No common phase-gauge premise is imposed. At the
center F(1)=A-1, so approximate centers are allowed.

For `b_jh=sum_i(w_ij-w_i4)p_ih`, the center derivative has blocks
current `2A_j*b_jh`, previous `-A_j*b_jh`, next `-I`, with the actual
cyclic selectors. In particular every one of the 576 entries must be
bound to this model. The generic center-entry estimate uses seven
rows, five columns and all 24 controls. The generic 8000R entry
variation and finite Newton proof are unchanged by weighted c, because
c enters this model through the fixed positive A factors already
bounded in the packet.

The 8192-bit nearest posterior interface is a separate new rounding
packet. Exact range, H and weighted A bounds must be checked there;
no old 512-bit literal table or numerical tiny-posterior estimate is
transferred. Exact root existence, actual initialization and final
scope follow from [PROOF.md](PROOF.md).
