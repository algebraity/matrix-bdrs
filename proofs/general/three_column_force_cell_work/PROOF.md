# Actual three-column work is paid inside six fixed force cells

Agent3, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
For EVERY positive finite m-by-3 kernel and positive equal-total
targets, this gives six FIXED one-sided velocity quadratics. At each
actual step an energy selected by the NEXT marginal's force signs
pays the FULL Jeffreys/conditional-information loss, with extra
nonnegative damping. The remaining global obligation is an explicit
switching work between these six quadratics, not silently zero.
No computation, kernel splitting, component target, formal code or
frozen-source change is used.

## 1. SAME actual history, exact forces and universal edge bound

Use the probability normalization, mean-zero plane E and actual
rank-free variables of published EXACT_LOGMEAN_WORK.md. For n>=3,

    v_(n+1)=v_n-g_(n+1),
    P(u_(n+1))-P(u_n)=f_(n+1) dot v_(n+1)-DP_n,
    f_n=p_n-c, g_n=Pi log(p_n/c),
    J_n=Jeff(c,p_n), DP_n=D_Psi(p_(n+1),p_n)>=0.       (1)

Here p_n is the ACTUAL intermediate marginal for output Q_n;
P is the SAME finite nonnegative Fenchel potential, even in the
rank-deficient case. No marginal is assigned by a Psi inverse.

At a positive p!=c, the force-sign tree from c4e4e8e7 has a
unique-sign center and at most TWO edges, directed from positive
force vertices a to negative force vertices b. A zero-force leaf
may be placed on either weak-sign side. Its edge has

    F_ab>=0, F_ab<=min(p_a-c_a,c_b-p_b),
    d_ab=log(p_a/c_a)-log(p_b/c_b)>0,
    w_ab=F_ab/d_ab,
    f=sum_edges F_ab*(e_a-e_b),
    J=sum_edges w_ab*d_ab^2.                         (2)

In three labels one side has only one strict vertex, so its edge
flow is exactly the magnitude of the corresponding leaf force.
At a zero leaf set w=0; at p=c all flows and weights are zero.
These are target/marginal mass terms, not physical component kernels.

For completeness the needed bound w_ab<=1/4 follows directly,
without using a matrix norm. Let F=F_ab>0. Since the endpoint force
magnitudes are at least F and c_a+c_b<=1,

    d_ab>=log(1+F/c_a)-log(1-F/c_b)
          >=log[(1-c_b+F)/(1-c_b)]-log[(c_b-F)/c_b]
          =integral_(c_b-F)^(c_b) 1/[t*(1-t)] dt
          >=4F.                                      (3)

All endpoints are interior: F<=c_b-p_b<c_b, and c_a>0.
The second inequality uses c_a<=1-c_b. The integrand bound follows
from t(1-t)<=1/4. Thus every actual edge weight lies in[0,1/4].

## 2. A scalar monotonicity inequality pays each actual edge

Set b=1/4 and k(t)=(b/2)*(max(t,0))^2. For any fixed
0<=w<=b, the piecewise function

    q_w(t)=k(t)-(w/2)*t^2

is nondecreasing on the whole real line. For t<=0 it is
-w*t^2/2; for t>=0 it is (b-w)*t^2/2, and both agree at zero.
Consequently, whenever tplus=t-d with d>=0,

    k(tplus)-k(t)
       <=(w/2)*(tplus^2-t^2)
       =-w*d*tplus-(w/2)*d^2.                       (4)

This includes crossing zero, d=0 and w=0, with no small-velocity
or monotonic-weight assumption.

Choose ANY force-sign pattern sigma admissible for the NEXT p:
one nonempty side is weakly positive and the other weakly negative.
In three labels it is one of the six patterns having one vertex
on one side and two on the other. If p=c any pattern is admissible.
For its directed positive-to-negative edges define the FIXED energy

    K_sigma(v)=(1/8)*sum_(a positive,b negative)
                                      (max(v_a-v_b,0))^2,
    E_sigma(u,v)=P(u)+K_sigma(v).                    (5)

There are six functions (5), independent of the evolving marginal,
kernel coefficients and time. The admissible NEXT pattern determines
which inequality below applies; it is not chosen as an independent
component dynamics or target replacement.

