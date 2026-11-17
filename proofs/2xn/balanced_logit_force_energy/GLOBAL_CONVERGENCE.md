# Global convergence for positive two-row matrices with balanced row targets

Coordinator, 2026-11-16 UTC. Complete analytic proof, written before
specialized implementation. It closes the all-displacement scalar
inequality in the [sharp physical reduction](../balanced_logit_energy/PROOF.md).
Independent full mathematical reviews and a specialized Lean binding
are separate verification gates. The theorem permits arbitrary positive
column targets, contrast and starts. The two target row masses must be
equal; unequal target rows remain outside its scope.

## 1. Physical statement and exact scalar comparison

Let K be any strictly positive two-by-n matrix, n>=1, with positive
column targets c_j of total R>0 and row targets (R/2,R/2). Start the
original BDRS iteration at K with any positive auxiliary column vector.
Then its actual matrices converge to a positive row/column scaling of
K with BOTH prescribed marginals.

For scalar analysis normalize c by R and put k_j=K_0j/K_1j>0.
The exact original history reduction gives, after the unchanged finite
column-profile prefix, the positive scalar map

    F(x,y)=[sum_j c_j(1+k_j*y)/(1+k_j*x)^2]
                         /[sum_j c_j*k_j(1+k_j*y)/(1+k_j*x)^2].

If all k_j coincide, F is constant; Section 8 completes that case.
Otherwise define

    p(t)=sum_j c_j*k_j*exp(t)/(1+k_j*exp(t)),
    phi(t)=logit(p(t)), alpha(t)=phi'(t) in(0,1).

There is one t_star with p(t_star)=1/2. At an actual log pair (t,u),
put G=phi(t), alpha=phi'(t), v=t-u. The next log state s obeys exactly

    Y=G-v,
    H=logit(alpha*L(G)+(1-alpha)*L(Y)),
    d=s-t=-H, L(z)=exp(z)/(1+exp(z)).             (1)

The sharp reduction also proves, for every d!=0,

    W(t+d)-W(t)<G*d+J_alpha(|d|),
    W(t)=integral_(t_star)^t phi(r) dr>=0,
    J_alpha(D)=integral_0^D log(1-alpha+alpha*exp(r)) dr. (2)

This uses the strict SAME finite-measure elasticity
|phi''|<phi'(1-phi'). Force and damping are not chosen independently.
The universal inequality proved below is

    G*d+J_alpha(|d|)+(d^2-v^2)/2<=0.             (3)

## 2. Fix H and minimize a single variable

The [complete calculus reduction](CALCULUS_REDUCTION.md) shows that
(3) is equivalent to

    f(G,H):=(G-Y)^2+2GH-H^2>=2J_alpha(|H|),     (4)

with the probability mean in (1) retained. Simultaneous reversal of
G,Y,H preserves (4). We take H>0; at H=0, (3) is -v^2/2<=0.

Fix 0<alpha<1 throughout Sections 2-6. The feasible G values form
the open interval where

    Y(G,H)=logit([L(H)-alpha*L(G)]/(1-alpha))   (5)

is defined. It contains G=H, where Y=H. Every exterior point
G<=0 or G>=H has a strictly improved feasible point in

    0<G<H<Y.                                   (6)

Indeed Y_G=-alpha*L'(G)/[(1-alpha)*L'(Y)]<0 and

    f_G=2H-2(Y-G)*(1-Y_G).

For G<=0, the mean equation gives Y>H and f_G<0. For G>=H it
gives Y<=H and f_G>0. The feasible domain is an interval, so
the improving moves toward (6) remain feasible.

Within (6) put Delta=Y-G and

    k=-Y_G=alpha*L'(G)/[(1-alpha)*L'(Y)]>0.

Both Delta and k STRICTLY decrease as G increases at fixed H.
The first satisfies Delta_G=-(1+k)<0. For k, L' strictly decreases
on the positive half-line: the numerator L'(G) decreases and the
denominator L'(Y) increases because Y_G<0. Equivalently

    k_G=k[(1-2L(G))+k*(1-2L(Y))]<0.

