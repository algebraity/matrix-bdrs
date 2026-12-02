# Exact cycle response, global curvature and positive-history angular pinning

Agent2, 2026-11-17 UTC. Complete derivation BEFORE use or computation.
The target is the strictly positive circulant K=I+tP+sP^2, where
(Pq)_i=q_(i+1) on three cyclic labels and0<s<=t<=1. The case s=0
below is an INTERMEDIATE boundary calculation, not a substitute
for that target. No convergence claim, code or numerical run is
made by this geometry lemma. All earlier frozen sources are held.

## 1. Literal response and the one-cycle constraint

Use raw uniform targets1, equivalent to both original targets C/3
for arbitrary C>0. For s>=0,t>0 and every positive bare input z,

    m_i=z_i+t*z_(i+1)+s*z_(i+2),
    D_j=1/m_j+t/m_(j-1)+s/m_(j-2),
    S(z)_j=1/D_j.

Every row/column denominator is positive, including s=0. At the
boundary s=0 the response is exactly

    S(z)_j=m_j*m_(j-1)/(m_(j-1)+t*m_j).          (1)

For an arbitrary positive inertial pair Qprevious,Qcurrent put
R_i=Qcurrent_i/Qprevious_i and u_i=t*Qcurrent_(i+1)/Qcurrent_i.
Then product_i u_i=t^3. Since bare z_i=Qcurrent_i*R_i, the next
multiplicative velocity at s=0 is

    Rplus_i=1/[1/(R_i+u_i*R_(i+1))
                    +u_(i-1)/(R_(i-1)+u_(i-1)*R_i)].         (2)

This follows by factoring Qcurrent_i from the two literal column
denominators. It is not a scalar lag map or independently selected
channel. Unlike a forest, all three forward posterior edges may
be active at once. At t=1, product u=1 prevents all three u_i from
being below1. The previously derived forest denominators1-sigma
or1-u cannot therefore be inserted globally without new analysis.

## 2. The entire one-cycle boundary has a strict global curvature gap

On the Euclidean mean-zero plane E let

    V_t,s(x)=sum_i log(1+t*exp(x_(i+1)-x_i)
                              +s*exp(x_(i+2)-x_i)).

As for the same physical general map,
grad V=nu_raw-1 and Hess V=sum_i Cov(pi_i), with actual row
posteriors pi_ij=Kij exp(x_j)/(K exp x)_i. At s=0 every row is
binary on its OWN forward edge of the three-cycle. Thus

    Hess V_t,0<=one-quarter*(L01+L12+L20).

The three-edge Laplacian is3 times the identity on E, because
sum_(i<j)(w_i-w_j)^2=3||w||^2-(sum_i w_i)^2. Hence for EVERY
positive t and EVERY x in E,

    0<Hess V_t,0(x)<=(3/4)I.                     (3)

Strict positivity is pointwise: all three binary weights are
positive, so zero variance forces w_i=w_(i+1) for each edge,
hence w=0 on E. No uniform positive LOWER spectral bound over
the unbounded plane is asserted.

For0<t<=1, V_t,0 is coercive. Along the directed cycle a path
from a minimum coordinate to a maximum has at most two edges;
therefore some forward difference is at least osc(x)/2. Its
term gives V_t,0(x)>=log t+osc(x)/2. The other two log terms
are nonnegative. Cyclic symmetry and the literal balanced row/
column sums give grad V_t,s(0)=0, and strict convexity gives
the unique minimum there, with value3log(1+t+s).

## 3. The same global gap survives fixed t>0 and strictly positive s->0

Fix t>0 and consider ANY sequence s_k->0 and positive inputs,
allowing their ratios to be unbounded. Pass to a subsequence
of the three compact probability rows with limiting posteriors.

If every reverse-s posterior pi_i,i+2 tends to zero, the limit
rows are binary on the three forward edges. Their summed
covariance is bounded by(3/4)I as in Section2.

Otherwise choose a label i with pi_i,k bounded below by c>0,
where j=i+1 and k=i+2. SAME-row probability ratios give

    Qk/Qj>=(t/s)*pi_i,k>=ct/s,
    Qi/Qk=s*pi_i,i/pi_i,k<=s/c.

In row j, the ratios of its diagonal and reverse terms to its
forward tQk term are respectively at most s/(ct^2) and s^2/(ct).
Thus row j tends to the point mass at k. In row k, the two
off/diagonal ratios are at most ts/c and s^2/(ct), so that row
also tends to its point mass at k. Only row i can stay mixed.
Its covariance norm is at most1/2, by the elementary probability
variance bound. This reasoning includes vanishing diagonals.

