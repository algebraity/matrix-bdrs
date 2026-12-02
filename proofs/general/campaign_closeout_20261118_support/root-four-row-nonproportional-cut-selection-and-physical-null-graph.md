# Nonproportional half cuts retain every dominant actual direction in four-row rank three

Root, 2026-11-18 UTC. Complete private proof BEFORE use. This addresses
the proportional-root obstruction for an UNWEIGHTED binary fibre
storage, whose values need not extend continuously to a proportional
model. No such extension is used. The original four-row history is
unchanged. A fixed selection of at least two Hadamard cuts avoids every
proportional model on the honest compact domain and retains a dominant
NEW axis at every nonzero actual step. Agent4 checked the null-graph
and force/old-moment algebra during development. No program or new
scalar unforced-contraction theorem is used.

## 1. Original factors, the exact lift, and the fixed selection

Let K>0 have FOUR literal rows and finitely many columns, ordinary
rank at least three, and positive ORIGINAL probability targets r,c.
Rows may be proportional, as in an exact four-row representation of
a genuine three-row problem. Keep the SAME positive original starts
and cumulative history

    z_n=Q_n^2/Q_(n-1), a_n=r/(Kz_n),
    Y_n=Q_(n+1)=c/(K^T a_n).

Use honest n>=4 and a fixed derived balancing factor astar. Put

    H1=(1,1,-1,-1)/2, H2=(1,-1,1,-1)/2,
    H3=(1,-1,-1,1)/2, H^T H=I, H^T ones=0,
    x=Pi0 log(a/astar)=H y,
    b_l=H_l-(E_r H_l)*ones.

Each b_l has two distinct values b_minus<0<b_plus, range one,
and the sign partition of H_l. Fix ONE0<epsilon<=1/8 and exactly
431's gauged positive clone lift

    pi(s|i)=product_l[1/2+s_l epsilon b_li],
    Ktilde_(i,s)=pi(s|i)K_i, rtilde_(i,s)=pi(s|i)r_i.

Its literal raw factors, Q,z, auxiliary, full matrices after summing
clones, and all full/conditional information are the original ones.
All three cut targets are half. Omitting a comparison below deletes
no original row, label or part of the original history.

If rankK=4, retain J={1,2,3}. If rankK=3, choose a fixed nonzero
vector v spanning ker(K^T). It has both signs, since K is positive.
If v has full support with two positive and two negative entries,
there is exactly one unordered Hadamard cut m matching its signs.
Orient v so sign(v_i)=sign(H_m,i), and retain

    J={1,2,3}\{m}.                              (1)

In all other rank-three cases retain all three cuts. Thus |J|>=2.
This selection depends only on the ORIGINAL K, not time, starts or
the auxiliary label parameter. It makes no heavy/light premise.

## 2. Every retained model is nonproportional, with quantitative contrast

For ANY positive factor a, not necessarily produced, define

    A_i^j=a_i Kij/(K^T a)_j, M_l,j=(A^T b_l)_j.

The geometric half-root construction of431 gives its coherent
posterior Theta_l,j=1/2+epsilon M_l,j. The fixed root kernel has
odds a row-gauge multiple of Theta/(1-Theta). Therefore the two
root rows are proportional exactly when M_l is constant, say k.
Because each posterior A^j is strictly positive,

    b_minus<k<b_plus,
    K^T[a*(b_l-k*ones)]=0.                       (2)

Every entry of the bracketed vector is nonzero, with the SAME
two-plus/two-minus sign pattern as cut l. If rankK=4, (2) is
impossible. At rank three it is possible only if the fixed null
vector v has full support and the same unordered sign partition.
Consequently it is impossible for every l in J defined above.
This proves nonproportionality on ALL positive factors for the
retained cuts, without assuming a produced intermediate state.

For an actually produced a, A p=r for its true positive bare column
marginal p. Hence E_p M_l=E_r b_l=0; a constant M_l would in fact
be zero. The stronger arbitrary-a argument above was needed to
justify compact auxiliary row boxes without silently using this
produced-state equality off that domain.

