# Three positive rows cannot realize a full rotating six-cycle at uniform c

Agent2. Full analytic proof recorded **2026-11-16 08:03 UTC**.
The finite harmonic argument was independently checked at proposal level
by Agent4. This full writeup was submitted to Agent3/4 before use. Agent4's
independent full six-section analytic audit passed at08:06 UTC.
Agent3 review and specialized Lean remain pending.
No claim about unrestricted non-permutation three-row cycles is made.

## 1. Statement and constant phase gauges

Let K be a positive m-by6 kernel, m≤3, r>0 and c_j=\kappa>0 uniform.
For the full cyclic rotation R, there is no positive full projective
period-six q satisfying all six actual direction equations
\[
S_K(R^tz)=\lambda_tR^tq,\qquad
z=(R^{-1}q)^2/(R^{-2}q),\qquad\lambda_t>0.
\tag{1}
\]
No row covariance, equality of row masses or special row seeds is assumed.
The same conclusion holds for any positive kernel with at most THREE
proportional row classes, by exact row coalescence in Section6.

Put h=1/q. Euler summation at every phase gives
\[
\lambda_t=\frac{\kappa\sum_jz_j/q_j}{\sum_i r_i}=:\lambda>0.
\tag{2}
\]
Thus all actual gradients have the common form
\[
D_t=K^T(r/(KR^tz))=\eta R^th,\qquad\eta=\kappa/\lambda>0.
\tag{3}
\]
Uniform c is substantive here. Under merely opposite-pair equality,
the whole six-phase gradient orbit need not have this common rotated form.

## 2. Rank and the primitive projection determine the whole row space

Let W=span{R^th}. The
[gradient-rank theorem](../../6columns/rotating_gradient_rank/PROOF.md)
gives \(\dim W\le\operatorname{rank}K\le m\le3\). Positivity gives
\(\mathbf1\in W\) by averaging the six rotations of h.

The already proved
[primitive-component obstruction](../../6columns/rotating_gradient_rank/PRIMITIVE_COMPONENT.md)
shows that the following vector is nonzero:
\[
y=(I+R)(I-R^3)h\ne0.
\tag{4}
\]
Indeed y=0 would make \(\delta=(I-R^3)h\) satisfy Rdelta=−delta,
so its six entries alternate a,−a. The three proper opposite contrasts
would be equal, forcing R3h=h by that obstruction, contrary to full
period six.

The rotation satisfies R6=I. Therefore the exact polynomial identity
\[
(R^2-R+I)y=(R^3+I)(I-R^3)h=0.
\tag{5}
\]
y and Ry are independent over the reals: if Ry=ay, then
\((a^2-a+1)y=0\), impossible for nonzero y since
\(a^2-a+1=(a-1/2)^2+3/4>0\). They have zero coordinate sum, so
\(\mathbf1,y,Ry\) are three independent members of W.
It follows that m=3, rankK=3 and
\[
W=\mathbb R\mathbf1\oplus W_1,\qquad
W_1=\operatorname{span}\{y,Ry\},\quad
(R^2-R+I)|_{W_1}=0.
\tag{6}
\]
Every actual gradient belongs to the row space of K. Their span is W
by (3). Both spaces now have dimension three, so the row space of K
is exactly W and its three positive rows form a basis of W.

## 3. The two row quantities are positive first harmonics in time

Define the positive row-denominator and row-coefficient sequences
\[
L_i(t)=(KR^tz)_i,\qquad a_i(t)=r_i/L_i(t),\qquad 0\le t<6.
\tag{7}
\]
Each sequence is a constant plus a primitive first harmonic on the six
sample times. Here are all details establishing that assertion.

First K^T maps R3 injectively onto W, since its three rows are independent.
Let B:W→R3 be its linear inverse. By (3),
\(a(t)=B(\eta R^th)\). Decompose h using (6). The constant component
is fixed, and its W1 component satisfies (5) under time rotation.
Every linear functional of this orbit is therefore a constant plus
a scalar sequence f satisfying
\(f(t+2)-f(t+1)+f(t)=0\).

