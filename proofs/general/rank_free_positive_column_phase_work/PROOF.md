# One actual column above target pays an entire changing-mass phase

Agent3, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
For ANY finite positive kernel and arbitrary positive equal-total
targets, a whole honest block on which ONE actual column marginal
stays at or above its target has a data-only finite KL budget. The
global quadratic work identity then pays ALL Jeffreys/conditional
loss and gives a duration-free upper bound on the SIGNED logmean
transport on that block. Force cells, log-force order and velocities
may change arbitrarily inside it. Changing the tracked column leaves
an exact LINEAR same-velocity switch charge; that sum remains open.
All independent full mathematical/history gates are required before
adoption. No mathematical program, solver, CAS, numerical coefficient,
compiler, new formal family or frozen-source mutation is used.

## 1. SAME actual history and an exact target-centered scalar clock

Let K be strictly positive on finite nonempty row and column sets.
Normalize BOTH original targets by their common total to probabilities
r,c, with N columns. Use ANY positive cumulative seeds and the literal
history

    Q_(n+1)=S_K(Q_n^2/Q_(n-1)), n>=1,
    S_K(z)=c/[K^T(r/(Kz))], R_n=Q_n/Q_(n-1).

Write u_n=Pi log Q_n, where Pi is the FIXED Euclidean mean-zero
projection, and use the actual intermediate column probability

    p_(n+1)=nu(Q_n^2/Q_(n-1)),
    nu_j(z)=z_j*sum_i r_i*Kij/(Kz)_i.

The first actual marginal is p2. The published rank-free exact work
source proves, for n>=3,

    v_n=u_n-u_(n-1), h_(n+1)=log(p_(n+1)/c),
    g_(n+1)=Pi h_(n+1), f_(n+1)=p_(n+1)-c,
    v_(n+1)-v_n=-g_(n+1),
    Delta P=f_(n+1) dot v_(n+1)-DP_n,
    DP_n=D_Psi(p_(n+1),p_n)>=0.                    (1)

P is the SAME finite nonnegative Fenchel potential. These are actual
selected-subgradient identities; neither Psi nor the output is
inverted to assign an independently chosen marginal.

Put E_c a=sum_j c_j*a_j and define

    K_(n+1)=KL(c||p_(n+1))=-E_c h_(n+1)>=0,
    zeta_n,j=log R_n,j-E_c log R_n=v_n,j-E_c v_n.

The literal raw update is R_(n+1)/R_n=c/p_(n+1). Consequently

    zeta_(n+1),j-zeta_n,j=-h_(n+1),j-K_(n+1).      (2)

The weighted centering in zeta is FIXED by the original c. It is
not a changing current-marginal measure. Unlike the raw mean log
velocity, zeta is a bounded projective quantity after produced outputs.

If one label j satisfies p_(n+1),j>=c_j at EVERY n of a finite
honest block e<=n<=T, equation(2) telescopes EXACTLY as

    sum_(n=e)^T [K_(n+1)+h_(n+1),j]
       =zeta_e,j-zeta_(T+1),j.                    (3)

Both terms in the sum are nonnegative. No fixed force pattern,
relative-force order, velocity sign or positive lower force is assumed.

## 2. Derived data-only bounds and the honest two-output prefix

For an ordinary output q=S_K(z), the denominator ratio is a positive
weighted average of K_ik/K_ij. Therefore define the fixed finite bound

    R=max_(j,k) [(c_j/c_k)*max_i(K_ik/K_ij)]>=1.

Every such output has q_j/q_k<=R. Since Q2 is the first produced
output, for ALL n>=2 the vectors u_n lie in a fixed compact set and

    |u_n,j|<=log R, ||u_n||<=sqrt(N)*log R.

Thus for n>=3 set the derived velocity bound

    ||v_n||<=B=2*sqrt(N)*log R,
    -2*log R<=zeta_n,j<=2*log R.                  (4)

The last inequality follows directly from
zeta_n,j=sum_k c_k*log(R_n,j/R_n,k), since Q_n and Q_(n-1)
are BOTH produced at n>=3. Equations(3),(4) prove the actual
duration-free single-column phase allowance

    sum_(n=e)^T K_(n+1)<=4*log R, e>=3.            (5)

No independent renormalization of the recurrence has been performed.