Thus f_G=2[H-Delta*(1+k)] strictly increases and

    f_GG=2(1+k)^2-2Delta*k_G>0.                 (7)

This strict convexity retains the actual logistic constraint.

## 3. An explicit feasible interior point

Put R=exp(H)>1 and

    ell(H)=log(1-alpha+alpha*R),
    G0=ell(H) in(0,H), x=exp(G0)=1-alpha+alpha*R.

Direct substitution in (5) gives

    y=exp(Y0)=R+alpha*(R^2-1)/2.

Hence Y0>H and G0 is feasible in (6). Define

    z=y/x,
    z_min=1+(R-R^-1)/2,
    A=alpha*(R+1)^2/[4(1-alpha)],
    tau=(R-1)/(R+1) in(0,1).

The ratio z strictly decreases with alpha and has endpoint values
R at alpha=0 and z_min at alpha=1. Consequently

    1<z_min<z<R.                                (8)

The identity 1+y=(1+R)(1+x)/2 gives k0=A/z at G0.
Solving the formula for z for alpha gives exactly

    A/(R-z)=(R+1)^2/[4R*(z-z_min)]
             >=(R+1)^2/[2(R-1)^2]
             =1/(2*tau^2).                     (9)

All divided quantities are strictly positive. This is an exact
interior calculation, not an asymptotic or endpoint substitution.

## 4. A logarithmic inequality locates the minimum

For r>1, differentiation from equality at r=1 proves

    log(r)>2(r-1)/(r+1),

because the derivative of the difference is
(r-1)^2/[r(r+1)^2]>0. Expressing z_min through tau gives

    z_min=(1+2tau-tau^2)/(1-tau^2),
    2(z_min-1)/(z_min+1)=2tau/(1+tau-tau^2).

The exact positive factorization

    1-tau-tau^2+tau^3=(1-tau)^2*(1+tau)>0

therefore implies

    log(z)>=log(z_min)>2tau^2.                  (10)

Equations (9),(10) give A*log(z)>R-z. The elementary strict
bound log(w)<w-1 at w=R/z>1 gives

    R-z>z*log(R/z).

Combining these proves

    (1+k0)*log(z)>log(R)=H,
    f_G(G0,H)<0.                                (11)

At G=H, Delta=0 and f_G(H,H)=2H>0. Continuity and the strict
increase in (7) give one stationary point with

    ell(H)<G_star(H)<H<Y_star(H).                (12)

It is the global minimum. On the ordered part the derivative is
negative before this point and positive afterward; the exterior
regions have the matching signs by Section 2. Thus no unknown
boundary minimum or assumed attainment of an infimum is involved.

## 5. Differentiate the actual minimum

At the stationary point

    Delta_star*(1+k_star)=H.                    (13)

The strictly positive second derivative in (7) and the implicit
function theorem make G_star(H) smooth for H>0. Put
M(H)=f(G_star(H),H). The stationary equation removes the
G_star derivative when differentiating M. From (5),

    Y_H=L'(H)/[(1-alpha)*L'(Y)],
    M'(H)/2=G_star-H
      +H*L'(H)/[alpha*L'(G_star)+(1-alpha)*L'(Y_star)]. (14)

The probability mean supplies the exact variance identity

    L'(H)-alpha*L'(G_star)-(1-alpha)*L'(Y_star)
      =alpha*(1-alpha)*(L(G_star)-L(Y_star))^2>0. (15)

The denominator in (14) is positive. Therefore (12),(14),(15) give

    M'(H)/2>G_star(H)>ell(H).                   (16)

The minimum extends continuously to M(0)=0. Here is an explicit
bound proving this endpoint assertion. Strict concavity of L on
the positive half-line gives, in (6),
H<alpha*G+(1-alpha)*Y. Completing a square as in the
[small-displacement proof](SMALL_DISPLACEMENT.md) gives

    f(G,H)>alpha*(2-alpha)*H^2>0.

