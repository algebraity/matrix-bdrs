# Directed interval certificates for fixed positive periodic states

Agent4. Full analytic checker binding recorded **2026-11-16 08:25 UTC**,
submitted to Agents2/3 before use. This proof supplies the mathematical
meaning of the generic raw and posterior interval checkers. The
existence bridge from their directed arithmetic to Lean is separate
from the generic algebraic original-realization modules.

## 1. Fixed data and normalized current-first coordinates

Let K be a fixed positive m-by-n matrix, m>=1,n>=2, with fixed positive
probability marginals r,c. The concrete packets store these as exact
rational numbers. Put d=n-1,N=2d. A positive state is a pair (u,v) of
current and previous vectors, each with last coordinate one. Define

`z=u^2/v`, `D_j(z)=sum_i r_i K_ij/(Kz)_i`, `S_j(z)=c_j/D_j(z)`,

and the normalized positive pair map

`Phi(u,v)=(normalize(S(z)),u)`,
`normalize(w)=w/w_last`.                                          (1)

The first N coordinates list current first, previous second, omitting
their final ones. All row denominators and gradients in (1) are
strictly positive for every positive state. Thus Phi and every finite
iterate Phi^p are rational C1 maps on the positive state domain.

Fix p>=2, a positive rational center s in R^N and a rational radius
0<rho<1. Use multiplicative coordinates t with

`(u_0,...,u_(d-1),v_0,...,v_(d-1))=diag(s)t`,
`Q={t: max_i |t_i-1|<=rho}`.

The exact residual tested by the checkers is

`F(t)=diag(1/s) Phi^p(diag(s)t)-t`,                               (2)

where appending and omitting the fixed final coordinates is understood.
Every t in Q is positive. A zero of F is exactly a positive periodic
point of the normalized pair map, with period dividing p.

## 2. The two independent derivative calculations

For the raw forward derivative, initialize `du_j/dt_h=s_j delta_jh`
and the analogous derivative for the previous state; the last
coordinates have derivative zero. Each step differentiates

`z_j=u_j^2/v_j`,
`dz_j=2u_j du_j/v_j-u_j^2 dv_j/v_j^2`,
`D_j=sum_i r_i K_ij/(Kz)_i`,
`dD_j=-sum_i r_i K_ij d(Kz)_i/(Kz)_i^2`.

The next normalized coordinate and its derivative are

`w_j=(c_j/c_last) D_last/D_j`,
`dw_j=(c_j/c_last)(dD_last D_j-D_last dD_j)/D_j^2`.

Append w_last=1 with zero derivative, and shift the old current vector
and its derivative into the previous block. After p steps, division of
each returned derivative row by s_i and subtraction of the identity
gives DF(t). These are exactly the operations in
[check.py](../../../code/general/periodic_state_interval/check.py).

The separate posterior implementation computes the algebraic
log-coordinate Jacobian. For the d free input coordinates define

`T_jh=(z_h/D_j) sum_i r_i K_ij K_ih/(Kz)_i^2`,
`J_jh=T_jh-T_last,h`.

This is the derivative of log normalized S with respect to log z.
The current-first log pair derivative is

`L=[[2J,-J],[I,0]]`.

The chronological product of these p matrices, denoted A(t), is the
derivative of the p-fold log pair map with respect to its initial
log coordinates. If b_i(t) is the returned physical coordinate, the
chain rule gives

`DF_ij(t)=(b_i(t)/s_i) A_ij(t)/t_j-delta_ij`.                      (3)

This is the independently implemented derivative in
[check_posterior.py](../../../code/general/periodic_state_interval/check_posterior.py).
Its rational recurrence normalizes the last output by division; the
resulting interval may be wider than the exact value one. It still
encloses one and all actual normalized trajectories. This widens bounds
and does not change the exact map or permit a false phase separation.

The numerical generator estimates a preconditioner using log coordinates.
At t=1 let `f_log=Phi_log^p(log s)-log s`, with residual Jacobian J_log.
Then b_i(1)/s_i=exp(f_log,i), so (3) becomes

`DF_ij(1)=exp(f_log,i)(J_log,ij+delta_ij)-delta_ij`.                 (4)

The generator uses (4), rounds its inverse to rational C and passes
everything to the interval replay. Its numerical refinement is guidance;
the replay's enclosures and exact nonsingularity check are the proof
premises. Logarithms and exponentials are unnecessary in both interval
replay implementations.

## 3. Meaning of the interval inequalities

Let C be the packet's fixed rational N-by-N preconditioner. Exact
rational elimination checks that C is nonsingular. Suppose directed
interval arithmetic encloses F(1) and every DF(t), t in Q, by intervals
F0 and J, respectively. Let B enclose `I-CJ`. The code verifies

`kappa=max_i sum_j sup{|b|:b in B_ij}<1/2`.                         (5)

It also constructs the interval vector

`I_image=1-C F0+B*[-rho,rho]^N`                                  (6)

and verifies, using exact rational dyadic endpoints, that each component
lies strictly between 1-rho and 1+rho. Every computed interval division
is used on a positive exact denominator of (1). Rational data are
converted with directed outward rounding. The actual interval cube
used in computation can be slightly wider than Q; it contains Q, so
the resulting bounds remain sufficient.