For the loss and work bounds below we need a positive marginal floor.
At n>=3, the next bare input Q_n^2/Q_(n-1) has coordinate spread
at most R^3, again because BOTH profiles were produced. Set

    kmin=min_ij Kij>0, kmax=max_ij Kij,
    epsilon=kmin/[N*kmax*R^3]>0, mu=min_j c_j>0,
    U=1/mu>=1.

Normalize that bare input's minimum to1 ONLY to estimate its homogeneous
row-projection marginal. Its coordinates then lie in[1,R^3], so

    epsilon<=p_(n+1),j<=1, n>=3.

For the SAME ratio rho_j=p_(n+1),j/c_j one has

    epsilon<=rho_j<=U, E_c rho=1.

For t in[epsilon,U], finite Taylor integration and the logarithmic
mean-value bound give

    t-1-log t>=(t-1)^2/(2U^2),
    |log t|<=|t-1|/epsilon.

Since E_c(rho-1)=0, these imply the explicit fixed-data comparisons

    ||g_(n+1)||^2<=C_g*K_(n+1),
    J_(n+1):=Jeff(c,p_(n+1))<=C_J*K_(n+1),
    C_g=2U^2/(mu*epsilon^2), C_J=2U^2/epsilon.     (6)

For the first use ||Pi h||<=||h|| and c_j>=mu. For the second use
J=E_c[(rho-1)*log rho]<=E_c[(rho-1)^2]/epsilon.
The floor applies to the NEXT p at n>=3, namely p4 onward. It is
not falsely assigned to an arbitrary starting marginal p2 or p3.

## 3. The same quadratic work pays all conditional loss on the phase

Let C_c=diag(c)-c*c^T and define the actual fixed-target quadratic
energy and exact softmax error

    Qenergy_n=P(u_n)+(1/2)*v_n^T C_c v_n>=0,
    e_(n+1)=p_(n+1)-c-C_c*g_(n+1).

The published rank-free quadratic work calculation proves globally

    ||e_(n+1)||<=(1/2)*||g_(n+1)||^2,
    Delta Qenergy=e_(n+1) dot v_(n+1)
                  -(1/2)*g_(n+1)^T C_c*g_(n+1)-DP_n.  (7)

For completeness, p=softmax_c(g). Along t->softmax_c(tg), the second
coordinate derivative is q_j*[(g_j-E_q g)^2-Var_q(g)]. Its L1 norm
is at most2Var_q(g)<=||g||^2. Integrating the Taylor remainder with
weight1-t gives the error bound in(7). Equation(7) itself follows
by polarizing vplus=v-g in (1). It is an EXACT work law, not a claim
that this quadratic energy decreases at every unrestricted step.

The potential P is finite convex on the whole mean-zero space, hence
continuous and bounded on the fixed compact ordinary-output set.
Let its derived upper bound be Pmax. Since 0<=C_c<=Id/2,

    0<=Qenergy_n<=Qmax=Pmax+B^2/4, n>=3.

Put the fixed positive coefficient

    Lambda=(C_J+B*C_g)/2.

At each honest step define THREE nonnegative actual slacks

    A_n=(C_J*K_(n+1)-J_(n+1))/2>=0,
    B_n=(B*C_g/2)*K_(n+1)-e_(n+1) dot v_(n+1)>=0,
    C_n=(1/2)*g_(n+1)^T C_c*g_(n+1)>=0,
    D_n=A_n+B_n+C_n>=0.

Their nonnegativity follows from(4),(6),(7); it is not a supplied
work budget. With L_n=J_(n+1)/2+DP_n the exact identity is

    L_n=-Delta Qenergy_n+Lambda*K_(n+1)-D_n.        (8)

Thus every finite one-super-target-column phase from(3) satisfies

    sum_(n=e)^T L_n
       <=Qenergy_e+Lambda*sum_(n=e)^T K_(n+1)
       <=Qmax+4*Lambda*log R.                    (9)

This pays ALL the same physical Jeff/2 and NEXT-weighted conditional
DP, even if other force signs and raw-force orders change infinitely
often inside a long block. No component target or predecessor is used.
The original DP is counted once in(7),(8), not added as a new reserve.

## 4. A bounded correction reduces transport to a LINEAR label charge

