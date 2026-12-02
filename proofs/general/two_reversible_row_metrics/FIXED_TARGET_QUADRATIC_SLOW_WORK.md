# Actual fixed-target quadratic work is paid at every slow outgoing step

Agent4, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
The standing physical model is the positive full-column-rank m-by-3
kernel and normalized targets of ENTROPIC_COLUMN_WORK. The estimates
below in fact do not depend on the number of columns. They prove an
actual one-step work inequality, with a conditional whole-history
slow-tail consequence. They do not prove eventual slow entry, general
convergence, or a new pointwise energy sign at large velocities. No
implementation, numerical energy evaluation or solver is used.

## 1. The SAME old dual target potential and a fixed target kinetic

Use the fixed Euclidean mean-zero column plane E. Let

    u_n=gradPsi(p_n), v_n=u_n-u_(n-1),
    H(p)=KL(p||c), g_(n+1)=gradH(p_(n+1)).

The actual entropy mirror recurrence gives exactly

    v_(n+1)=v_n-g_(n+1).                                (1)

All p_n are the literal intermediate marginals of the SAME positive
kernel and the actual extrapolated inputs; they are not freely
chosen current reference probabilities. Define

    P_n=D_Psi(c,p_n),
    C_c=diag(c)-c*c^T, cmin=min_j c_j>0,
    Q_n=P_n+(1/2)*v_n^T*C_c*v_n.                        (2)

The potential is the old convex-dual target potential. In output
coordinates u=gradPsi(p), Fenchel equality identifies it exactly as

    P(u)=Psi(c)+Psi^*(u)-c dot u.

This is not H(p)+D_Psi(previous,p), the old row Jensen energy, or
the inverse-barrier arithmetic energy. No new global descent is
asserted by defining (2). The scalar target covariance C_c is FIXED
by the ORIGINAL normalized column marginal, not by a moving p.

For every h in E the finite weighted variance identity gives

    h^T*C_c*h=min_t sum_j c_j*(h_j-t)^2
                 >=cmin*min_t sum_j(h_j-t)^2
                  =cmin*||h||^2.                       (3)

The final equality uses sum h=0. Thus the kinetic and P_n are
nonnegative. Both P_n and this quadratic kinetic are invariant under
constant shifts of raw log representatives; their norm conditions
below always use the fixed mean-zero representative.

## 2. A global softmax remainder with an elementary dimension-free bound

For ANY real vector g put

    s_c(g)_j=c_j*exp(g_j)/(sum_k c_k*exp(g_k)).

This is a positive probability vector. Its derivative at zero is
C_c. We prove, for every g without a smallness assumption,

    ||s_c(g)-c-C_c*g|| <=(1/2)*||g||^2.                 (4)

Here is a full finite derivation. For any positive probability p and
any vector h, write mu=sum p_j*h_j and sigma^2=sum p_j*(h_j-mu)^2.
The elementary pair variance identity and (h_j-h_k)^2<=2h_j^2+2h_k^2
give

    sigma^2=sum_(j<k) p_j*p_k*(h_j-h_k)^2
       <=2*sum_j p_j*(1-p_j)*h_j^2
       <=(1/2)*sum_j h_j^2.                            (5)

The last step uses p_j*(1-p_j)<=1/4. Along the smooth path
q(t)=s_c(t*g), direct differentiation yields

    q_j'(t)=q_j(t)*(g_j-mu(t)),
    mu'(t)=sigma(t)^2,
    q_j''(t)=q_j(t)*[(g_j-mu(t))^2-sigma(t)^2].

Consequently, using the vector L2 norm bounded by its L1 norm,

    ||q''(t)||<=sum_j q_j*abs((g_j-mu)^2-sigma^2)
                 <=2sigma^2<=||g||^2.

Integrate the ordinary Taylor remainder on 0<=t<=1:

    q(1)-q(0)-q'(0)=integral_0^1 (1-t)*q''(t) dt.

Its norm is at most ||g||^2/2. Since q(0)=c and q'(0)=C_c*g,
this proves (4). All denominators are positive finite exponential
sums. No local derivative bound or external approximation is used.

## 3. Exact actual step law, including the conditional loss orientation

