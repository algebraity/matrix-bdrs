# A larger exact invariant trace barrier for actual PATH endpoint loss

Agent4, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This strengthens the direct trace-sublevel proof e3ab64c6, preserving
its bytes and every prior packet. It uses the SAME actual delayed
trace and entropy loss. It introduces no new energy, experiment,
curvature or future-velocity premise. The support is NONNEGATIVE PATH.

## 1. The same actual trace and the larger threshold

Use K=[[1,1,0],[0,1,1],[0,0,1]], raw uniform targets one, and
the actual positive cumulative recurrence Qplus=S_K(Q^2/Qprev).
At ANY produced current state put

    Q=(X,Y,Z), R=(r,h,k)=Q/Qprev,
    u=Y/X in(0,1), v=(Z/Y)*(1-u) in(0,1/2),
    A=r+h/(1-u)+k/(1-v),
    Gamma=log A-(logr+logh+logk)/3,
    L=log(r+h+k)-(logr+logh+logk)/3<=Gamma.

The previous actual row weights are
w=(1/X,(1-u)/Y,(1-v)/Z); thus A=sum_j1/(Qprev_j*w_j).
At the NEXT actual input z=Q*R this SAME defining expression gives

    Aplus=sum_i(Kz)_i/Q_i=r+h+k+u*h+(Z/Y)*k.

Consequently, with theta=h/k>0, exact subtraction gives

    Aplus-A=-k*[theta*(1-v)*u^2-u*v+v^2]
                                        /[(1-u)*(1-v)].       (1)

No independent channel or predecessor is introduced. These identities
are the complete literal calculation in the earlier trace proof.
The new threshold is

    GammaBar=(1/3)*log(675/16)
            =log3+(1/3)*log(25/16).                (2)

It is strictly larger than the earlier log3+(1/3)log(9/8).

## 2. Every nondecreasing raw-trace step lies ABOVE this barrier

Suppose Aplus>=A. Equation(1) gives

    theta*(1-v)*u^2<=u*v-v^2<=u^2/4.

The second inequality is (v-u/2)^2>=0. Since u>0, put
b=1/(1-v)>1 to obtain 0<theta<=b/4. At this SAME current pair
divide the common raw velocity scale by k, write s=r/k>0 and

    C=theta/(1-u)+b>theta+b.

The trace is exactly A=k*(s+C), so

    exp(3Gamma)=(s+C)^3/(s*theta)
                >=27*C^2/(4*theta)
                >27*(theta+b)^2/(4*theta).         (3)

The minimum in s occurs at s=C/2: the derivative of the logarithm
has sign2s-C. For fixed b>0, (theta+b)^2/theta is decreasing for
0<theta<=b, since its derivative is1-b^2/theta^2. Thus on the
derived interval 0<theta<=b/4,

    (theta+b)^2/theta>=25*b/4>25/4.

Substituting into(3) proves

    Aplus>=A => Gamma>GammaBar.                     (4)

Equivalently, ANY actual produced current pair with Gamma<=GammaBar
has Aplus<A, regardless of its position or h/k. This is a stronger
physical activation argument than imposing h/k>=1/2 in advance.
It is still not a claim that the raw trace decreases for every pair.

## 3. Derived invariant finite entry and true complete endpoints

The SAME actual raw marginal nu at z has total3, positive components,
K=-(sum lognu)/3>=0, and Rplus=R/nu. Therefore the exact product
law and(4) give

    Gamma<=GammaBar => Gamma-Gammaplus>K>=0.        (5)

One finite produced entry Gamma_m<=GammaBar thus derives, by induction,
both its own future invariance and the whole-history payment

    Gamma_M<=Gamma_m-sum_(n=m)^(M-1)K_n, M>m.

Only the CURRENT value is used to derive the NEXT one, so no future
position/velocity guard or hidden entry hypothesis appears in this
invariance calculation. Also Gamma>=L>=log3 at every current state.

Now take an ACTUAL two-sided complete PATH collision with strictly
positive finite incoming and outgoing raw velocity limits, both
separate wall positions Y/X and Z/Y tending to zero at both ends,
and strictly ordered incoming velocities. Assume the sole incoming
kinetic criterion

    L_in<GammaBar.                                  (6)

The exact trace gives A/(r+h+k)->1 at BOTH quiet endpoints. Thus
Gamma_in=L_in and Gamma_out=L_out. Condition(6) supplies an honest
finite early entry Gamma_m<GammaBar; taking earlier such starts and
later endpoints in the finite law, with nonnegative entropy sums,
proves

    L_in-L_out>=sum_(n in Z)K_n>0.                  (7)

Finiteness of the sum follows from the finite endpoint limits. It is
strictly positive because at every finite actual input the first
posterior edge alpha>0 gives nu0<1 and hence strict AM-GM K_n>0.
No bound on the maximum Z/X, duration, contact overlap or impact phase
was used. This pays the SAME normalized SUM-EXP endpoint storage.

## 4. A fixed positive gap gives uniform loss; the missing case remains

If ANY pair of raw velocities has ratio<=1/4 or>=4, the same finite
minimization used in e3ab64c6 gives

    exp(3L)>=27*(1+1/4)^2/(4*(1/4))=675/16.

Thus (6) implies incoming log diameter<log4<2. If that diameter is
at least g>0, take h=min(g/4,1) and H=3. All sufficiently early
finite produced starts have outer diameter<=H and an adjacent
negative incoming log gap at least h. The fully derived actual
first-half-gap information floor therefore supplies

    L_in-L_out>=kappa(h,3)=2delta^2/9>0,
    delta=h*(1-exp(-h/2))*exp(-3-log228)/32.

This bound is uniform over positions, phases, duration and overlap.
It preserves the dependence on the prescribed positive incoming gap.

The earlier direct trace threshold and norm<=1/256 slow-overlap
theorem are contained in (6), and their independent derivations and
source bytes remain valid. Genuinely overlapping collisions at larger
incoming L_in, and their actual positive-cyclic event coverage/transfer,
remain open. The coarse all-amplitude coercive endpoint theorem and
the strict separated-contact theorem are unchanged. This note supplies
no unrestricted positive3x3/3xn/mx3 conclusion, trajectory, computation,
code, solver, formal client, or frozen-source/report/README mutation.