Let B be any fixed compact positive row-direction box containing
the honest original row factors in the gauge a=astar exp(Hy).
Such a model-only box exists from the ordinary output bounds.
For each retained cut osc(M_l)>0 everywhere on B. By continuity
and compactness there is s0>0 with

    osc(M_l)>=s0 for every a in B and l in J.

Since |M_l,j|<1 and epsilon<=1/8, logistic differentiation gives

    4epsilon osc(M_l)<=d_l
       :=osc_j log(L_l,+j/L_l,-j)
       <=(64/15)epsilon osc(M_l)
       <=(64/15)epsilon.                         (3)

Here osc(M_l)<=range(b_l)=1. In particular the selected normalized
contrasts d_l/epsilon are bounded above AND away from zero on B.
The fixed-epsilon kernels and their ordinary physical intervals
never reach proportionality. This does not assert a continuous
unweighted fibre potential at epsilon=0.

## 3. The omitted coordinate is an exact contracting graph of produced rows

Only the exceptional rank-three case of(1) needs this section.
For any produced a=r/(Kz), positivity and the null equation give

    sum_i v_i r_i/a_i=v^T Kz=0.                  (4)

Write d_i=v_i r_i/astar_i. A common positive scale in a cancels
from(4), so every produced y satisfies

    C(y)=sum_i d_i exp(-(Hy)_i)=0.               (5)

The d_i have the sign of H_m. Fix the other two coordinates y_J.
Separating the positive and negative groups rewrites(5) as

    exp(-y_m/2) P(y_J)=exp(y_m/2) N(y_J),
    y_m=g(y_J):=log P(y_J)-log N(y_J).           (6)

P,N are sums of TWO strictly positive fixed-coefficient exponential
terms. This is one smooth global graph on R^2. It contains every
actual produced row; it is not asserted that every graph point
comes from a positive bare input. Since astar is produced at the
balancing column, g(0)=0.

At a graph point set t_i=d_i exp(-(Hy)_i). For m=1, without loss
of generality, t=(p0,p1,-n2,-n3), where all four entries named
positively are strictly positive and

    p0+p1=n2+n3=M>0.

Implicit differentiation of(5) gives

    partial_j g=-(H_j^T t)/(H_m^T t), j in J.

Now H_m^T t=M and the two other numerators are
[(p0-p1)-(n2-n3)]/2 and [(p0-p1)+(n2-n3)]/2.
Thus the EXACT row-sum bound is

    sum_(j in J)|partial_j g|
       =max(|p0-p1|,|n2-n3|)/M<1.               (7)

Other omitted axes follow by row/coordinate permutations and signs.
On a compact rectangle containing the projections of the honest
row box and the origin, the graph is compact and the strict slack
in(7) has a positive minimum. Hence one kappa<1 satisfies(7)
uniformly there. Integrating the smooth graph along a straight
segment in that rectangle, for ANY two produced rows in the box,
proves

    |y'_m-y_m|<=kappa ||y'_J-y_J||_infinity.     (8)

Intermediate graph points need not be produced; only their explicit
positive exponential formula is used in this geometric integration.
For a nonzero actual NEW increment h=y_(n+1)-y_n, (8) implies

    ||h||_infinity=max_(j in J)|h_j|,
    |h_m|<||h||_infinity.                        (9)

Thus a dominant NEW axis is ALWAYS retained. Ties among retained
axes are allowed. The same argument with y'=0 also applies to
dominant current positions. No original step has been projected
or replaced by motion of the auxiliary graph map.

## 4. Retained current forces and true OLD moments observe the full pair

Let a,aold be ANY two produced original row factors in the box;
define R=aold/a and Z=E_r(1/R). Let

    f=A c-r, zeta_i=r_i/R_i-r_i Z.

In the exceptional omitted case define u_i=v_i/a_i. The actual
linear constraints are

    u^T A=0, u^T r=0, u^T f=0,
    sum_i zeta_i=0,
    u^T zeta=v^T(r/aold)-Z v^T(r/a)=0.           (10)

These follow respectively from K^T v=0 and the TWO genuine
produced equations(4), at a and aold. Since u has the sign pattern
of H_m,

    u^T H_m=(1/2)sum_i |u_i|>0.                 (11)

