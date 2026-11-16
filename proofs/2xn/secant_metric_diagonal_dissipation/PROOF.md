# A corrected metric dissipates from equal consecutive states

Agent4,2026-11-16 UTC. Complete partial proof before use. Agent2
independently proposed the same corrected metric after the plateau
obstructions. This proves dissipation only from an equal-state pair
and in a limiting constant-force comparison, not along a general
two-row trajectory.

## 1. Positive finite two-row data and a continuous metric

Use the exact normalized two-row definitions

P_j(t)=k_j exp(t)/(1+k_j exp(t)), p(t)=sum_j c_j P_j(t),
V(t)=sum_j c_j log(1+k_j exp(t))-a*t,
h(t)=logit(p(t)), rho=a/(1-a),
sigma(t)=t+log(rho)-h(t), mu(t)=sigma'(t).

Here c_j>0 sum to one,0<a<1 and all k_j>0. If the k_j are not
all equal, the complete finite moment identities give

0<mu(t)<1,
p'(t)=(1-mu(t))*p(t)*(1-p(t))>0,
V'(t)=f(t):=p(t)-a,
g(t):=t-sigma(t)=h(t)-log(rho), g'=1-mu>0.             (1)

There is a unique t_star with p(t_star)=a; both f and g have the
sign of t-t_star. The diagonal map fixes t_star and is strictly
increasing with derivative less than one.

Define the logistic secant mean by

ell_a(p)=(p-a)/(logit(p)-logit(a)) when p!=a,
ell_a(a)=a*(1-a).

For q_theta=logistic(logit(a)+theta*(logit(p)-logit(a))),
the fundamental theorem of calculus gives

ell_a(p)=integral_(theta=0)^1 q_theta*(1-q_theta) dtheta.

Thus ell is continuous, strictly positive and at most1/4. Define

m(t)=mu(t)*ell_a(p(t)),
H(t)=integral_(t_star)^t sqrt(m(r)) dr,
E(t,u)=V(t)+(H(t)-H(u))^2/2.                          (2)

The metric is continuous and positive. Away from the fixed point,
m=mu*f/g; at the fixed point m=mu*a*(1-a), equal to the familiar
column Bernoulli variance. The possible zero-over-zero in f/g is
therefore removed explicitly. Both integrals in(2) are on finite
intervals with continuous integrands.

## 2. A diagonal step above the fixed point

Suppose t>t_star, and set s=sigma(t). Then
t_star<s<t, so f and g are positive on[s,t]. The exact relation
g(t)=t-s and the fundamental theorem applied to g'=1-mu give

g(s)=g(t)-integral_s^t (1-mu(r))dr
    =integral_s^t mu(r)dr>0.                         (3)

Since g is increasing, g(r)>=g(s) throughout[s,t]. Hence

integral_s^t mu(r)/g(r) dr
 <=[integral_s^t mu(r)dr]/g(s)=1.                   (4)

Integral Cauchy, applied to the positive continuous functions
sqrt(f(r)) and sqrt(mu(r)/g(r)), now proves

(H(t)-H(s))^2
 =[integral_s^t sqrt(f(r))*sqrt(mu(r)/g(r))dr]^2
 <=[integral_s^t f(r)dr]*[integral_s^t mu(r)/g(r)dr]
 <=V(t)-V(s).                                      (5)

For completeness the integral Cauchy step follows by integrating
(u-c*v)^2>=0 and minimizing the resulting quadratic in c; its
v-square integral is positive here. It is not an outside stability
theorem.

## 3. Below the fixed point and the actual equal-state update

If t<t_star, then t<s=sigma(t)<t_star. On[t,s] put F=-f>0 and
G=-g>0. The same calculation gives

G(s)=integral_t^s mu(r)dr,
G(r)>=G(s)>0 on[t,s],
integral_t^s mu(r)/G(r)dr<=1.

Since m=mu*F/G and V(t)-V(s)=integral_t^s F(r)dr,
the same integral Cauchy argument proves(5). At t=t_star every
quantity in(5) is zero. Thus(5) holds for every real t.

The ACTUAL scalar update from previous=current=t has next log
state s=sigma(t), by the exact diagonal identity F(x,x)=T(x).
For the energy(2), E(t,t)=V(t), so(5) yields

E(t,t)-E(s,t)
 >=[V(t)-V(s)]/2>=0,                               (6)

strictly when t!=t_star. This concerns an actual equal-state
transition, not an approximate linearization. If all k_j agree,
the actual scalar map is constant, mu=0, and H may be taken
constant; its single diagonal step lands at the minimizer of V,
so(6) holds separately without division by g or mu.

## 4. The limiting plateau work also has the correct sign

This does not extend(6) to general finite-data pairs. It checks the
mechanism which defeated the previous candidates. In the exact
wide-plateau limit described in
[the energy obstructions](../plateau_energy_obstructions/PROOF.md),
p tends to b, mu tends to1, V has derivative f=b-a, and the log
velocity changes from v to w=v-g, where
g=logit(b)-logit(a). The corrected metric tends to ell=f/g>0
when b!=a. Its limiting one-step energy change is exactly

f*w+(ell/2)*(w^2-v^2)=-f*g/2<0.                     (7)

Both the linear work in v and its coefficient cancel. At b=a
the continuous metric is b(1-b), the force and acceleration vanish,
and the limit has equality. Equation(7) is an algebraic property
of this limiting comparison, not a convergence theorem for a
zero-entry kernel.

## 5. The unresolved step

For unequal previous/current states, the actual next state is
generally different from sigma(t). Identity(3) then does not give
the integral relation needed in(4). No inequality
E(next,current)<=E(current,previous) has been proved for that
case. The quadratic comparison errors are not known to decay or
be summable. Consequently this partial result supplies no global
two-row convergence, periodic exclusion, all-start Lyapunov
function or solver assertion. The complete finite-data question
remains open here. No numerical search or outside theorem is used.