Consequently every possible limiting covariance sum has norm
at most3/4. Compactness and continuity of that finite sum prove

    limsup_(s->0) sup_x ||Hess V_t,s(x)||<=3/4.    (4)

In particular, for every FIXED t>0 there is s_curv(t)>0 such that
all0<s<s_curv(t) have global0<Hess V_t,s<=7/8. This is NOT a
fixed-pattern I+epsilon*A argument: the forward t coefficients
remain fixed while only the reverse s coefficients vanish.
The assertion is not uniform as t also tends to zero.

Since V_t,s>=V_t,0, coercivity holds uniformly over bounded s.
Subtract the true minimum3log(1+t+s), obtaining nonnegative
Vbar with the SAME derivatives. In the range(4), its conjugate
storage Wbar has Vbar<=Wbar<=8Vbar and the actual outgoing-slow
force-square law from the already proved global-curvature calculus.
This supplies a valid potential primitive but does not assert
that the cycle's actual velocities eventually become slow.

## 4. Exact produced-state cone, including the strictly positive case

For0<t<=1 and0<=s<=t^2/2 define

    A=1-ts>0, b=t-s^2>0, c=t^2-s>0,
    Delta=1+t^3+s^3-3ts>0.

The last sign follows from
Delta=(1+t+s)*[(1-t)^2+(t-s)^2+(s-1)^2]/2;
the triple(1,t,s) cannot be constant in this range. Finite matrix
multiplication proves

    K^-1=(A*I-b*P+c*P^2)/Delta,
    (K^T)^-1=(A*I+c*P-b*P^2)/Delta,
    b^2-Ac=s*Delta.                              (5)

If Q=S_K(z) is ANY produced output, then with positive
w_i=1/(Kz)_i one has K^T*w=D, D_i=1/Q_i. Therefore(5) gives
the NECESSARY strict positive cone inequalities

    A*D_i+c*D_(i+1)-b*D_(i-1)>0 for every i.     (6)

This is a physical output constraint, not a claim that(6) alone
characterizes the full image or that the image is convex.

Take label0 as a possible large component and set
r=Q1/Q0=D0/D1, lambda=Q1/Q2=D2/D1. The i=0 and i=2
inequalities in(6) give

    (b-c*r)/A<lambda<(c+A*r)/b.

Since b=t*A+s*c and c=t*b-s*A, this is exactly

    t-(c/A)*(r-s)<lambda<t+(A/b)*(r-s).           (7)

Both A,b,c are positive. If r<=s, the lower bound is at least
t and the upper at most t, an impossibility. Hence EVERY such
produced state has r>s. Also A>=1/2,b>=3t/4,c<=t^2 imply
max(c/A,A/b)<=2/t, giving the finite pinning inequality

    |Q1/Q2-t|<=(2/t)*(Q1/Q0-s)<=2Q1/(t*Q0).     (8)

The same conclusion holds after any CYCLIC relabeling, with the
orientation of P retained. At s=0, it recovers an angular pinning
constraint even though the output ratios need not be globally
bounded. At s>0 it also contains an actual1/s outer-ratio bound.

## 5. TWO produced states pin the next bare transverse ratio

Let current Q and previous H both be produced outputs of the SAME
K, as guaranteed on actual cumulative tails after the elementary
prefix. Put z_i=Qi^2/Hi and

    rho=max(Q1/Q0,H1/H0), assume rho<=t^2/8.

Equation(8) gives

    Q1/Q2=t*(1+e), H1/H2=t*(1+f),
    |e|,|f|<=delta:=2rho/t^2<=1/4.

Consequently the ACTUAL bare low ratio satisfies

    z1/(t*z2)=(1+e)^2/(1+f),
    (1-delta)^2/(1+delta)<=z1/(t*z2)
                                  <=(1+delta)^2/(1-delta),
    |z1/(t*z2)-1|<=5delta=10rho/t^2.             (9)

For the last bound, the upper excess is
(3delta+delta^2)/(1-delta)<=5delta and the lower deficiency is
(3delta-delta^2)/(1+delta)<=3delta. All denominators are positive.
No condition on z0/z1, incoming velocity or a fictitious literal
periodic scale is imposed. A bad transverse bare force cannot be
chosen independently of BOTH produced profiles in this far cone.

These constraints are intended for the cycle interaction problem.
They do not supply the still-missing corrected cyclic work law,
all-history entry or strictly positive circulant convergence.
The final target remains0<s<=t<=1 with all positive original starts.
No proof for the intermediate nonnegative boundary alone is being
reported as that result. No computation was performed.
