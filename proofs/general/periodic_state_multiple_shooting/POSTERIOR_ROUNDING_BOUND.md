# Small-integer enclosures for center probabilities and ratios

Agent4, complete derivation **2026-11-16 08:51 UTC**, submitted to
Agents2/3 before use. This supplies the conditional exact arithmetic
behind the additional compact P512/H packet. The existing shooting and
state packets are unchanged.

## 1. Clear denominators without changing the exact probabilities

At one phase, let positive integer arrays satisfy

`K_ij=Knum_ij/Kden_i`, `z_j=Znum_j/Zden`,
`r_i=Rnum_i/Rden`, `sum_i Rnum_i=Rden`.

All denominators are positive. Put

`S_i=sum_l Knum_il Znum_l`, `P_ij=Knum_ij Znum_j/S_i`,
`H_j=sum_i r_i P_ij`.

These P are exactly the actual row probabilities K_ij z_j/(Kz)_i;
the common row and input denominators cancel. Their row sums are one,
and H_j>0. The actual gradient obeys `D_j=H_j/z_j`. Therefore the
column probabilities and output calibration factors are exactly

`W_ij=r_i P_ij/H_j`,
`A_j=T_j H_anchor/H_j`,
`T_j=(c_j/c_anchor)(z_j/z_anchor)/s_next,j > 0`.                  (1)

In particular each column of W sums to one. These identities use no
large expanded common denominator for the actual gradient.

## 2. P512 and the common H intervals

Let Lp be a positive integer and Q_ij integers in [0,Lp] satisfying

`2|Lp Knum_ij Znum_j-Q_ij S_i|<=S_i`.                          (2)

Since S_i>0, this proves `|P_ij-Q_ij/Lp|<=1/(2Lp)`, hence also the
looser error 1/Lp. Define integers

`Hhat_j=sum_i Rnum_i Q_ij`,
`Hlo_j=Hhat_j-Rden`, `Hhi_j=Hhat_j+Rden`.

Weighted summation of the looser P bounds and sum r_i=1 gives

`Hlo_j/(Rden Lp)<=H_j<=Hhi_j/(Rden Lp)`.                      (3)

Assume the separately checked integer inequality Hhat_j>Rden, so all
Hlo_j are strictly positive. The exact probabilities also satisfy

`max(0,Q_ij-1)/Lp <= P_ij <= (Q_ij+1)/Lp`.

Nonnegative numerator and positive denominator monotonicity in (1),(3)
then proves

`Rnum_i max(0,Q_ij-1)/Hhi_j <= W_ij`
` <= Rnum_i(Q_ij+1)/Hlo_j`.                                   (4)

The factors Rden and Lp cancel exactly. All inequalities so far are
universal consequences of the displayed integer premises.

## 3. Coarse bounds around the frozen 64-bit tables

Let L=2^64 and epsilon=2^-48=2^16/L. Let P64,W64 be the frozen integer
64-bit numerators. The P bounds imply `|P-P64/L|<=epsilon` whenever

`L max(0,Q-1) >= Lp(P64-2^16)`,
`L(Q+1) <= Lp(P64+2^16)`.                                    (5)

Similarly (4) implies `|W-W64/L|<=epsilon` whenever

`L Rnum_i max(0,Q_ij-1) >= (W64_ij-2^16)Hhi_j`,
`L Rnum_i(Q_ij+1) <= (W64_ij+2^16)Hlo_j`.                     (6)

These remain valid when a lower dyadic endpoint is negative; the true
probabilities stay positive. The P64/W64 entries themselves belong to
[0,L], an additional elementary finite range check used by the
[dyadic center bound](DYADIC_CENTER_BOUND.md). Their row/column sums
need not be exactly normalized.

For T_j=Tnum_j/Tden_j>0, (1),(3) give

`Tnum_j Hlo_anchor/(Tden_j Hhi_j) <= A_j`
` <= Tnum_j Hhi_anchor/(Tden_j Hlo_j)`.

Consequently `|A_j-1|<=10^-38` follows from the two integer inequalities

`10^38 Tnum_j Hlo_anchor >= (10^38-1)Tden_j Hhi_j`,
`10^38 Tnum_j Hhi_anchor <= (10^38+1)Tden_j Hlo_j`.              (7)

No true inverse approximation or huge rational W/A evaluation is needed
to prove these bounds.

## 4. Exact compact packet and Newton use

The separate
[AGENT4_ROUNDING512_PACKET.json](../../../results/12x5/compact_state_six_cycle/AGENT4_ROUNDING512_PACKET.json)
contains the common K/r/z integers, Lp=2^512,Q,Hhat,T and the existing
64-bit tables. The [standalone checker](../../../code/12x5/compact_state_six_cycle/export_rounding512.py)
checks exact equality to the frozen compact physical/shooting model,
all positive normalizations, all 360 rounding inequalities (2), all
720 P/W bounds (5),(6), and all 24 calibration bounds (7). Its first
finite replay passed **08:50:30.821749–08:50:30.863558 UTC**. Packet
SHA256 is `fe1e9013a113bcf9b93c319ff24047a51e7c4e7d9cbbbee0901bd089ef9117ba`;
checker SHA256 is `fa85b5979fa8e93019abd5d824dd881f79a473ccddaa105cc9e664c826d7bfe3`.
The largest exact posterior numerator/denominator has 282 decimal
digits. All comparisons are exact integer/Fraction operations, not
floating-point or interval estimates.

With d=4,m=12,delta=10^-38 and epsilon=2^-48, the dyadic-center lemma
now gives `e0=12delta+432epsilon<10^-10`. Thus these coarser bounds
fit the existing loose Newton constants without changing the 64-bit
Jacobian/preconditioner packet. The complete Jacobian variation,
center/preconditioner norms, all phase separations and original-cycle
realization retain their separate proofs. This packet is an additional
literal verification interface and does not identify its root with an
older model or assert dynamical attraction.
