# The weak-label whole reset has a leading column-potential term that cancels the frozen Port reference

Agent4, 2026-11-17 UTC. Complete private proof BEFORE use. Root
requested ONE normalized whole-reset body after the literal COLUMN
Port gain328 and independently matched the leading cancellation.
This proves that cancellation on the actual compact history domain,
including proportional roots. It identifies a surviving positive
force merit, rather than deleting the moving-model reset or turning
small static channel coefficients into a convergence argument. The
original history is independent of the auxiliary label parameter.
There is no numerical, quadrature, CAS, solver or compiler execution.

## 1. The same original history and one centered label

Keep the exact positive FOUR-row original K,r,c and the same positive
original starts of431. Probability targets have common total one;
physical total is restored by the same entropy/work scaling. Use

    z_n=Q_n^2/Q_(n-1), a_n=r/(Kz_n),
    Y_n=Q_(n+1)=c/(K^T a_n),
    J_n=diag(a_n)Kdiag(z_n)=A_n diag(p_n).

On the honest n>=4 tail, normalized actual inputs and produced row
directions lie in fixed positive compact sets. Raw common scales are
not bounded. Fix one of431's three centered Hadamard labels

    b=H_l-(E_r H_l)*ones, E_r b=0,
    max b-min b=1, |b_i|<1.

For every fixed0<epsilon<=1/8 use the SAME gauged lift
Ktilde_(i,s)=pi(s|i)K_i, rtilde=pi(s|i)r_i from431. Every original
raw Q,z,a,J,p and matrix history is independent of epsilon. Varying
epsilon below is therefore a comparison of static representations
of ONE history, not a change of its targets or time update.

At a current index abbreviate

    A=A_n, Aplus=A_(n+1), pplus=p_(n+1),
    M_j=(A^T b)_j, Mplus_j=(Aplus^T b)_j,
    Rplus_i=a_n,i/a_(n+1),i, Z=E_r Rplus,
    nu_i=r_i Rplus_i/Z, m=E_nu b.                (1)

The current coherent root posterior is EXACTLY half+epsilon*M.
The next coherent posterior is half+epsilon*Mplus. They satisfy

    E_(p_n) M=0, E_pplus Mplus=0.                 (2)

The original compact positive inputs give uniform component floors
for these two actual bare marginals. The root models stay uniformly
positive on the original row box, including epsilon=0, as328 proves.

## 2. Exact frozen future posterior and its distinct COLUMN marginal

The genuine CURRENT frozen model at the TRUE future input has root
factors alpha_g/T_g with

    T_plus=Z(1+2epsilon*m),
    T_minus=Z(1-2epsilon*m).

Direct summation, retaining the original current denominator, yields

    Mbar_e,j=(M_j-m)/(1-4epsilon^2 M_j*m),
    Thetabar_j=1/2+epsilon*Mbar_e,j,
    pbar_e,j=pbar0_j*(1-4epsilon^2 M_j*m)
                            /(1-4epsilon^2 m^2),
    pbar0_j=z_(n+1),j*(K^T a_n)_j/Z.             (3)

Indeed Theta_current,+/T_plus+Theta_current,-/T_minus equals
(1-4epsilon^2 M*m)/[Z(1-4epsilon^2 m^2)]. The ratio of the plus
summand to that sum gives the posterior formula. There is no
coherent-next posterior or column-marginal replacement here.

The joint diag(a_n)Kdiag(z_(n+1))/Z has row marginal nu, column
marginal pbar0 and CURRENT column posterior A. Consequently

    sum_j pbar0_j=1, E_pbar0 M=m,
    E_pbar_e Mbar_e=0.                            (4)

The actual future individual row laws also show pbar0 is a positive
mixture with weights nu. Original crossratio bounds keep nu in a
fixed positive box, and normalized true inputs are compact. Thus
pbar0 and pbar_e have a uniform positive component floor, independent
of epsilon. In particular M-m is centered under the SAME pbar0.

The actual COLUMN law pplus is generally different:

    pbar0=normalize[c exp(v_n)],
    v_n=log Y_n-log Q_n.                          (5)

This follows from z_(n+1)=Y_n^2/Q_n and K^T a_n=c/Y_n.
The difference between pbar0 and pplus need not vanish as
epsilon tends to0. Binary posterior differences and column-marginal
differences are separate references, as403 proves finitely.

## 3. A normalized column-potential functional with proportional continuity

Consider a bounded column vector B for which E_p B=0 under some
probability p with a fixed positive component floor. If B is constant
then B=0. Otherwise put S=max B-min B>0 and write

    B=S(t-q0), 0<=t_j<=1,min t=0,max t=1,
    q0=-min B/S=E_p t.

Thus q0 has a uniform margin from0 and1. Define the genuine half
root current posterior half+epsilon*B and let V_e(B) denote the
existing matched COLUMN potential at that posterior, with its OWN
balanced reference. A current posterior determines the kernel odds
up to a row gauge, so this value depends only on B,c and epsilon.