Second, each kernel row k_i belongs to W, and
\[
L_i(t)=\langle k_i,R^tz\rangle=\langle R^{-t}k_i,z\rangle.
\]
The inverse action on W1 satisfies the same quadratic relation, obtained
by multiplying (5) by R^-2. Thus L_i has the same constant-plus-harmonic
form. Neither assertion assumes z lies in W.

Explicitly, all zero-mean six-sequences satisfying that quadratic
recurrence lie in the plane spanned by
\[
u=(2,1,-1,-2,-1,1),\qquad
v=(0,1,1,0,-1,-1).
\tag{8}
\]
These two sequences satisfy it and their entries at times0,1 are
independent. A second-order recurrence is determined by those two entries,
so they span every such sequence. Consequently a_i,L_i lie in
\(\mathcal H=\operatorname{span}\{\mathbf1,u,v\}\).
They are strictly positive at every time and obey
\[
a_i(t)L_i(t)=r_i>0\quad\text{for every time}.
\tag{9}
\]

## 4. Positive first harmonics cannot have a constant reciprocal product

We prove the finite algebraic fact needed for (9). Let
\[
f=\alpha\mathbf1+bu+cv,\qquad
g=\beta\mathbf1+du+ev,
\]
and assume both are positive six-vectors with coordinatewise product a
fixed positive constant. Introduce
\[
u_2=(2,-1,-1,2,-1,-1),\qquad
v_2=(0,1,-1,0,1,-1).
\]
Direct coordinate multiplication gives
\[
u^2=2\mathbf1+u_2,\qquad
v^2=(2\mathbf1-u_2)/3,\qquad uv=v_2.
\tag{10}
\]
The five vectors \(\mathbf1,u,v,u_2,v_2\) are mutually orthogonal,
with squared norms 6,12,4,12,4, respectively. Hence the coefficients
of u2 and v2 in the constant product fg must separately vanish:
\[
3bd-ce=0,\qquad be+cd=0.
\]
But direct polynomial expansion proves
\[
(3bd-ce)^2+3(be+cd)^2=(3b^2+c^2)(3d^2+e^2).
\tag{11}
\]
Thus either b=c=0 or d=e=0. One factor is constant and strictly positive.
Its positive constant product with the other factor forces the other
factor constant as well. This proves the claim for all positive data,
not just sampled coefficient values.

## 5. Contradiction and exact scope

Apply Section4 to each pair a_i,L_i in (9). Every a_i(t) is constant
in time. Hence \(D_t=K^Ta(t)\) is constant, and (3) makes R^th constant.
That contradicts full rotation period six. Thus (1) is impossible.

The use of exactly three rows is essential at the injective inverse
step in Section3. A redundant collection of more than three rows can
have ordinary rank three while its coefficient vector r/(Kz) is not
uniquely determined by the gradient. This proof therefore does NOT
exclude all ordinary-rank-three kernels.

The result gives a mechanism-specific lower bound of at least four
positive rows, or four distinct proportional row classes, at uniform c.
It does not prove that four rows suffice, that twelve rows are minimal,
or that arbitrary three-row non-permutation cycles are impossible.
Generic reciprocal profiles separately require six independent rows
by the rank theorem; the present argument also excludes their rank-three
full-period degeneracy when only three rows are available.

## 6. At most three proportional row classes

If row i of a larger positive K is \(s_iL_{g(i)}\), s_i>0, with at
most three positive representative rows L, then for every input z>0,
\[
D_K(z)=\sum_i\frac{r_i s_iL_{g(i)}}{s_iL_{g(i)}z}
=\sum_g\frac{(\sum_{i:g(i)=g}r_i)L_g}{L_gz}.
\]
All used class masses are positive, so S_K is exactly the S map of this
at-most-three-row positive kernel. Every hypothetical rotating phase
relation survives, contradicting Sections1--5. This is exact all-input
coalescence; no nonlinear mixture approximation is made.

The proof uses the already written rank/primitive constraints and finite
six-point identities. The [exact checker](../../../code/3x6/no_rotating_six_cycle/check_harmonics.py)
verifies the complete Gram table, (10)--(11) and the product coefficient
identities by unbounded rational/integer polynomial operations. No
numerical search, solver or outside harmonic-analysis theorem is used.