If H_j^T f=0 for both retained j, then sum f=0 makes f a multiple
of H_m. Equations(10),(11) force that multiple to be zero. If

    E_r(b_j/R)=H_j^T zeta=0 for every j in J,

the identical argument forces zeta=0. With all three cuts retained,
both conclusions follow directly from the Hadamard isometry. Thus
in EVERY selection case

    retained forces zero => f=0,
    retained harmonic moments zero => R is common. (12)

Strict convexity of the original positive row-log potential U on
the mean-zero plane gives f=0 iff a is proportional to astar.
Common R then gives the same conclusion for aold.

## 5. Common zeros and bounded storage without proportional extensions

For each retained cut use its SAME current model L_j(a), coherent
current factor alpha, and factor at the TRUE OLD input

    beta_old,g=alpha_g/B_g, B_g=E_(rtilde|cut g)(1/R).

The true old-current ratio difference is zero iff B_plus=B_minus,
and their difference is EXACTLY4epsilon E_r(b_j/R).
The current binary ordinary force is epsilon H_j^T f.

Two previously proved nonnegative binary storages therefore have
the required zero property on every retained model:

    H_j=V_chord_j(xi_current)
          +(1/2)Var_c(log D(xi_current)-log D(xi_old)),
    Efibre_j=Pi_j(xi_current)+J_half(xi_old-xi_current).

Each vanishes exactly when its current ordinary force is zero
and its true old ratio equals its current ratio. For H this uses
the injective nonproportional physical chord; for Efibre it uses
strict scalar Pi convexity and J_half>=0 with its unique zero.
No inverse or zero-ratio assertion is made at a proportional model,
because no retained model is proportional.

By(12), with an average over the FIXED set J,

    average_J H_j=0 iff (x,xold)=(0,0),
    average_J Efibre_j=0 iff (x,xold)=(0,0).       (13)

For each fixed positive epsilon these storages are continuous and
bounded on the honest compact produced row-pair domain. Indeed
the selected contrast has a positive lower bound by(3), all model
entries and true old/current factors lie in positive compact boxes,
and actual scalar inputs and balanced references stay away from
physical image endpoints. The scalar target projection uses its
strict positive-support implicit equation; Pi is the integral of
s*mu from its OWN balanced reference. This gives continuity without
any model inverse or value extension through proportionality.

The same statements hold for the existing strict unforced H-loss
from411: its zero pair is the balanced binary pair, so its selected
average is continuous and has the unique original zero(0,0).
The usual original compact-tail/local-basin argument then gives a
uniform positive selected H-loss on any remaining nonconvergent
history. Its exact selected Port+wholeReset ledger has the same
bounded-endpoint failure criterion, averaged by1/|J| rather than1/3.
This does NOT provide the missing nonpositive mean work estimate.

No unforced contraction of Efibre is asserted here. If that separate
fixed-model result is proved, it may be applied to these selected
nonproportional models without a proportional-extension premise.
Its own literal Port/reset would have to be defined and paid; the
existing H or387 epsilon-squared prices cannot be substituted.

## 6. Scope and the remaining full convergence obligation

This supplies a nondegenerate comparison subsystem for BOTH unresolved
four-row ranks: retain all three cuts at rank four; at rank three
omit at most the single full-support2+2 null-sign cut. In the latter
case the exact physical null graph retains every dominant actual
NEW axis, and the produced constraints recover the omitted force
and old harmonic moment. This is an actual row-image statement,
not an alternative algorithm or merely a static cut-count argument.

The exact positive shared-copy representation of a genuine rank-three
three-row problem has a left null vector with zeros, so all three
Hadamard cuts are retained and nonproportional there. The representation
preserves its original initialization and targets as already proved
in311. Ordinary rank at most two is covered by the separate complete
analytic+Lean convergence theorem and is not reproved here.

Nothing above proves unconditional convergence, necessity of five
directions, a signed mean Port/reset estimate, or an unforced fibre
contraction. It changes no original K,target,start,auxiliary,period
or aperiodic history. No native mathematical/numerical/CAS/solver/
compiler execution, specialized Lean, publication, commit/push or
README edit is claimed. Full independent mathematical/history/domain
reviews are required BEFORE use. The complete at-most-four-direction
objective remains ACTIVE and OPEN.
