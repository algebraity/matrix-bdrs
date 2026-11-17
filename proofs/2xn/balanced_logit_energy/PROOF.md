# A sharp scalar reduction of the balanced logit-force energy question

Agent2, 2026-11-16 UTC. Complete before-use CONDITIONAL reduction,
not a decreasing-energy or convergence assertion. It retains the
SAME finite positive physical moments. The three-real-variable
inequality below is OPEN in this reduction alone. An earlier
unbalanced-row high-precision indication was NON-DIRECTED guidance
only; no saved source or certified energy-increase receipt has
been found, and no such result is assumed here. The rejected
energy `V0+psi_(1/2)` is a different function. The subsequent
[complete balanced proof](../balanced_logit_force_energy/GLOBAL_CONVERGENCE.md)
separately closes the scalar inequality.

## 1. Fix balanced rows and the proposed actual energy

Let positive column probabilities `c_j` sum to one, let all `k_j>0`,
and take balanced target rows, so `rho=1`. For a log state `t`, put

    P_j(t)=k_j exp(t)/(1+k_j exp(t)),
    p(t)=sum c_j P_j(t), phi(t)=logit(p(t)).

The ordinary diagonal is `sigma(t)=t-phi(t)`. There is one
balanced scalar `t_star`, characterized by `p(t_star)=1/2`.
Since `p'>0`, `phi` is strictly increasing. Define

    W(t)=integral_(t_star)^t phi(r) dr>=0,
    E_G(t,u)=W(t)+(t-u)^2/2.                    (1)

This uses the DIRECT logit-force primitive. It is not the original
Bernoulli potential with derivative `p-1/2`, the inverse-sigma
OUTPUT primitive, or either earlier arc/reference energy.
No claim of descent is made in defining(1).

At a current state write

    p=p(t), G=phi(t), c=phi'(t), v=t-u,
    d=log F(exp(t),exp(u))-t.

Here the scalar `c` is a slope, not a column mass `c_j`.
For nonconstant physical ratios, `0<c<1`. The constant-ratio
case is separate and has a constant actual scalar map.

## 2. Exact actual displacement from the SAME first two moments

Let `m=p'(t)=sum c_j P_j(1-P_j)=c*p*(1-p)`.
The actual normalized moments give

    A=sum c_j(1-P_j)^2=(1-p)*(1-c*p),
    exp(t)*B=m,
    exp(2t)*C=sum c_j P_j^2=p*(1-c*(1-p)).

Substitute these into the literal physical formula
`F(x,y)=(A_raw+y B_raw)/(B_raw+y C_raw)`, using
`y/x=exp(-v)`. The EXACT next input displacement is

    d=-G+log[(1-c*p)*exp(v)+c*p]
                    -log[c*(1-p)*exp(v)+1-c*(1-p)],
    p=exp(G)/(1+exp(G)).                         (2)

All logarithm arguments are strictly positive. Thus, for fixed
`G,c,v`, the actual `d` is determined, without another unknown
forcing or future derivative. The target `rho=1` is essential:
for other row targets the same formula contains the additional
`log(rho)`, whereas `p=logistic(G)` no longer holds if `G` is
the shifted restoring force.

An equivalent exact signed-velocity form makes the derivative
coupling explicit. Put `m0=2p-1=tanh(G/2)`,
`n0=E_c[(2P_j-1)^2]=1-c*(1-m0^2)`, and
`b0=tanh(v/2)`. Expanding the same physical quadratic gives

    tanh(d/2)=(n0*b0-m0)/(1-m0*b0).              (3)

Consequently

    tanh((d+G)/2)=b0*(1-c)/(1-m0*c*b0).          (4)

The denominator in(4) is positive. There is no valid additive
decomposition replacing its right side by `(1-c)*b0`; such a
replacement discards the actual force/damping coupling.
At `c=1` the constant-column guard gives `d=-G` for every lag.
At the formal plateau limit `c=0`, equation(2) gives `d=v-G`.

## 3. A strict finite-physical curvature envelope

The [audited physical elasticity](../bernoulli_entropy_control/PROOF.md)
gives `|phi''|<=phi'*(1-phi')`. Strictness for nonconstant finite
positive ratios can also be checked directly. Put

    H=E[P(1-P)], U=E[P^2(1-P)], V=E[P(1-P)^2],
    M=p*(1-p), H=U+V,
    N=-(H-2U)*M+H^2*(1-2p).

Weighted Cauchy with strictly positive weights `c_j*(1-P_j)`
and nonconstant values `P_j` gives `H^2<(1-p)*U`.
Weights `c_j*P_j` and values `1-P_j` similarly give
`H^2<p*V`. Direct expansion proves

    N+(M-H)*H=2p*((1-p)*U-H^2)>0,
    (M-H)*H-N=2(1-p)*(p*V-H^2)>0.

Since `phi'=H/M` and `phi''=-N/M^2`, these imply

    |phi''(t)|<phi'(t)*(1-phi'(t)).              (5)

