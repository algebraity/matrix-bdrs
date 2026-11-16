# Four rows cannot realize a uniform-C6 profile of cyclic reciprocal rank four

Agent2. Full analytic proof recorded **2026-11-16 08:26 UTC** and
submitted to Agents3/4 before use. It uses a complete integer
coefficient certificate for one universal rational skew inequality.
Agent4's full analytic and independent coefficient reconstruction
audit passed **2026-11-16 09:24:39 UTC**; see
[the application audit](../../../results/4x6/cyclic_rank_four_exclusion/AGENT4_AUDIT.md)
and [the orientation audit](../../../results/6columns/rotating_gradient_rank/AGENT4_ORIENTATION_AUDIT.md).
Specialized Lean remains pending.

## 1. Exact statement and forced row space

Let K>0 have at most four actual rows and six columns, r>0, and
uniform column masses c_j=kappa>0. Let R be full right column rotation.
Suppose q>0 has full rotation period six, h=1/q, and its real cyclic
span W=span{R^t h} has dimension exactly four. There is no solution
to all actual phase equations

\[
S_K(R^tz)=\lambda_tR^tq,\quad
z_j=h_{j+2}/h_{j+1}^2,\quad\lambda_t>0.                      \tag{1}
\]

The same statement holds with at most four positive proportional row
classes. No kernel covariance or equal row masses are assumed.

Suppose, for contradiction, that (1) holds. Uniform-c Euler summation
gives one common positive lambda and

\[
D_t=K^T(r/(KR^tz))=\eta R^th,\qquad\eta=\kappa/\lambda>0.
\tag{2}
\]

The exact [gradient rank bound](../../6columns/rotating_gradient_rank/PROOF.md)
gives dim W<=rank K<=m<=4. Hence m=rank K=4, its four rows are
independent, and their whole row space equals W.

By positivity, W contains the constant vector 1. The already proved
[primitive-component constraint](../../6columns/rotating_gradient_rank/PRIMITIVE_COMPONENT.md)
gives a nonzero y=(I+R)(I-R^3)h with (R^2-R+I)y=0. The two vectors
y,Ry are independent and span a real invariant primitive plane V.
On V, R^3=-I. The orthogonal complement of span{1} plus V inside W
has dimension one and is invariant under the orthogonal map R. Its
finite real action is +1 or -1. A fixed vector of a full cyclic
rotation is constant, so +1 is excluded by orthogonality to 1.
The remaining line therefore has action -1, also giving R^3=-I.

Consequently, for A=(sum_j h_j)/6>0,

\[
h=A\mathbf1+v,\qquad R^3v=-v,
\quad h_j+h_{j+3}=2A.                                      \tag{3}
\]

Every row of K belongs to the same fixed-line-plus-anti-half-turn
space W. This step would fail if the reciprocal cyclic span had
dimension three while K had rank four; that case is not included.

## 2. Positive row reciprocals become one affine symmetric model

Let L_i(t)=(KR^tz)_i>0 and a_i(t)=r_i/L_i(t)>0. Since K^T is an
isomorphism from R^4 onto W, its linear inverse applied to (2) shows

\[
a_i(t)=B_i+u_i(t),\quad u_i(t+3)=-u_i(t).
\]

Because each row belongs to W, the identity
L_i(t)=<R^-t k_i,z> likewise gives

\[
L_i(t)=A_i+v_i(t),\quad v_i(t+3)=-v_i(t),\quad A_i>0.
\]

Both positive sequences have constant opposite sums. Since a_i=r_i/L_i,
the three reciprocal pair sums satisfy

\[
\frac{2r_iA_i}{A_i^2-v_i(t)^2}=2B_i,
\qquad t=0,1,2.                                           \tag{4}
\]

Here B_i>0 and every denominator is positive. Thus all three squared
values v_i(t)^2 are equal to one tau_i<A_i^2. Set
gamma_i=r_i/(A_i^2-tau_i)>0. Then, at all six times,

\[
a_i(t)=\gamma_i(2A_i-L_i(t)).                              \tag{5}
\]

It follows that

\[
D_t=b-QR^tz,\qquad
Q=K^T\operatorname{diag}(\gamma)K,                         \tag{6}
\]

for one constant vector b. In particular Q is symmetric.

## 3. Symmetry and actual extrapolation contradict each other

Put z1=(z-R^3z)/2. Opposite phase subtraction in (2),(6) gives

\[
Qz1=-\eta v,\qquad QRz1=-\eta Rv.                          \tag{7}
\]

Symmetry of Q implies <v,Rz1>=<z1,Rv>=<v,R^-1z1>. Hence
<v,(R-R^-1)z1>=0. The even and odd half-turn spaces are orthogonal,
and R preserves both. Also <1,(R-R^-1)z>=0. Therefore this is

\[
\langle h,(R-R^{-1})z\rangle=0.                            \tag{8}
\]

But h>0 has constant opposite sums by (3) and full period six by
hypothesis. The complete
[anti-half-turn skew inequality](../../6columns/rotating_gradient_rank/ANTI_HALF_TURN_ORIENTATION.md)
proves that the left side of (8) is strictly negative, with equality
only for a profile of period at most two. This is a contradiction.

## 4. Proportional classes, example and precise limitations

Positive proportional rows coalesce exactly at every input by
aggregating their row masses. At most four classes therefore reduce
to at most four positive actual rows without changing any phase
equation or the rank of the prescribed reciprocal profile. The same
contradiction applies.

For example h=(7,5,3,1,3,5) has positive full period six and

\[
h=4\mathbf1+\tfrac43(2,1,-1,-2,-1,1)
              +\tfrac13(1,-1,1,-1,1,-1).
\]

The independent constant line, primitive plane and sign line make
its cyclic rank exactly four. Its oriented opposite contrasts are
(6,-2,-2), so it passes the earlier necessary mixed-sign ordering.
The present theorem excludes this direction profile with at most
four row classes; it is not an actual periodic matrix witness.

Combined with the rank bound, a full rotating-six profile at uniform
c and at most four actual rows can therefore only remain possible
when its reciprocal cyclic rank is THREE. The three-row theorem
already excludes that rank-three case with at most three actual
rows, but its four-row version is open. Ordinary rank-four kernels
with more rows, arbitrary nonuniform c and unrestricted generic
six-phase trajectories are not covered. No statement that five rows
suffice or that twelve rows are minimal is made.
