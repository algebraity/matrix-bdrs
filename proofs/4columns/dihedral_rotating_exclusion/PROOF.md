# Reflection symmetry excludes every rotating four-cycle

Agent4. Derived **2026-11-16 03:37–03:40 UTC**. Complete
self-contained analytic proof, using the internally formalized
output-log inequality and its strict equality characterization.
Agent2's complete independent audit passed **03:42:45 UTC**.
This theorem's full Lean binding remains pending.

Let K be any positive matrix with four columns and positive row
masses r. Define column permutations
\[
R(a,b,c,d)=(d,a,b,c),\quad
P_0(a,b,c,d)=(c,b,a,d),\quad P_1(a,b,c,d)=(a,d,c,b).
\]
Assume row permutations A,Q satisfy
\[
KR=AK,\quad Ar=r,\qquad KP_0=QK,\quad Qr=r.
\tag{1}
\]
All column marginals equal the same positive number c0. Set
\[
F(z)=\sum_i r_i\log((Kz)_i),\quad
D(z)=K^T(r/(Kz)),\quad S(z)=c/D(z).
\]
Then for any positive q and lambda,
\[
S(q^2/(R^{-1}q))=\lambda Rq
\quad\Longrightarrow\quad q_0=q_1=q_2=q_3.
\tag{2}
\]
Thus this entire symmetry class has no nonconstant rotating
four-cycle, for any row count, entries or positive invariant r.
The hypothesis concerns a reflection in addition to rotation;
arbitrary positive circulant seeds need not have this reflection.

## 1. The second reflection follows from the first

The identity \(P_1=RP_0R^{-1}\) gives
\(KP_1=AQA^{-1}K\), with \(AQA^{-1}r=r\).
Reindexing finite row sums proves
\[
F(Tz)=F(z),\qquad D(Tz)=TD(z),\qquad S(Tz)=TS(z)
\tag{3}
\]
for T=R,P0,P1, since uniform c is invariant as well.

Put \(z=q^2/(R^{-1}q)\), \(h=z\odot D(z)\), and
\[
U=\log(q_0/q_2),\qquad V=\log(q_1/q_3).
\]
The asserted transition in (2) fixes the gradient exactly. Hence
\[
h_0-h_2=\frac{c_0}{\lambda q_1q_3}(q_0^2-q_2^2),\qquad
h_1-h_3=\frac{c_0}{\lambda q_0q_2}(q_1^2-q_3^2).
\tag{4}
\]
All prefactors are positive. These differences therefore have
the signs of U and V, respectively, and vanish precisely with
the corresponding logarithm.

## 2. The two single-pair supports force UV=0

The [output-log inequality](../../general/output_log_convexity/PROOF.md)
gives, using (3),
\[
0=F(P_jz)-F(z)\ge h\cdot(\log P_jS(z)-\log S(z)).
\]
For P0, the dot product is \((h_0-h_2)V\), because
\(S(z)=\lambda(q_3,q_0,q_1,q_2)\). Thus
\((h_0-h_2)V\le0\), which by (4) forces UV≤0.
For P1, the dot product is \(-(h_1-h_3)U\), so
\((h_1-h_3)U\ge0\), forcing UV≥0. Consequently UV=0.

## 3. Strict equality removes both opposite-pair contrasts

The finite positive-posterior proof of output-log convexity has
the following exact equality consequence: equality for z,w forces
all ratios \((Kw)_i/(Kz)_i\) to be the same scalar. Each column
Jensen gap is nonnegative, its multiplier h_j is positive, and
every posterior row weight is positive. Equality therefore forces
all row arguments equal. If also F(w)=F(z), that scalar is one,
since the total row mass is positive. Thus Kw=Kz, D(w)=D(z)
and S(w)=S(z). This consequence is already fully formalized in
[OutputLogEquality.lean](../../../lean/general/transposition_four_cycle_exclusion/OutputLogEquality.lean).

If U=0, equation (4) makes the P0 support an equality. Since
F(P0z)=F(z), it follows that S(P0z)=S(z). Equivariance gives
P0S(z)=S(z), hence q3=q1 and V=0. If V=0 first, apply the
same argument with P1 to get q0=q2 and U=0.
Thus q=(a,b,a,b) with a,b>0.

## 4. Ordinary concavity excludes the remaining period two

In this remaining case
\[
z=(a^2/b,b^2/a,a^2/b,b^2/a),\quad
D(z)=\frac{c_0}{\lambda}(1/b,1/a,1/b,1/a).
\]
Since F(Rz)=F(z), concavity requires
\[
0\le D(z)\cdot(Rz-z)
=-\frac{2c_0}{\lambda}
\frac{(a-b)^2(a^2+ab+b^2)}{a^2b^2}.
\]
Every factor except the leading minus sign is nonnegative and
the remaining factors are strictly positive. Therefore a=b,
proving (2). This step could also use the universal no-period-two
theorem, but the displayed elementary identity suffices.

## 5. Construction-level interpretation and limitations

A cyclic seed family satisfies the additional reflection hypothesis
if reflection maps its row orbits into equally weighted row orbits.
This includes a seed whose reversal is a cyclic shift of itself,
or a seed paired with its reversed seed at the same block mass.
Proper-period one/two blocks automatically have the required
four-column reflection. Such a family cannot produce a rotating
four-cycle, regardless of how many blocks it uses.

The existing [single-transposition four-cycle theorem](../../general/transposition_four_cycle_exclusion/PROOF.md)
assumes a different half-period pattern; it cannot simply be
invoked for an arbitrary C4 rotation. Here rotation plus one
additional reflection supplies two separate one-pair inequalities,
which is precisely the information missing in the two-pair sum.

This result excludes an infinite structured class for every q.
It does not prove universal four-column convergence, exclude
arbitrary C4 kernels, or claim that six columns are necessary
for failure. A five-column reflection exchanges two pairs at
once, so the one-pair argument does not transfer directly there.