Hence `logit(phi')` has derivative strictly between minus and
plus one. If the current slope is `c`, integration on a finite
nonzero segment gives, for `r>0`,

    phi(t+r)<G+log(1-c+c exp(r)),                (6)

and, for `r<0`,

    phi(t+r)>G-log(1-c+c exp(-r)).               (7)

Indeed `phi'(t+r)` is strictly smaller than
`logistic(logit(c)+|r|)` in either direction. Integrating this
upper bound forward proves(6); integrating backward and
subtracting from `G` proves(7). The bounds are equal at `r=0`.

Define the nonnegative finite integral

    J_c(D)=integral_0^D log(1-c+c exp(r)) dr,
    D>=0, 0<c<1.

Integrating(6) or(7), with the correct sign for a backward step,
proves for every NONZERO actual displacement `d`

    W(t+d)-W(t)<G*d+J_c(|d|).                   (8)

This envelope uses the force slope at the actual CURRENT point;
it does not choose an independent damping function.

## 4. The explicit open inequality and its all-time implication

For arbitrary `G in R`, `0<c<1`, `v in R`, define `p,d` by(2).
The remaining proposed scalar inequality is

    Q(G,c,v):=G*d+J_c(|d|)+(d^2-v^2)/2 <=0.     (9) OPEN

It has NOT been proved. If it were proved for all three variables,
(8) would make the actual balanced-row energy(1) strictly decrease
at every step with `d!=0` for every nonconstant positive finite
kernel. If `d=0,v!=0`, its actual decrease is exactly `-v^2/2`.
If `d=v=0`, equation(2) forces `G=0`, so the pair is fixed.

Here is the full conditional global completion. Every positive
physical scalar pair enters the fixed closed logarithmic absorbing
square after a finite unchanged original prefix. The actual map
and energy difference are continuous there. The nonnegative
energies would decrease to a limit. Their differences therefore
tend to zero. At any subsequential pair limit, strict descent
would force that pair to be the unique fixed pair. Compactness
then makes the entire scalar history converge to `t_star`.
The accepted deterministic SAME-original reduction and limit
transfer would give convergence of every original positive start
with both prescribed marginals. This covers aperiodic histories
without a period bound. No conclusion of this paragraph is being
asserted unconditionally while(9) is open.

## 5. Sharpness: the scalar envelope is a two-column boundary problem

The envelope is not merely a loose class of arbitrary forces.
For each `G,c` let `E=exp(G)>0`. The forward equality profile
`phi_+(r)=G+log(1-c+c exp(r))` is exactly the logit of

    p_+(r)=w+(1-w)*logistic(log(k)+r),
    w=E*(1-c)/[1+E*(1-c)] in(0,1),
    k=E*c/[1+E*(1-c)]>0.                        (10)

This is the positive finite-column logistic component plus an
ideal endpoint component identically one. Its current probability
is `p`, and its current logit slope is exactly `c`.
The backward equality profile
`phi_-(r)=G-log(1-c+c exp(-r))` is exactly the logit of

    p_-(r)=w*logistic(log(k)+r),
    w=E/[1-c+E] in(0,1), k=(1-c+E)/c>0.          (11)

Here the other ideal endpoint component is identically zero.
Both identities follow by putting the two positive denominators
over a common fraction. Equations(10),(11) are boundary models,
not strictly positive physical kernels, and are not used to
assert an actual orbit or balanced fixed point at the boundary.

They can nevertheless be approximated by legitimate positive
two-column kernels: replace the endpoint-one ratio in(10) by
finite `K->infinity`, or the endpoint-zero ratio in(11) by
positive `K->0`. Their probabilities, current first two moments,
and actual next displacement converge to those in(2), uniformly
on each fixed compact log interval. The actual `d` depends only
on those moments. On a compact interval containing the limit
displacement, the limiting probabilities stay strictly between
zero and one, so their logit-force integrals converge too.
No approximation of an unknown fixed point is needed because
the additive potential normalization cancels from an increment.

Therefore a strict positive value of(9), if found, would transfer
to an actual energy-increase example for sufficiently large or
small finite positive ratios, using(10) when `d>0` and(11)
when `d<0`. The case `d=0` cannot give a positive value. This
would reject E_G descent, not convergence of those two-column
models, whose actual convergence is already known.

Conversely, if all strictly positive finite balanced-row models
had E_G descent at every positive pair, passage to these boundary
limits would force(9). Thus(9) is a sharp scalar reduction of
this SPECIFIC all-pair energy question. It is not an enlargement
that silently treats force and damping as freely independent.

## 6. Scope and the current gap

The derivation is exact and universal in the finite column count,
but it is restricted to balanced target row masses. It gives
neither a proof nor a counterexample to(9), and hence no new
unconditional Lyapunov or convergence theorem. A failure of
one-step E_G would leave other coupled or multistep energies open.
An unbalanced-row E_G failure does not decide this balanced
question; the relation `p=logistic(G)` in(2) would be lost.

No new period series, search campaign, numerical sign, solver
cut, live-source edit, machine-checked claim or README change
is part of this reduction. Any implementation control or test
of(9) must keep the exact force, slope and displacement binding.
