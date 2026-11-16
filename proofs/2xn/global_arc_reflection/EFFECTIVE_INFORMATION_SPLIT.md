# The actual column KL loss splits at the effective reflected input

Agent2, 2026-11-16 UTC. Complete same-kernel information companion
to the [global arc reflection](PROOF.md) and the
[binary all-time balance](../binary_velocity_information/PROOF.md).
It proves an exact positive decomposition, not a cumulative work
inequality or a new decreasing energy. No computation or query is
asserted by this proof.

## 1. The actual row projection and its column marginal

Use the original positive two-row kernel with columns `(k_j,1)`,
positive column probabilities `c_j`, and target rows
`(a,1-a)`, `a=rho/(1+rho)`. The normalized extended chart is

    k_j=l+Delta*beta_j, L_j(t)=1+beta_j*t,
    -1<t<infinity, beta_j in[0,1].

Both extreme classes have positive total mass. Given current chart
`x` and lag chart `y`, the positive extrapolated column factors are

    alpha_j=c_j*L_j(y)/L_j(x)^2.

For every chart parameter `t` define

    D_t=sum_j alpha_j*L_j(t)>0.

Let `z=Ftilde(x,y)` be the actual next positive row chart. Its row
projection before the ordinary column normalization has entries

    H_0j=h_0*k_j*alpha_j,
    H_1j=h_1*alpha_j,
    h_0=a/sum_j(k_j*alpha_j), h_1=(1-a)/sum_j alpha_j.

Its row masses are exactly `(a,1-a)`. By definition of the chart,
`z=Delta*h_0/(h_1+l*h_0)`, so

    h_0*k_j+h_1=(h_1+l*h_0)*L_j(z).

The total mass of `H` is one, hence `(h_1+l*h_0)*D_z=1`.
Its actual column marginal is consequently exactly

    m_z(j)=alpha_j*L_j(z)/D_z.                    (1)

Column normalization of this SAME positive `H` yields the actual
next matrix. Thus `KL(c||m_z)` is the actual column-projection
loss in the accepted information balance. No independent measure
is substituted for that marginal.

## 2. The effective input is a positive information projection

Let `R=R_x(y)` be the unique effective reflected input from the
global theorem. Put

    A=sum alpha_j, B=sum beta_j*alpha_j,
    Q_R=sum c_j*beta_j/L_j(R),
    pi_R(j)=alpha_j*L_j(R)/D_R.

The moment match gives `B/D_R=Q_R`. This is the same equality
proved there as `E_(pi_R)u_R=E_c u_R`. For ANY other chart point
`t` it follows that

    D_t/D_R=1+(t-R)*B/D_R
           =1+(t-R)*Q_R=sum_j c_j*L_j(t)/L_j(R). (2)

All quantities are positive. Define the nonnegative projective
Jensen gap

    J(R,t)=log(sum_j c_j*L_j(t)/L_j(R))
                           -sum_j c_j log(L_j(t)/L_j(R))>=0.

Subtracting the two normalized column KL expressions and using(2)
proves the exact identity

    KL(c || alpha*L_t/D_t)=KL(c || pi_R)+J(R,t).  (3)

In particular the effective `R` minimizes that column KL over the
entire positive column chart. This minimization is a consequence
of the exact identity and finite Jensen; no convexity assertion
for the raw chart objective is needed.

## 3. Apply the split to the actual next output and keep strictness

Take `t=z` in(3) and use(1). The actual column loss splits as

    KL(c || m_z)=KL(c || pi_R)+J(R,z).            (4)

Both terms are nonnegative and use the SAME positive `k,c,rho`
and effective input. The first depends only on the positive
column curve, current and lag; the target row ratio enters the
second term through the actual next output `z`.

The strictness conditions are explicit. If `x=y`, then `R=x`
and `pi_R=c`, so the first term is zero. With exactly two ratio
classes, the common mass and common `u_R` mean also force
`pi_R=c` for every pair. With at least three ratio classes and
`x!=y`, write `e=x-R`, `d=y-R` as in the global reflection
proof. The numerator of `pi_R/c-1` is

    q(u)=1+d*u-D_R*(1+e*u)^2.

Here `e!=0`, so this is a nonzero strictly concave quadratic.
It cannot vanish at three distinct `u_R` values. All original
column weights are positive; hence `pi_R!=c` and

    KL(c||pi_R)>0.                              (5)

The second gap `J(R,z)` vanishes exactly when every
`L_j(z)/L_j(R)` is equal. The beta0 value makes that common
ratio one, and the beta1 value then forces `z=R`. Thus for at
least three distinct ratio classes the full actual column loss
is zero exactly at the fixed pair `x=y=z=R`. Indeed zero first
term forces `x=y=R`, zero second term forces `z=R`, and the
actual update then gives the unique balanced fixed point.

No assertion about a zero column loss at a nonfixed pair is
excluded for exactly two classes: then `R=z` can hold at a
single step without the old pair being fixed. This guard is
consistent with exact reflection and known two-column convergence.

## 4. The remaining all-time issue

This is an exact information counterpart of the effective-input
square gap. The first loss is zero in the two-class case and
strict for a nonzero lag in three or more classes. It supplies a
positive curvature-projection contribution inside the actual
column loss, rather than introducing an unrelated variance.

Along an actual positive-row history, where `V0` is defined using
the original positive row ratio, the accepted binary balance is
therefore equivalently

    V0_next-V0_current+psi_a(next input velocity)
                         +KL(c||pi_R)+J(R,z)=J(x,y). (6)

The Jensen gaps here have the displayed orientations. Equation(6)
does not make `V0+J` decrease; that is the previously rejected E1.
It also does not bound the cumulative incoming `J(x,y)` by the
two actual losses and the row-velocity cost.

If the actual column losses were proved summable, their forward
row-marginal KL lower bound would give SAME-original convergence.
The global arc implicit-energy comparison remains another precise
way to seek that conclusion. Neither summability nor that comparison
is proved here. The decomposition alone yields no global theorem,
maximal period, periodic exclusion, query cut or live-source edit.
