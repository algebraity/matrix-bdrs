# A strict speed tradeoff for two opposed physical transitions

Agent2, 2026-11-16 UTC. Complete analytic corollary before use.
This strengthens the boundary of the new [quartic separator](PROOF.md)
and applies to two actual transitions without a periodicity premise.
It is not an excursion-energy or global convergence theorem.

## 1. Same physical data and the closed product cone

Fix finite positive k_j,c_j,rho and the actual scalar map

\[
 F(x,y)=\rho\frac{\sum_jc_j(1+k_jy)/(1+k_jx)^2}
                       {\sum_jc_jk_j(1+k_jy)/(1+k_jx)^2}.
\]

Suppose two transitions of this SAME model are

\[
 F(b,a)=c,\qquad F(e,d)=f,
 \qquad 0<a\le f<b<e<c\le d.                    \tag{1}
\]

Then

\[
 \boxed{ae<bf\quad\hbox{or}\quad ce<bd.}       \tag{2}
\]

The states in (1) need not be part of one periodic word or even the
same orbit. The conclusion requires the shared physical ratios,
masses and row ratio. Choosing a different positive model for each
transition would not justify subtracting their response equations.

## 2. Positive quartic on the closed product cone

Suppose, toward a contradiction, that ae>=bf and ce>=bd. Put
Delta=ae-bf>=0 and U=ce/b. Then c<=d<=U, and U>c because e>b.
Consider the exact polynomial

\[
 P(k)=bd(1+ak)(ck-\rho)(1+ek)^2
             -ce(1+dk)(fk-\rho)(1+bk)^2.
\]

Its coefficients C0,...,C4 are those expanded in (9) of the
linked proof. Here C0=rho(ce-bd)>=0 and
C4=bcde Delta>=0. The three MIDDLE coefficients are all strictly
positive even on either or both product-equality boundaries.
Here is the complete sign check.

The rho-free part of C1 is c(bd-ef)>0 by b>f and d>=c>e.
Its rho coefficient is the affine function
R1(d)=ce(d+2b)-bd(a+2e). At the ends of [c,U] it equals

\[
 R1(c)=c(ce-ab)>0,\qquad
 R1(U)=\frac{ce}{b}\{e(c-e)+(e-b)^2+b(b-a)\}>0.
\]

Thus R1(d)>0 throughout the CLOSED interval, including d=U.
For C2 its rho coefficient is
R2(d)=be\{d(2c-2a-e)+bc\}, also affine. Its endpoint values are

\[
 R2(c)=bce\{(b-a)+(c-a)+(c-e)\}>0,
\]
\[
 R2(U)=ce\{2e(c-e)+(e-a)^2+(b-a)(b+a)\}>0.
\]

Both affine signs follow by their convex-combination formula on
[c,U]; all denominators are positive. For the rho-free part of C2,
put S=ab+2be-ef>0. Exact algebra gives

\[
 dS-2bef=(d-e)S+b\,Delta+b(e-b)^2
                    +(b-f)(e^2+2be-b^2)>0.
\]

In particular the term (d-e)S is already strictly positive under
(1); Delta need not be strictly positive. The last bracket is
(e-b)(e+b)+2be>0.

Finally put T=e+2a-2f. The identity

\[
 eT-bf=2\,Delta+(e-b)^2+(b-f)(2e-b)>0
\]

proves T>0, because e,b,f are positive. Hence dT-bf>0, as
d>=c>e. These are the rho-free factors of C3. Its rho coefficient
is bde(bc-ae)>0, since b>a and c>e. This verifies C1,C2,C3>0.
Therefore P(k)>0 for every k>0, even if C0 or C4 vanishes.

## 3. The actual response contradiction and velocity form

The two actual equations in (1) require zero positive c_j-weighted
means for

\[
 E_1(k)=\frac{(1+ak)(ck-\rho)}{(1+bk)^2},\qquad
 E_4(k)=\frac{(1+dk)(fk-\rho)}{(1+ek)^2}.
\]

Their combination bd E1-ce E4 has numerator P and a positive
denominator. It is strictly positive at every k_j>0, so its
positive weighted mean cannot be zero. This contradiction proves
(2), including both equality boundaries omitted by a strict-cone
statement.

To express (2) as a speed tradeoff, define the four positive log
increments

\[
 u_+=\log(b/a),\quad v_+=\log(c/b),\qquad
 u_-=\log(d/e),\quad v_-=\log(e/f).
\]

They are the incoming and outgoing speeds of the increasing and
decreasing transitions, respectively. Taking logarithms in (2)
gives

\[
 \boxed{u_+>v_-\quad\hbox{or}\quad u_->v_+.}   \tag{3}
\]

For example, if their current states b and e lie on opposite sides
of the fixed scalar, this compares two opposed crossings. It says
that both outgoing speeds cannot be at least the opposite incoming
speeds under the interlacing order in (1). It does not assert that
either individual crossing has outgoing speed below its OWN incoming
speed. It also does not hold without checking that interlacing order.

## 4. Boundary and convergence scope

Only the elementary logarithm order equivalence and the already
expanded universal polynomial identities are used here; no solver,
sampled sign, trajectory search or numerical integration is needed.
The result is independent of a fixed-point normalization and holds
at every positive rho. It does not require equal column masses,
reciprocal symmetry, distinct physical column ratios or a bound on
the number of columns.

For an ordered six-word, the two other actual transitions give the
strict reverse products bf<ae and bd<ce, yielding the universal
no-six contradiction. For a longer orbit these reverse products
do not automatically follow for an arbitrary selected pair of
crossings. Nor does (3) compare their energies, sum work over a
complete excursion, or eliminate an infinite recurrent minimal set.
No global two-row convergence, higher-period exclusion, new formal
client or solver-input change is asserted.