For one actual step put t=v_n,a-v_n,b and
tplus=v_(n+1),a-v_(n+1),b. Equation(1) gives EXACTLY

    tplus=t-d_ab,

because centering cancels in a coordinate difference. Apply(4) with
the SAME next-state w_ab. The force work in(1) is
sum_edges w_ab*d_ab*tplus. Adding the edge kinetic differences
therefore proves, for every admissible NEXT pattern,

    E_sigma(u_(n+1),v_(n+1))-E_sigma(u_n,v_n)
           <=-J_(n+1)/2-DP_n=-L_n.                  (6)

The FULL same L_n is paid. A zero-force leaf has w=0 but its
kinetic in(5) can only decrease, since tplus<=t there. At p=c,
g=f=0, velocities agree and(6) follows from(1) directly.

More precisely the extra nonnegative damping is explicit:

    D_sigma,n=sum_edges[q_(w_ab)(t)-q_(w_ab)(tplus)]>=0,
    E_sigma(next)-E_sigma(current)=-L_n-D_sigma,n.   (7)

Every w in(7) is the NEXT actual edge weight. No derivative of a
moving mass, loss duplication or bound on its time variation was used.

## 3. Exact actual switch work is the only remaining charge

Choose at each n>=3 an admissible sigma_n for p_n, using any fixed
tie rule on zero-force leaves. Put

    Esel_n=P(u_n)+K_(sigma_n)(v_n),
    S_n=K_(sigma_(n+1))(v_n)-K_(sigma_n)(v_n).

The SAME current velocity is used on BOTH sides of S_n. Applying
(7) to the NEXT pattern sigma_(n+1) gives EXACTLY

    Esel_(n+1)-Esel_n=S_n-L_n-D_(sigma_(n+1)),n.     (8)

All finite pattern changes are retained. S_n=0 whenever the selected
pattern is unchanged. At a boundary both patterns can be admissible,
but their velocity quadratics need not coincide. No zero, nonpositive
or summable switch cost is inferred from a target sign crossing.

The actual positive-model output bounds give ||v_n||<=B and
0<=P(u_n)<=Pmax on every honest tail, independent of starting pair.
The two-edge star Laplacian has largest eigenvalue3, so

    0<=K_sigma(v_n)<=3B^2/8,
    0<=Esel_n<=Pmax+3B^2/8.                         (9)

On a block with ONE common admissible pattern sigma for all its
NEXT marginals, (6) consequently yields the genuinely paid budget

    sum_(n=e)^T[L_n+D_sigma,n]
       =E_sigma(u_e,v_e)-E_sigma(u_(T+1),v_(T+1))
       <=Pmax+3B^2/8.                              (10)

No duration factor or future-entry assumption occurs. In particular,
if an actual tail admits one fixed pattern, sum J_n is finite,p_n->c, and u_n=gradPsi(p_n)->gradPsi(c). Rank-free original
completion gives whole SAME-original matrix convergence and BOTH
prescribed margins. Thus a nonconvergent tail cannot eventually
remain in one such force-sign pattern.

## 4. The connection to the actual signed logarithmic-mean transport

Keep the canonical energy E_n=P(u_n)+v_n^T M_n v_n/2 and its
exact E_(n+1)-E_n=T_n-L_n. Let

    R_n=E_n-Esel_n=v_n^T M_n v_n/2-K_(sigma_n)(v_n).

Subtracting(8) gives the exact cumulative decomposition

    sum_(n=e)^T T_n
      =sum_(n=e)^T[S_n-D_(sigma_(n+1)),n]
                                      +R_(T+1)-R_e.       (11)

Since 0<=v_n^T M_n v_n/2<=B^2/4 and(9), R_n lies in
[-3B^2/8,B^2/4]. Hence unconditionally on every honest block,

    sum T_n<=sum S_n+5B^2/8-sum D_(sigma_(n+1)),n.   (12)

This pays ALL within-pattern nonlinear mass transport with a genuine
nonnegative reserve and bounded endpoints. The remaining global
problem is the SIGNED actual switching work S_n between six explicit
fixed quadratics. It has not been paid by(12). Infinitely many
switches or bounded velocities alone do not control its sum.
No scalar independent edge orbit, free component marginal, commuting
matrix inference, general all-start convergence, new formal family,
compiler or mathematical execution is claimed. All future absorption
must retain the actual p_n/u_n/v_n and next-pattern binding in(8).