The minimum also satisfies M(H)<=f(H,H)=H^2. Thus M(H)->0
as H decreases to zero. Since J_alpha(0)=0 and
J_alpha'(H)=ell(H), the continuous function M(H)-2J_alpha(H)
has value zero at zero and strictly positive derivative for H>0.
The mean value theorem on [0,H] now proves

    M(H)>2J_alpha(H), H>0.                      (17)

Every feasible G has f(G,H)>=M(H), so (4) holds strictly for
H>0. Sign symmetry gives H<0; the zero case was checked directly.
This proves (3) for ALL real G,v and 0<alpha<1, with no bound
on displacement or physical contrast.

## 6. Strict descent of the SAME actual energy

Define the actual pair energy

    E_G(t,u)=W(t)+(t-u)^2/2>=0.

For any nonzero actual displacement d, (2),(3) give strict
decrease. If d=0 but v!=0, its exact decrease is v^2/2.
If both vanish, (1) forces G=0 and the pair is the unique fixed
pair. Hence E_G strictly decreases at EVERY nonfixed actual pair.

The physical slope and force in (1) come from the SAME positive
finite column measure. No fixed-point neighborhood, contrast cap,
periodicity, velocity bound or summability premise is imposed.

## 7. Compactness forces convergence of the whole scalar history

Let l=min k_j>0 and b=max k_j. For nonconstant ratios the actual
map F sends every positive pair into (1/b,1/l), by its positive
weighted reciprocal-mean formula. After a finite prefix every
raw log pair therefore lies in the compact square

    [log(1/b),log(1/l)]^2.

The scalar map and its energy drop are continuous on that square.
The nonnegative descending energy sequence has a limit, so the
successive drops tend to zero. Every pair accumulation point has
zero energy drop and, by Section 6, equals (t_star,t_star).
Compactness then forces convergence of the entire scalar history.

This includes arbitrary positive scalar seed pairs and aperiodic
histories. No original initialization or finite-prefix realizability
premise is left unproved.

## 8. Complete the SAME original matrix sequence

Undo the probability normalization. Write d_j=K_1j>0 and
k_j=K_0j/K_1j, with the ORIGINAL positive column targets c_j
of total R and row targets (R/2,R/2). For

    S_K(Q)=c/[K^T(r/(KQ))],

the actual deterministic cumulative seeds and recurrence are

    Q0=1/v_initial, Q1=1,
    Q_(n+1)=S_K(Q_n^2/Q_(n-1)).

Each positive output is projectively c_j/[d_j(1+k_j*x)] for
a positive scalar x. Once both members are outputs, their
parameters satisfy F exactly. The proved convergence makes
the directions of both Q_n and Z_n=Q_n^2/Q_(n-1) tend to

    q_star,j=c_j/[d_j(1+k_j*x_star)],
    x_star=exp(t_star)>0.

The balancing equation gives

    sum_j c_j*k_j*x_star/(1+k_j*x_star)=R/2,
    sum_j c_j/(1+k_j*x_star)=R/2.

Thus p_star=r/(K q_star)=(x_star,1)>0 and
c/(K^T p_star)=q_star. For every n>=1 the SAME original matrix
has the scale-invariant continuous representation

    M^n_ij=[r_i/(K Z_n)_i]*K_ij
                  *[c_j/sum_h K_hj*r_h/(K Z_n)_h].

Taking the limit along the proved direction of Z_n yields

    M^n -> diag(p_star) K diag(q_star).

Its first-row entries are c_j*k_j*x_star/(1+k_j*x_star), and
its second-row entries are c_j/(1+k_j*x_star). They have BOTH
original prescribed marginals, and all factors and entries are
strictly positive. The constant-ratio case follows from the same
formula after its constant scalar prefix.

The theorem covers every positive two-row matrix and positive
original start with balanced target row masses, arbitrary positive
column targets and arbitrary contrast. Unequal target row masses,
general three-row/column convergence and a solver-produced UNSAT
verdict are not proved. Independent full analytic gates and a
complete specialized Lean binding remain separate. No README
change accompanies this analytic source proof.