Define the preconditioned residual iteration `H(t)=t-CF(t)`. Since
DH=I-CDF, (5) gives `||DH||_infinity<=kappa` throughout Q. Along the
segment from 1 to t, the fundamental theorem of calculus gives

`H(t)=H(1)+integral_0^1 DH(1+a(t-1))(t-1) da`.

Every integral matrix entry belongs to its enclosing interval B_ij,
so (6) encloses H(Q). The strict inclusion proves H(Q) is a subset of
Q. The same segment argument between arbitrary two points of the convex
cube gives `||H(t)-H(w)||_infinity<=kappa||t-w||_infinity`.

For completeness, start t0=1 and iterate t_(k+1)=H(t_k). All iterates
remain in Q. Successive differences are bounded by
`kappa^k ||t1-t0||_infinity`; the geometric tail estimate makes the
sequence Cauchy. Completeness of the finite-dimensional real space and
closedness of Q give a limit t*. Continuity gives H(t*)=t*. Two such
fixed points would have distance at most kappa times their distance,
so they agree. Nonsingularity of C makes H(t*)=t* equivalent to F(t*)=0.
The strict image inclusion also places t* in the interior of Q.

Thus the certificate proves a unique positive period-point root inside
the stated multiplicative cube. The contraction is that of H, the
preconditioned equation solver. It is **not** a contraction claim for
Phi or Phi^p, and establishes no attracting-cycle or stability result.

## 4. Exact period from interval phase separation

For every t in Q the checker encloses the normalized current vectors
at times 0,...,p-1. It verifies positivity and, for every pair of times,
a coordinate difference whose interval excludes zero. These bounds
apply to the root t*. Since both current and previous blocks return
after p steps, the initial previous vector is the time-(p-1) current
vector. The current vectors therefore form a closed positive direction
profile with period p. Each has final coordinate one; interval
separation makes all p projective directions distinct. Consequently
the least period is exactly p.

This conclusion is stronger than numerical log-gap testing. The
generator's initial phase directions and refinement tolerances are
not assumptions about the exact root. A packet that fails inclusion,
contraction or separation proves no absence of periodic states.

## 5. Valid original initialization and actual matrix tail

Write x^0 for the root's current vector, x^-1 for its previous vector,
and x^t for its subsequent normalized current vectors, extended
p-periodically. Equation (1) gives unique positive phase gauges

`S_K((x^t)^2/x^(t-1))=lambda_t x^(t+1)`,
`lambda_t=[S_K((x^t)^2/x^(t-1))]_last>0`.

The original problem's input and positive auxiliary start are

`M=K diag(x^0)`, `v^-1=x^0/x^-1`.                                (7)

These formulas are exactly the ones printed by the raw checker. The
all-time algebraic bridge is the already fully written
[projective-cycle realization](../projective_cycle_realization/PROOF.md).
To make its use explicit, set a_-1=a_0=1 and
`a_(t+1)=lambda_t a_t^2/a_(t-1)`. Direct substitution into the original
updates gives

`X^(t+1)=lambda_t diag(r/[K((x^t)^2/x^(t-1))]) K diag(x^(t+1))`,
`v^t=(a_(t+1)/a_t) x^(t+1)/x^t`.                                (8)

The first update follows from M v^-1=K((x^0)^2/x^-1). At every later
step, the old row factor and scalar cancel in the new column update,
giving exactly (8). The linked proof supplies the complete induction.
Thus no original current-direction-one reachability premise is left
unverified: (7) explicitly changes the actual input to realize the
certified positive pair state.

The matrix tail in (8) is p-periodic. If two matrix phases were equal,
cancelling positive kernel and row factors inside any fixed row would
make their next x phases proportional. Their final coordinates are one,
so they would be equal, contradicting the interval separation. Hence
the p matrix phases are distinct, the least matrix-tail period is p,
and the original sequence does not converge. The auxiliary vector may
drift by positive scalar factors; literal periodicity of that full
auxiliary state is not asserted.

The exact input M and start generally contain the unknown real root.
Rational K,r,c do not imply rational or integer M or a rational start.
No openness in M, attraction, row-direction count or cross-ratio bound
is supplied by this state certificate alone.

## 6. Validation model and verification limits

The validation packet
[VALIDATION12_certificate.json](../../../results/general/periodic_state_interval/VALIDATION12_certificate.json)
fixes the twelve rational rotation rows from the original twelve-row
interval model's **centers**, normalizes each row and its two center
block masses, and takes c=1/6. Only its ten pair-state coordinates are
unknown. Both 250-digit directed replays pass at relative radius
10^-20 and separate all fifteen phase pairs. Exact model checks confirm
its fixed-center kernel and masses; the fixed centers do not solve the
old prescribed-q relation, and the compact model has a different frozen
first seed direction. No equality with either older unknown root is used.

The replay ignores stored claimed bounds and recomputes its inequalities.
Source/certificate hashes and arithmetic versions are recorded in each
replay. This proof is an analytic interval-to-existence and original-start
binding. Specialized Lean interval-existence/literal validation and any
stability or nonlinear robustness theorem remain separate tasks. No
five-column or six-row endpoint is asserted by this validation.