Put p=p_n, w=p_(n+1), v=v_n, vnext=v_(n+1), g=gradH(w).
Expanding the SAME mirror divergences gives EXACTLY

    P_(n+1)-P_n=(w-c) dot vnext-D_Psi(w,p).              (6)

This is the NEW||OLD orientation of the conditional divergence.
For verification, subtract the definitions of D_Psi(c,w) and
D_Psi(c,p), and use vnext=gradPsi(w)-gradPsi(p). Equivalently
it is the new-point convex support inequality for Psi^*, with its
exact nonnegative support defect retained. It does not require the
output range of gradPsi to be convex.

Equation (1) and symmetry of C_c also give EXACTLY

    (1/2)*vnext^T*C_c*vnext-(1/2)*v^T*C_c*v
          =-vnext^T*C_c*g-(1/2)*g^T*C_c*g.

The actual entropy force is g=P log(w/c), so normalization of
the positive probabilities implies w=s_c(g). With

    R_c(g)=s_c(g)-c-C_c*g,

we have therefore derived the full physical law

    Q_(n+1)-Q_n
      =R_c(g) dot vnext-(1/2)*g^T*C_c*g-D_Psi(w,p).    (7)

Combining (3)--(4) gives the global finite-step bound

    Q_(n+1)-Q_n
       <=-(1/2)*(cmin-||vnext||)*||g||^2-D_Psi(w,p).  (8)

In particular EVERY actual step with

    ||v_(n+1)||<=cmin/2                                (9)

pays the CLOSED loss

    Q_(n+1)-Q_n
       <=-(cmin/4)*||g_(n+1)||^2-D_Psi(p_(n+1),p_n). (10)

This has no near-identity, cross-ratio, small-force, image-depth,
period, or global-curvature premise. For three uniform column
probabilities c_j=1/3, the threshold is1/6 and the force-square
coefficient is1/12 in the true Euclidean norm of E.

Under the standing strict mirror convexity, zero loss in (10)
forces g=0 and w=p. Hence w=p=c and vnext=0; (1) gives v=0,
so the current and previous physical pair is fixed. Thus every
nonfixed transition satisfying (9) has strictly decreasing Q.

## 4. Actual whole-history convergence under an eventually slow tail

Suppose (9) holds for every sufficiently late actual outgoing step.
Starting at that finite index, Q_n>=0 and (10) imply

    sum_n ||g_(n+1)||^2<infinity,
    sum_n D_Psi(p_(n+1),p_n)<infinity.

In particular g_n tends to zero. The exact identity p_n=s_c(g_n)
then gives p_n->c. Smoothness of gradPsi near the interior c yields

    u_n->u_star=gradPsi(c).

This proves convergence of the WHOLE centered column direction,
not just a stationary subsequence. Consecutive extrapolated input
directions have the same positive limit. The literal continuous
original scaling formula, or R1_original, then proves convergence
to positive row/column factors of the SAME original K with BOTH
original prescribed margins at their ORIGINAL equal total.

For canonical original seeds the first physical intermediate in the
paper's indexing is p_2. Thus (7)--(10) apply from n>=3, when all
three marginals in the actual mirror recurrence exist. An eventual
tail may always be increased to that honest prefix. Arbitrary
positive pair starts are handled after the same two-output prefix.

## 5. Remaining large-velocity work and the exact scope

For any nonconvergent actual history in this standing full-rank
positive model, outgoing centered-log column velocities must exceed
cmin/2 arbitrarily late. This is a direct contrapositive of Section4,
not a bound on periods and not an assertion of a divergent orbit.
The main missing task remains to pay large-velocity excursions or
to prove entry into an invariant terminal region.

Neither small P_n alone nor a single small outgoing velocity has
been asserted to make future velocities small. Equation (10) is
pointwise conditional; the whole-history corollary explicitly retains
the eventual-slow premise. No all-step sign at large velocity, new
unrestricted convergence theorem, or independent scaled-projective
contraction assumption is introduced. The kernel may have any
positive contrast and the normalized targets need not be uniform.

All calculations use normalized probabilities; restoring the ORIGINAL
common target total multiplies joint information by that total and
does not change the cumulative-column dynamics or centered velocity.
No numerical energy test, interval claim, compiler, solver, frozen
source mutation or README edit accompanies this proof.