We establish its normalized limit without a smooth model inverse.
Put lambda=epsilon*S, X=t-q0 and use the scalar shift
xi=xi_current+lambda*u. Then

    G_lambda,j(u)
      =[sig(logit(1/2+lambda X_j)+lambda*u)-1/2]/lambda,
    G_0,j(u)=X_j+u/4.                            (6)

This is smooth and EVEN in lambda at0. The assertion follows from
sig(-v)=1-sig(v) and logit(1/2-lambda X)=-logit(1/2+lambda X),
or from the integral formula for a smooth divided difference.
Negative lambda is used only for this algebraic extension.

For u between0 and ustar_0=-4E_c X, the extreme values of G_0
have uniformly positive opposite signs. Indeed the corresponding
normalized zero lies between q0 and E_c t, and the latter also
has margin at least cmin. The same signs persist on an expanded
compact interval for small |lambda|. The projection equation

    E_c[G_lambda/(1+v_lambda G_lambda)]=0          (7)

therefore has a unique positive-support solution. Its denominator
is at least cmin by the exact normalization E_c(1/Bproj)=1.
Both v_lambda and its fixed-order derivatives are uniformly bounded
on this normalized compact domain, by the strict scalar implicit
argument of328. No derivative of the chosen min/max columns is taken.

The balanced ustar_lambda is smooth and even, with
ustar_lambda=ustar_0+O(lambda^2), since the derivative of E_c G_0
in u is1/4. Integration of the EXISTING chord force gives exactly

    V_e(B)=lambda^2 integral_(ustar_lambda)^0
       Cov_c(G_lambda(u),log[1+v_lambda(u)G_lambda(u)])du.

Uniform smoothness and evenness of the integral prove

    V_e(B)=epsilon^2 Phi_c(B)+O(epsilon^4 S^4),    (8)

uniformly on the bounded positive-moment domain just described.
For B=0 set both sides to0 directly. This also proves continuity
through S=0; it does not assign an ordinary inverse or nontrivial
scalar Hessian to a proportional model.

An equivalent unnormalized expression for the leading value is

    Phi_c(B)=4 integral_(-E_c B)^0
       Cov_c(B,log[1+v_q(B+q)])dq,
    E_c[(B+q)/(1+v_q(B+q))]=0.                  (9)

All denominators in(9) are positive; the multiplier belongs to
the support-positive extended affine interval, not necessarily
to the positive original row-coefficient interval. Formula(9)
follows from(6)--(8) by q=S*u/4 and rescaling the multiplier.

The exact zero-contrast calculation of328, now differentiated with
respect to the ADDITIVE shift q, gives

    d_q Cov_c(B,log[1+v_q(B+q)])
      =E_c[(B+q)^2/Bproj]/E_c[(B+q)^2/Bproj^2]
      in[cmin,Bmax].                            (10)

There is no division by v_q, including at balance. The upper support
bound Bmax is uniform on the normalized compact domain. Integrating
from the unique zero q=-E_c B proves

    2cmin*(E_c B)^2<=Phi_c(B)<=2Bmax*(E_c B)^2.   (11)

Hence Phi>=0, with zero EXACTLY when E_c B=0. It is positively
homogeneous of degree2, by a scalar change of variable in(9).
It is continuous away from B=0 by the scalar implicit formula, and
at B=0 by(11). On each relevant bounded compact moment domain it
is therefore uniformly continuous.

Near a FIXED nonzero balanced shape, (10) equals1 at balance, so
Phi_c(B)=2(E_c B)^2+o((E_c B)^2). Equivalently this local coefficient
is valid when the normalized mean |E_c B|/osc(B) tends to0 on the
normalized compact shape set. It is NOT uniform merely because the
whole vector B tends to0: homogeneity preserves the ratio for a
scaled unbalanced shape. The global bounds are(11).

## 4. Every genuine weak COLUMN kinetic is fourth order

All current, TRUE OLD, frozen future and unforced future states here
are ordinary outputs of their OWN fixed current model at positive
inputs. Its log-likelihood diameter d is O(epsilon), uniformly on
the complete original compact state domain, by431.

For any two such physical scalar ratios, |xi-xi_lag|<=d and the
posterior range along their interval is at most d/4. The centered
log-denominator difference has c norm at most d^2/8, as328 proves.
Thus the EXISTING column kinetic satisfies

    0<=Kcol<=(d^4)/128=O(epsilon^4).              (12)

This applies in BOTH the current and next coherent models, with
their true old inputs. It does not compare a row-EVEN kinetic with
the column kinetic or delete a model reset. Raw output scales drop
only from their centered profile differences.

Equations(8),(12) imply that the current full storage E_l,n of431
has the uniform normalized limit

    E_l,n/epsilon^2 -> Phi_c(M).                  (13)

There is no leading velocity inventory in(13), even when the finite
epsilon full storage has a unique zero at the original FIXED PAIR.

## 5. The SAME-model unforced future has vanishing leading potential

Write Ycur=Y_n, Yold=Y_Ln(z_(n-1)) and zhat=Ycur^2/Yold for this
root's true unforced input. The centered log difference of Yold and
Ycur is O(epsilon^2) by the argument of(12), before squaring it.
Up to one common positive input scalar we can therefore write

    zhat=Ycur*exp(delta_z), ||delta_z||_infinity=O(epsilon^2).

