# Exact homogeneous monodromy for the reciprocal-symmetric anti-eight family

Root, 2026-11-16 UTC. This is a before-use algebraic derivation for
Claude's proposed index restriction. It supplies exact polynomial
derivatives and positive-denominator clearing. The new topological
index theorem and its physical Lean binding remain separate premises;
no solver query is launched or changed by this packet.

## 1. Fixed physical parameters must remain fixed during differentiation

Use the positive physical model from the
[anti-eight family proof](../symmetric_antiperiodic_eight/PROOF.md):
`k=(1/M,1,M)`, `c=(eta,1,eta)/(1+2eta)`, balanced rows,
`M>1`, `eta>0`, and `T=M+1/M>2`. Write `eta=e/f`, with
`e,f>0`. These physical parameters are held fixed in every derivative.
For the positive scalar map

\[
 F(x,y)=\frac{A(x)+yB(x)}{B(x)+yC(x)},\qquad
 (A,B,C)=\sum_j\frac{c_j(1,k_j,k_j^2)}{(1+k_jx)^2},
\]

the log pair map is `G(t,u)=(log F(exp(t),exp(u)),t)`.
It is the same physical map at every phase.

The existing five-variable query eliminates `eta=-g0/p0`, where
`g0<0,p0>0`. A derivative of that substituted expression with respect
to the word parameters would differentiate a varying physical model
and would give the wrong monodromy. All derivatives below are taken
first with independent fixed `e,f,T`. Only their completed expressions
are evaluated at `e=-g0,f=p0` afterwards.

## 2. A positive homogeneous response and its exact derivatives

Represent the current and previous scalars by `x=U/V`, `y=Y/R`,
where all four numerator/denominator quantities are positive. Put

\[
\begin{aligned}
 P&=V^2+TUV+U^2, & Q&=(U+V)^2,\\
 A_h&=2V^2+2TUV+(T^2-2)U^2,\\
 B_h&=TV^2+4UV+TU^2,\\
 C_h&=(T^2-2)V^2+2TUV+2U^2.
\end{aligned}
\]

The positive polynomial response numerator and denominator are

\[
 N=f(Y+R)P^2+eQ(RA_h+YB_h),\qquad
 D=f(Y+R)P^2+eQ(RB_h+YC_h).
 \tag{1}
\]

The reciprocal-pair moment identities in the family proof show
`F(U/V,Y/R)=N/D`. More explicitly, let the raw response moments
use unnormalized masses `(eta,1,eta)`, so their common normalization
is already cancelled. Their response numerator and denominator are
`N_phys=A+yB` and `D_phys=B+yC`. Direct substitution gives

\[
 N_{phys}=\frac{V^2N}{fR(U+V)^2P^2},\qquad
 D_{phys}=\frac{V^2D}{fR(U+V)^2P^2}.
 \tag{1a}
\]

Thus the common raw clearing factor is the strictly positive
`f R (U+V)^2 P^2/V^2`. Starting with the normalized probability
masses adds the common factor `1+2eta` to this clearing factor.
In particular `N,D>0` on the stated domain. This uses the physical
middle-column mass and both positive outer-column masses.

For partial differentiation in U, keep V,Y,R,T,e,f fixed. Then

\[
 P_U=TV+2U,\quad Q_U=2(U+V),\quad
 (A_{h,U},B_{h,U},C_{h,U})=
 (2TV+2(T^2-2)U,\ 4V+2TU,\ 2TV+4U).
\]

Consequently

\[
\begin{aligned}
 N_U={}&2f(Y+R)PP_U+
 e[Q_U(RA_h+YB_h)+Q(RA_{h,U}+YB_{h,U})],\\
 D_U={}&2f(Y+R)PP_U+
 e[Q_U(RB_h+YC_h)+Q(RB_{h,U}+YC_{h,U})],\\
 N_Y={}&fP^2+eQB_h,\qquad
 D_Y=fP^2+eQC_h.
\end{aligned} \tag{2}
\]

These are polynomial identities. Since `x partial_x=U partial_U`
and `y partial_y=Y partial_Y` in these charts, the actual log
Jacobian is exactly