Keep the published actual logmean mass M_n and energy

    E_n=P(u_n)+(1/2)*v_n^T M_n v_n,
    T_n=(1/2)*v_n^T(M_(n+1)-M_n)*v_n,
    Delta E_n=T_n-L_n.

At every n choose ANY label j_n with p_n,j_n>=c_(j_n). Such a label
exists because both probabilities total one. At the initial endpoint
of a finite block j_e may instead be arbitrary: only NEXT-label
positivity is used on its steps. This is ONLY a choice
of scalar bookkeeping function, not a change to the physical dynamics.
Set

    Z_n=zeta_n,j_n,
    W_n=zeta_n,j_(n+1)-zeta_n,j_n
       =v_n,j_(n+1)-v_n,j_n,
    b_n=h_(n+1),j_(n+1)>=0.

Both terms in W use the SAME current velocity. Equation(2) gives

    Delta Z_n=W_n-K_(n+1)-b_n.                    (10)

Combining(8),(10) with the SAME canonical transport identity yields
the exact corrected law

    F_n=E_n-Qenergy_n-Lambda*Z_n,
    T_n=Lambda*W_n+Delta F_n-Lambda*b_n-D_n.       (11)

Every reserve on the right is nonnegative and allocated once.
The position potentials cancel from E-Qenergy, so

    F_n=(1/2)*v_n^T(M_n-C_c)*v_n-Lambda*Z_n.

Both M_n and C_c lie between0 and Id/2. By(4), F_n therefore lies
in the fixed data interval

    [-B^2/4-2Lambda*log R, B^2/4+2Lambda*log R].

Consequently every honest finite block has the duration-free bound

    sum T_n<=Lambda*sum W_n+B^2/2+4Lambda*log R
                                 -Lambda*sum b_n-sum D_n. (12)

This is an actual bounded correction from changing-mass transport to
a LINEAR positive-column label-switch work. It does not give that
work a sign. Choosing one tracked label j throughout a phase makes
all W_n zero there, proving a full signed-T upper allowance independent
of duration or internal force-cell switches. For this finite phase,
choose the starting bookkeeping label j_e=j as well; it need not be
positive at p_e, since only the NEXT positivity was used in(3),(10).

If labels change, each W_n remains real work. Neither finitely many
available labels nor bounded individual velocities bounds its signed
sum. Equation(12) does not infer a general switch-payment theorem.

## 5. Eventual-column consequence and the precise remaining task

If one fixed label j has p_n,j>=c_j eventually, (5) on increasing
finite intervals proves sum KL(c||p_n)<infinity on that tail.
The remaining finitely many terms are finite for the given positive
initial pair. In particular p_n->c, by the actual positive compact
tail and the unique zero of KL(c||p).

The existing rank-free source gives u_n=gradPsi(p_n) and smoothness
of Psi on the interior simplex. Hence u_n->u_star=gradPsi(c), and
v_n->0. Equivalently the actual bare log directions tend to
bareLog(c)=grad Fstar(c). Since log(c/c)=0, these two fixed directions
coincide. With q_star=exp(u_star)>0, the SAME original matrices tend to

    Mstar_ij=C*r_i*Kij*q_star,j/(K*q_star)_i,

where C is their ORIGINAL common target total. Its positive factors
are C*r_i/(K*q_star)_i and q_star,j. Row sums are C*r; the defining
actual marginal nu(q_star)=c gives column sums C*c. Thus both original
margins, the SAME K and every original auxiliary covered by its actual
cumulative seeds are retained. No fixed point or entry is supplied.

For one column all centered velocities, KL, Jeff and conditional work
are zero, and these conclusions are immediate.

For arbitrary positive m-by-3, a nonconvergent history must therefore
have p_n,j<c_j arbitrarily late for EVERY column j. This is stronger
than merely requiring infinitely many changes between force cells:
arbitrary internal changes while one column remains super-target are
already paid by(9),(12). It does NOT show that such a column persists
in every history. When the positive-column label itself must change,
the actual LINEAR sum W in(10)--(12) remains the global obligation.
It has not been bounded by the losses or declared nonpositive.

No unrestricted all-start convergence, eventual sign condition for
every orbit, uniform initial-time allowance, free component process,
future work hypothesis, specialized Lean, solver verdict or numerical
certificate is claimed. All previous frozen packets remain unchanged.
