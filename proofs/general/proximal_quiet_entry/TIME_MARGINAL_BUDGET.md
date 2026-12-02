# A global time-marginal budget inside the actual three-label work law

Root, 2026-11-17 UTC. Complete exact derivation BEFORE use.
This controls the extra time-marginal divergence left explicit in
Agent3's partition transport note6b81. It uses only the ALREADY
counted losses, with explicit constants and honest time endpoints.
It does not pay the signed kinetic transport or prove convergence.
No parameter, program, solver or numerical value is evaluated.

## 1. A scalar inequality on the full three-label likelihood range

For x,y>0 put

    D(x,y)=x*log(x/y)-x+y,
    J(x)=(x-1)*log x=D(x,1)+D(1,x)>=0.

For EVERY 0<u,v<=3 we claim

    D(v,u)<=4*[J(u)+J(v)].                       (1)

The exact three-point identity is

    D(v,u)=D(v,1)+D(1,u)+(v-1)*(-log u).        (2)

The first two terms in(2) are at most J(v)+J(u). If u,v lie on
the same side of one, the last term is nonpositive and(1) follows.
Equality of either to one is also covered. The remaining cases
are as follows, without a positive lower bound for u or v.

If u<1<v and u<=1/3, then v-1<=2 and 1-u>=2/3, so

    (v-1)*(-log u)<=3*(1-u)*(-log u)=3*J(u).

If 1/3<=u<1<v, put a=v-1>=0,b=1-u>=0. Elementary log bounds give

    -log u<=b/u<=3b,
    J(u)>=b^2, J(v)>=a^2/v>=a^2/3.

Since a^2+3b^2-3ab=(a-3b/2)^2+3b^2/4>=0, the cross term is at
most3ab<=3*[J(u)+J(v)]. This again proves(1).

Finally suppose v<1<u. Put a=u-1>=0,b=1-v>=0. Then

    (v-1)*(-log u)=b*log u<=ab,
    J(u)>=a^2/u>=a^2/3, J(v)>=b^2.

The identity a^2/3+b^2-ab=(a/sqrt3-sqrt3*b/2)^2+b^2/4>=0 gives
cross term<=J(u)+J(v), which is stronger than required. This
exhausts the whole rectangle0<u,v<=3. All inequalities are exact;
there is no compact-subinterval or infinitesimal assumption.

## 2. Consecutive actual marginals cost only fixed-target losses

Let c=(1/3,1/3,1/3), and let p,q be ANY strictly positive
three-label probabilities. Set u_i=p_i/c_i,v_i=q_i/c_i; all are
in(0,3). Summing(1) against c and using sum p=sum q gives

    KL(q||p)<=4*[Jeff(c,p)+Jeff(c,q)],            (3)
    Jeff(c,p)=KL(c||p)+KL(p||c).

Indeed sum_i c_i*D(v_i,u_i)=KL(q||p), since its linear terms
cancel, and sum_i c_i*J(u_i)=Jeff(c,p). Thus(3) has no additional
per-step constant, no unknown ratio-dependent coefficient and no
substitution of q for the fixed target c.

Now use the SAME actual uniform-target three-label model and literal
indices of the logmean law ddfd and partition note6b81. Put

    J_n=Jeff(c,nu_n),
    DP_n=D_Pold(w_n,w_(n+1))=D_Psi(nu_n,nu_(n-1)),
    L_n=J_n/2+DP_n>=0, n>=2.

Let eta_n be the latent component ROW probability at the SAME bare
input that produces nu_n. The exact marginalization bound in6b81 is

    KL(eta_n||eta_(n-1))
           <=DP_n+KL(nu_n||nu_(n-1)).

Apply(3) to these actual marginals, retaining both time slices:

    KL(eta_n||eta_(n-1))<=DP_n+4*(J_n+J_(n-1)). (4)

No component row marginal is reset to a fixed weight. This is an
unconditional finite estimate on the ACTUAL changing component
row probabilities. It does not import a component-generated past
or identify a component entropy with a new target loss.

## 3. A uniform finite-block budget and the precise remaining gap

For EVERY honest finite block2<=e<=T, summing(4) gives

    sum_(n=e)^T KL(eta_n||eta_(n-1))
       <=sum DP_n+8*sum J_n+4*J_(e-1)-4*J_T
       <=16*sum L_n+4*J_(e-1)-4*J_T.           (5)

The second inequality uses16L_n=8J_n+16DP_n and DP_n>=0.
Keeping the final negative endpoint is optional; dropping it leaves
a bound with one honest initial endpoint and no duration multiple.
For each fixed positive physical kernel the already derived
actual marginal compactness bounds that initial endpoint as well.

Thus the changing component-row information is controlled by a
known multiple of the SAME positive terms in the actual energy law,

    E_(n+1)-E_n=T_n-L_n.

The within-column partition variation was already paid directly by
a component of DP_n in6b81. Equation(5) also controls the extra
component-row variation, at the explicit finite-block cost16. These
are allocations inside the old loss, not extra independently counted
reserves. No summability of either side of(5) is inferred without
controlling signed T_n.

For example, an independently proved cumulative domination of T_n
by a coefficient STRICTLY LESS than1/16 times the left side of(5),
plus bounded endpoints, would provide a strict absorption margin.
Such a domination has NOT been established here. No sign, suitable
coefficient or endpoint formula for that missing transport comparison
is supplied by(1)--(5). In particular this paper is not a convergence
theorem with a silently supplied work budget.

The uniform-target N=3 restriction is explicit: the bound u,v<=3
and its constant4 were proved for that dimension. The result concerns
actual finite information accounting only. General positive3x3/3xn/mx3
convergence and the signed kinetic-work problem remain open. No CAS,
interval, solver, trajectory, compiler or frozen-source edit is used.