\[
 DG(\log x,\log y)=\frac{J}{h},\quad h=ND>0,\quad
 J=\begin{pmatrix}
 U(N_UD-ND_U)&Y(N_YD-ND_Y)\\ ND&0
 \end{pmatrix}.
 \tag{3}
\]

The second entry in the first row is the signed lag derivative.
For distinct physical ratios it is strictly negative. In raw moments,
its negative is

\[
 b=\frac{y(AC-B^2)}{(A+yB)(B+yC)}\in(0,1).
\]

Strict variance gives the positive numerator. Subtracting that
numerator from the denominator gives
`B(A+2yB+y^2C)>0`, proving the upper bound. Thus the actual
one-step determinant is positive and below one. None of these
statements assumes a proposed word is already an orbit.

## 3. Temporal order and complete positive-denominator clearing

For the proposed word
`(1/d,a,q,p,d,1/a,1/q,1/p)`, use the four current/previous charts

\[
 (U,V,Y,R)=(1,d,1,p),\ (a,1,1,d),\ (q,1,a,1),\ (p,1,q,1).
 \tag{4}
\]

Let their matrices and positive denominators from (3) be `J_i,h_i`.
Define

\[
 W=J_3J_2J_1J_0,\qquad H=h_3h_2h_1h_0>0,\qquad L=W/H.
 \tag{5}
\]

The rightmost factor acts first. If all four physical phase equations
hold, the prescribed intermediate states are the actual trajectory,
so L is the derivative of the fourth iterate at its initial pair.
Without those equations, (5) is just the derivative product at the
four supplied points; it must not be called an actual return map.

Exact two-by-two algebra gives

\[
 \det(I+L)=\frac{H^2+H\operatorname{tr}W+\det W}{H^2},\qquad
 \det(I-L)=\frac{H^2-H\operatorname{tr}W+\det W}{H^2}.
 \tag{6}
\]

Every expression in the numerators is a polynomial in the positive
homogeneous data and T,e,f. No extra denominator or sign case occurs.
Substituting `e=-g0,f=p0` after (2)-(6) retains positivity of H under
the existing guards. A future emitter can therefore express the
half-return weak sign by the single polynomial inequality

\[
 H^2+H\operatorname{tr}W+\det W\le0. \tag{7}
\]

This is an exact algebraic equivalence to a monodromy sign, not a
proof that the sign is necessary for each feasible supplied word.

## 4. What the separate index argument would establish

Reciprocity makes the log pair map odd. Hence its derivative, and
the derivative of its fourth iterate, are even. At an actual anti-four
point, `G^4(v)=-v`, so the full return derivative is `DG^8(v)=L^2`.
The symmetry-adapted map `H_map=-G^4` has derivative `-L` there.
Its weak index sign is exactly `det(I+L)<=0`.

Since `0<det L<1`, this sign implies
`1+tr L+det L<=0`, and then
`det(I-L)=1-tr L+det L>0`. It follows that
`det(I-L^2)=det(I-L)det(I+L)<=0`. This implication is separate from
the elementary clearing in (6).

The [index applicability proof](../../2xn/periodic_index_alternative/QUERY_APPLICABILITY.md)
explains the existential alternative within the complete weak-endpoint
anti-four family. It selects some possibly different orbit of the
same physical map. Neither that alternative nor the new Green/index
proof is yet a formal production premise. A full Lean binding, source
review, denominator audit and new input/backend snapshot are required
before any search uses (7). The current live query remains unchanged.

## 5. Implementation and limits of finite checks

The matching pure arithmetic module implements (1)-(7) without a
solver, division, floating point, query builder or import of the
live emitter. It accepts exact numbers or commutative polynomial
expressions. A separate checker reconstructs the raw three-column
map and derivatives using exact Fraction sums and compares every
matrix entry, temporal product and determinant numerator.

Finite checks calibrate that implementation; the identities above
are the universal argument. Test tuples need not satisfy the phase
equations and prove no cycle exists. No SAT, UNSAT, global convergence,
strict saddle, isolated-orbit assumption or complete formal index
theorem is claimed by this packet.