Define the probability p_ref=normalize[c exp(delta_z)] and
m_ref=E_p_ref M. Then

    p_ref=c+O(epsilon^2),
    m_ref=E_c M+O(epsilon^2).                     (14)

This is a comparison input representation, not a change of the
actual original recurrence. The row denominators at this SAME
unforced input give the exact posterior

    Theta_unforced=1/2+
          epsilon*(M-m_ref)/(1-4epsilon^2 M*m_ref). (15)

It follows that E_c Theta_unforced-1/2=O(epsilon^3), uniformly on
the original compact domain. On the physical scalar interval the
ordinary derivative E_c[Theta(1-Theta)] has a fixed positive lower
bound. Thus xi_unforced differs from the SAME model's balanced
ratio by O(epsilon^3). The normalized scalar calculation of328
also bounds |V''| uniformly above there. Since V=V'=0 at balance,

    V_currentmodel(xi_unforced)=O(epsilon^6),
    H_currentmodel(Yunforced,Ycur)=O(epsilon^4). (16)

At a proportional root all terms are0 directly. The margins used
here include the enlarged positive unforced-input box of328, and
do not rely on an asserted self-map of the original input box.

## 6. Exact leading Port, WHOLE reset and their cancellation

Return to the actual current and next coherent original states.
The frozen field in(3) converges uniformly to M-m. Each such field
is centered under its own genuine positive pbar_e; its limit is
centered under pbar0. Formula(8) and uniform continuity of Phi give

    H_currentmodel(Ybarfuture,Ycur)/epsilon^2
                               ->Phi_c(M-m).     (17)

This limit remains uniform through proportional roots. Indeed all
these fields are bounded and have positive-moment component floors;
when their oscillation vanishes the bound(11) controls the value.
No model-space Hessian across that set is assumed.

Use the LITERAL definitions of431, with no swap of column references:

    Loss_l,n=E_l,n-H_Ln(Yunforced,Ycur),
    Port_l,n=H_Ln(Ybarfuture,Ycur)-H_Ln(Yunforced,Ycur),
    Reset_l,n=E_l,n+1-H_Ln(Ybarfuture,Ycur).

Combining(13),(16),(17) gives the simultaneous uniform limits

    Loss_l,n/epsilon^2 ->Phi_c(M),
    Port_l,n/epsilon^2 ->Phi_c(M-m),
    Reset_l,n/epsilon^2 ->Phi_c(Mplus)-Phi_c(M-m),
    (Port_l,n+Reset_l,n)/epsilon^2 ->Phi_c(Mplus). (18)

The frozen-reference potential cancels EXACTLY already in the
finite sum Port+Reset=E_l,n+1-H_Ln(Yunforced,Ycur). It is not paid
by a new information reserve. The last limit in(18) is generally
positive, not an automatically favorable residual. The actual
whole reset contributes at the SAME epsilon-squared order as Port.

The compactness is only over the original honest actual domains;
unforced references have their explicitly enlarged positive box.
These uniform finite-state limits make no interchange of time
infinity with epsilon0 and give no sign to a fixed-epsilon mean.

For all three genuine centered Hadamard labels,

    E_c Mplus_l=H_l^T f_(n+1),
    f_(n+1)=A_(n+1)c-r, sum_i f_(n+1),i=0.

Thus their averaged limiting supply is a force merit satisfying

    (1/3)sum_l Phi_c(Mplus_l)
                    >=(2cmin/3)||f_(n+1)||_2^2. (19)

It vanishes exactly at the original CURRENT next row direction
astar by strict original U convexity. It does not observe an
independent lag at this leading order. In particular a leading
force merit is not a new full fixed-pair Lyapunov function.

## 7. What must enter the genuine four-direction signed-work proof

The centered-label algebra, positive-support normalization and
the cancellation(18) use only a fixed centered bounded label and
the genuine original joint. The same computations can be made at
other finite row counts; they do not spend the specifically FOUR-row
Hadamard strict-DD NEW-clock constraint. Hence small static label
channel gains or small epsilon alone cannot close the desired
row-count theorem. A real signed work estimate must use the actual
posterior/Burg dynamics and the distinctive four-row geometry.

In particular328's negative future-based COLUMN Port Bregman is
valid, but it cannot erase the leading whole reset in(18). The
separately reviewed honest plateau356 makes Port and that Bregman
exactly zero while the normalized whole reset is positive on a
convergent original history. That guard does not rule out payment
by the SAME physical conditional information or signed finite blocks.

The finite403 posterior repair keeps its own small SAME-loss
coefficient and every marginal/cross term. Equation(3) and(5)
explain why its small binary posterior error cannot replace the
frozen COLUMN law by pplus in any of(17),(18). One-sided Jensen,
row-EVEN probability and column-chord quantities remain distinct.

No nonpositive mean Port+Reset, global convergence, five necessary
distinct row directions, extra canonical loss, new descending
global energy, numerical execution, standalone publication,
specialized Lean or old-source/README edit is asserted. The main
universal at-most-four-direction objective remains ACTIVE and OPEN.
