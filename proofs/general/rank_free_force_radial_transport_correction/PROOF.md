# An actual bounded correction removes force-orthogonal mass transport

Agent3, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This uses the SAME actual rank-free recurrence and potential in
`proofs/general/proximal_quiet_entry/EXACT_LOGMEAN_WORK.md`. It proves
a duration-independent signed bound for a specific part of the actual
transport. It does not prove a sign for the remaining rank-one work,
summability, entry or general convergence. No code, computation,
new family, component target or frozen-source change is introduced.

## 1. SAME physical quantities and a minimal force mass

Fix any finite strictly positive kernel and positive equal-total
original targets. Normalize both targets by their common total,
calling the resulting probabilities r,c. This leaves the actual
ordinary response unchanged. Let E be the Euclidean mean-zero
column space and Pi its orthogonal projection. Retain exactly

    u_n=Pi log Q_n=grad Psi(p_n), n>=2,
    v_n=u_n-u_(n-1), n>=3,
    g_n=Pi log(p_n/c), f_n=p_n-c,
    J_n=f_n dot g_n=Jeff(c,p_n)>=0.

Here p_n is the literal intermediate column marginal at the bare
input for Q_n. It is not the already column-normalized matrix's
column marginal c, nor chosen by inverting gradPsi. The published
rank-free proof supplies the finite nonnegative convex potential P
and the actual identities, for n>=3,

    v_(n+1)=v_n-g_(n+1),
    P(u_(n+1))-P(u_n)
       =f_(n+1) dot v_(n+1)-DP_n,
    DP_n=D_Psi(p_(n+1),p_n)>=0.                  (1)

In particular DP_n has the SAME next-column-weighted physical
conditional-KL meaning as in the published source.

Let M_n be its canonical logarithmic-mean mass. The already proved
facts are

    M_n=M_n^T>=0, M_n*ones=0, M_n<=Id/2,
    M_n*g_n=f_n, g_n^T*M_n*g_n=J_n.             (2)

For any positive probability p define instead the FORCE-RADIAL mass

    A(p)=f*f^T/J, if p!=c,
    A(c)=0,
    f=p-c, g=Pi log(p/c), J=f dot g.             (3)

Jeffreys strictness makes J>0 exactly when p!=c. Thus (3) is
well defined, symmetric, nonnegative, kills constants, and obeys

    A(p)*g=f, g^T*A(p)*g=J.                     (4)

At p=c, every vector in (4) is zero. We do not assign a nonzero
force direction at that point or assume continuity of A there.

The following minimality is a finite algebraic fact. If B is ANY
symmetric nonnegative mass with B*g=f, then Cauchy--Schwarz for
the semidefinite B quadratic form gives, for every real test h,

    (h dot f)^2=(h^T B g)^2
                 <=(h^T B h)*(g^T B g)=J*h^T B h.

For J>0 this proves A(p)<=B in Loewner order. At p=c the same
claim follows from A=0. Applying it to (2) yields

    0<=A(p_n)<=M_n<=Id/2.                       (5)

This mass is derived from the actual force and entropy. It is not
a freely supplied matrix, a PSD inference about the original K,
or an independent metric at a comparison point.

## 2. The exact work law survives the mass replacement

Write A_n=A(p_n). Use (1),(4) and ordinary symmetric polarization:

    f_(n+1) dot v_(n+1)
      =-v_(n+1)^T A_(n+1)*(v_(n+1)-v_n)
      =-(1/2)[v_(n+1)^T A_(n+1) v_(n+1)
                 -v_n^T A_(n+1) v_n+J_(n+1)].

No inverse, derivative, continuity or strict definiteness of A is
used. Consequently the actual NONNEGATIVE corrected energy

    E^rad_n=P(u_n)+(1/2)v_n^T A_n v_n

has the exact SAME positive losses as the canonical energy:

    E^rad_(n+1)-E^rad_n=T^rad_n-L_n,
    L_n=J_(n+1)/2+DP_n,
    T^rad_n=(1/2)v_n^T[A_(n+1)-A_n]v_n.          (6)

Thus the entropy has not been counted twice, and replacing the
mass has not changed the conditional-KL orientation or time index.
All equal-force cases p_n=c or p_(n+1)=c are included algebraically.
The energy need not detect a nonzero velocity when the current
force is zero. It is not claimed to be an invariant terminal.

## 3. A genuinely bounded signed transport component

Put N_n=M_n-A_n. Equations (2),(4),(5) give

    0<=N_n<=Id/2, N_n*g_n=0.

Define the actual nonnegative correction

    C_n=(1/2)v_n^T N_n v_n=E_n-E^rad_n.

The force annihilation and v_(n+1)=v_n-g_(n+1) imply EXACTLY

    v_(n+1)^T N_(n+1) v_(n+1)=v_n^T N_(n+1) v_n.

Subtracting the old kinetic square therefore proves, without a
transport inequality or a component-history replacement,

    C_(n+1)-C_n
      =(1/2)v_n^T[N_(n+1)-N_n]v_n
      =T_n-T^rad_n.                             (7)

For the fixed physical model the published ordinary-output ratio
bounds give a finite B with ||v_n||<=B for EVERY n>=3 and EVERY
positive starting pair. Equation (5) gives 0<=C_n<=B^2/4.
Thus on EVERY honest finite actual block 3<=e<=T,

    sum_(n=e)^T[T_n-T^rad_n]=C_(T+1)-C_e,
    abs(sum [T_n-T^rad_n])<=B^2/4.              (8)

This is an unconditional duration-independent SIGNED bound for
the force-orthogonal mass transport. It does not assert that its
absolute termwise sum is finite. The bound spends none of L_n.
It applies also to the positive commuting partition mixture with
zero Euclidean commutator: the moving mass is not set to constant,
and only the explicitly displayed part has been telescoped.

For exactly THREE columns, E has dimension two. At p!=c, N has
rank one on E and annihilates g. Indeed factor M by its positive
square root on E; subtracting A removes the orthogonal projection
onto M^(1/2)g, leaving its one-dimensional orthogonal complement.
At p=c, N=M may have rank two; (7),(8) still hold. The rank-one
statement is about this derived mass difference, not about K.

## 4. The remaining actual scalar work, and no free-scalar inference

With the convention that a zero-force quotient is zero, (3) gives
the explicit remaining work

    T^rad_n=(1/2)[(v_n dot f_(n+1))^2/J_(n+1)
                               -(v_n dot f_n)^2/J_n].     (9)

Every quantity is fixed by the SAME physical recurrence. In
particular, putting a_n=v_n dot f_n, equation (1) also gives

    a_n=P(u_n)-P(u_(n-1))+D_Psi(p_n,p_(n-1)),
    v_n dot f_(n+1)=a_(n+1)+J_(n+1).             (10)

These are bindings, not additional inequalities. Substituting
(10) into (9) only recovers (6); it does not create a scalar
Lyapunov theorem for arbitrary bounded sequences of a_n,J_n.
No such independent sequence or invented marginal is substituted.

Equation (8) means that a strict cumulative absorption bound for
T_n is equivalent, up to a bounded endpoint constant, to the SAME
bound for the rank-one expression (9). What remains to be paid is
its genuinely actual radial power/entropy variation. Neither PSD
mass minimality, the one-dimensional displayed quotient, fixed
linear commutation, bounded velocities nor the conditional-information
budget proves that remaining bound. No global convergence, new
restricted family, compiler or mathematical execution is claimed.
