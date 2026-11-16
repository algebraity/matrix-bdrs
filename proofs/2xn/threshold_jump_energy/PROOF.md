# Exact threshold accounting and a forced convergence energy for two rows

Agent2, 2026-11-16 UTC. This implements the threshold-jump direction in
[the human's new-ideas record](../../../results/general/provenance/CLAUDE_NEW_IDEAS_20261116.md)
at the level of exact identities and a conditional energy theorem.
It is written before code calibration or query use. It does not prove
a finite total threshold budget or global two-row convergence. No
solver, numerical integration or search is used in the derivation.

## 1. Same physical map, diagonal and compact coordinate

Use positive finite k,c, rho and the exact F,G,sigma from the
[one-sided orbit proof](../one_sided_orbit_convergence/PROOF.md).
Normalize c to total one. Constant ratios give an immediate constant
scalar tail and are handled separately. With distinct ratios,
`sigma'=mu` is continuous with `0<mu<1`, and the unique fixed point is
t_star. The physical scalar tail lies in the fixed finite interval

\[
 [L,U]=[\log(\rho/k_{max}),\log(\rho/k_{min})].
 \tag{1}
\]

The global range of sigma is the open interval

\[
 J=(\log\rho-\log\sum_j c_jk_j,
       \ \log\rho+\log\sum_j c_j/k_j).
 \tag{2}
\]

The endpoint formula follows directly from its positive diagonal
fraction as x tends to zero or infinity. Thus sigma is a smooth
increasing bijection from the real line to J. Its inverse is used
ONLY on J below. The actual log states t_n need not lie in J; applying
an inverse-sigma energy directly to those states would be unjustified.
Instead set

\[
 y_n=\sigma(t_n),\qquad v_n=y_n-y_{n-1}.
 \tag{3}
\]

All sufficiently late y_n lie in the compact interval
`K=sigma([L,U])` strictly inside J, and t_star lies in K. Choose
constants

\[
 0<\underline\mu\le\mu(t)\le\overline\mu<1
 \quad(t\in[L,U]),\qquad m=1/\overline\mu-1>0.
 \tag{4}
\]

Existence is by compactness. Section 7 gives conservative explicit
positive rational choices from rational physical data.

## 2. Exact input and output comparison defects

For current x>0 and previous y>0 let

\[
 A_j=1+k_jx,\quad B_j=1+k_jy,\quad C_j=1+k_jx^2/y,
 \quad K_{0j}=k_j,\ K_{1j}=1.
\]

For i=0,1 define positive sums

\[
 W_i(x)=\sum_jK_{ij}c_j/A_j,\quad W_i(y)=\sum_jK_{ij}c_j/B_j,
 \quad W_i(x^2/y)=\sum_jK_{ij}c_j/C_j,
 \quad L_i=\sum_jK_{ij}c_jB_j/A_j^2.
 \tag{5}
\]

Then `F(x,y)=rho L_1/L_0` and the ordinary diagonal is
`T(x)=F(x,x)=rho W_1(x)/W_0(x)`.

First define the column factor and positive row probabilities

\[
 \xi_j=B_jC_j/A_j^2,\qquad
 \nu_{ij}=\frac{K_{ij}c_j/C_j}{W_i(x^2/y)},\qquad
 M_i=\sum_j\nu_{ij}\xi_j=L_i/W_i(x^2/y).
 \tag{6}
\]

The INPUT-comparison identity is exactly

\[
 \frac{F(x,y)}{T(x^2/y)}=\frac{M_1}{M_0}.
 \tag{7}
\]

For the OUTPUT comparison instead put

\[
 \omega_{ij}=\frac{K_{ij}c_j/A_j}{W_i(x)},\quad s_j=B_j/A_j,
 \quad\kappa_i=\left(\sum_j\omega_{ij}s_j\right)
                    \left(\sum_j\omega_{ij}/s_j\right)
             =\frac{L_iW_i(y)}{W_i(x)^2}.
 \tag{8}
\]

It follows, without an inequality or independently chosen map, that

\[
 \frac{F(x,y)T(y)}{T(x)^2}=\frac{\kappa_1}{\kappa_0}.
 \tag{9}
\]

Let t=log x,u=log y,w=t-u. Equations (7) and (9) identify the exact
signed defects

\[
 \delta^{in}=G(t,u)-\sigma(2t-u)=\log M_1-\log M_0,
\]
\[
 \delta^{out}=G(t,u)-2\sigma(t)+\sigma(u)
              =\log\kappa_1-\log\kappa_0.
 \tag{10}
\]

Neither signed defect is asserted to have a universal sign. Their
rho dependence cancels from these ratios, although the fixed point
and convergence potential depend on rho.

For completeness the output bound is elementary. Each s_j is a convex
combination of 1 and y/x, so its range has endpoint ratio at most
`exp(|w|)`. For positive probabilities and m0<=s<=M0,
`s+m0*M0/s<=m0+M0`. Averaging and applying
`4*m0*M0*E[s]*E[1/s]<=(E[s]+m0*M0*E[1/s])^2` yields
the Kantorovich upper bound. Cauchy or the finite pair-square identity
gives the lower bound. Hence

\[
 1\le\kappa_i\le\cosh^2(w/2),\qquad
 |\delta^{out}|\le2\log\cosh(w/2)\le w^2/4.
 \tag{11}
\]

The last inequality follows by integrating `tanh z<=z` for z>=0.
This is the same physical output comparison proved in the
[differential Sinkhorn companion](../../mxn/differential_sinkhorn_comparison/VELOCITY_GAP.md).

## 3. The correct threshold window includes bare extrapolation

Put `z_j=t+log k_j` and `P_j=exp(z_j)/(1+exp(z_j))`. Direct expansion
of (6) gives

\[
 \xi_j=1+2P_j(1-P_j)(\cosh w-1)
      =1+\frac{\sinh^2(w/2)}{\cosh^2(z_j/2)}.
 \tag{12}
\]

Thus for every j, writing v=|w|,

\[
 0\le\log\xi_j\le
 \min\{\,2\log\cosh(w/2),\ \exp(v-|z_j|)\,\}
 \le w^2/4\quad\hbox{in the first bound}.
 \tag{13}
\]

Indeed `sinh^2(w/2)<=exp(v)/4`,
`cosh^2(z_j/2)>=exp(|z_j|)/4`, and `log(1+h)<=h`.
Since each M_i is a positive average of xi_j,

\[
 |\delta^{in}|\le\max_j\log\xi_j.
 \tag{14}
\]

In particular, if every column threshold `-log k_j` lies outside
`[t-v,t+v]` by margin at least h>=0, the right side is at most
`exp(-h)`. The interval `[t-v,t+v]` spans the previous state u AND
the bare extrapolated state `2t-u`. The ordinary step segment [u,t]
alone is insufficient. For example k=1,x=4,y=64 gives
`xi=(1+64)(1+1/4)/(1+4)^2=13/4`, although both actual endpoints
are above the column threshold zero. This is a factor example, not
an assertion of a large signed physical defect or a divergent orbit.

At zero buffer, threshold membership in the full extrapolation window
can be checked by exact positive polynomial algebra:

\[
 -\log k_j\in[t-v,t+v]
 \quad\Longleftrightarrow\quad
 (1-k_jy)(y-k_jx^2)\le0.
 \tag{15}
\]

This follows because the window endpoints are log y and log(x squared/y),
in either order, and y>0. Equality is retained.

The two signed defects in (10) also satisfy the exact identity

\[
 \delta^{out}=\delta^{in}
   +\sigma(t+w)-2\sigma(t)+\sigma(t-w).
 \tag{16}
\]

Since `sigma''=mu'`, the absolute value of the second difference is
at most the explicit triangular curvature charge

\[
 C(t,w)=\int_{-|w|}^{|w|}(|w|-|r|)\,|\mu'(t+r)|\,dr.
 \tag{17}
\]

Thus a valid threshold-resolved bound is

\[
 |\delta^{out}|\le
 B(t,w):=\min\{w^2/4,\ \max_j\log\xi_j+C(t,w)\}.
 \tag{18}
\]

This does not erase curvature between thresholds. The physical sharp
bound `|mu'|<=mu(1-mu)` is available from the
[audited elasticity proof](../bernoulli_entropy_control/PROOF.md),
but repeated passages can repeat both charges.

## 4. Exact forced version of the convergent reference energy

Define on J

\[
 g(s)=\sigma^{-1}(s)-s,\qquad
 V(s)=\int_{t_{star}}^s g(r)\,dr,\qquad
 E_n=V(y_n)+v_n^2/2.
 \tag{19}
\]

The function g is strictly increasing and vanishes at t_star, so
V>=0. On K its derivative is at least m from (4). The actual
recurrence, (3), and the output defect give EXACTLY

\[
 \sigma^{-1}(y_{n+1})
       =2y_n-y_{n-1}+\delta_n,\quad
 v_{n+1}-v_n=-g(y_{n+1})+\delta_n,
 \quad\delta_n=\delta^{out}(t_n,t_{n-1}).
 \tag{20}
\]

This is a forced implicit inertial step, not a claim that the actual
unforced scheme is conjugate to the two-column scheme.
Strong convexity gives

\[
 V(y_{n+1})-V(y_n)\le g(y_{n+1})v_{n+1}-m v_{n+1}^2/2.
\]

Combine this with
`(v_(n+1)^2-v_n^2)/2=(v_(n+1)-v_n)*v_(n+1)
 -(v_(n+1)-v_n)^2/2` and (20). The result is the rigorous
energy accounting law

\[
 \boxed{E_{n+1}-E_n\le
   \delta_n v_{n+1}
   -(v_{n+1}-v_n)^2/2-m v_{n+1}^2/2.}
 \tag{21}
\]

It is valid for every sufficiently late actual step. The entire
potential and all inverse evaluations stay inside J by (3).

## 5. A conditional convergence theorem from a finite forcing budget

Young's inequality in (21) yields

\[
 E_{n+1}-E_n\le
 -(v_{n+1}-v_n)^2/2-m v_{n+1}^2/4+\delta_n^2/m.
 \tag{22}
\]

Consequently, if `sum_n delta_n^2` is finite, summing (22) and using
E>=0 proves finite sums of both `v_(n+1)^2` and
`(v_(n+1)-v_n)^2`. In particular v_n tends to zero and delta_n tends
to zero. Equation (20) then gives `g(y_(n+1)) -> 0`. The compact
interval K and strict monotonicity of g imply y_n tends to its unique
root t_star. Continuity of sigma inverse on K gives t_n->t_star.
The SAME original matrix sequence therefore converges to the balanced
limit by the exact two-row reduction.

The condition `sum B(t_n,w_n)^2 < infinity`, using (18), is a sufficient
explicit threshold/curvature budget. Neither this summability nor a
sign for the signed injection in (21) has been proved for every
physical orbit.

## 6. Every nonconvergent orbit must make infinitely many large jumps

The mean-value theorem and (4) give
`|t_n-t_(n-1)|<=|v_n|/underline_mu`. By (11),

\[
 |\delta_n|\le C v_n^2,\qquad C=1/(4\underline\mu^2).
 \tag{23}
\]

Let

\[
 \varepsilon_y=\frac{\underline\mu^2}{2}\min\{1,m\}>0.
 \tag{24}
\]

Suppose that `|v_(n+1)|<=epsilon_y` eventually. For those steps,
`v_n^2<=(2(v_(n+1)-v_n)^2+2v_(n+1)^2)` and (23) give

\[
 |\delta_n v_{n+1}|\le
 2C\varepsilon_y\{(v_{n+1}-v_n)^2+v_{n+1}^2\}.
\]

Here `2C epsilon_y=min(1,m)/4`. Substitution into (21) proves

\[
 E_{n+1}-E_n\le
 -(v_{n+1}-v_n)^2/4-m v_{n+1}^2/4.
 \tag{25}
\]

Summation gives v_n->0; (23) then gives delta_n->0, and the same
argument after (22) gives convergence. Taking the contrapositive,
every nonconvergent orbit has infinitely many n with
`|v_n|>epsilon_y`. Since `|v_n|<=overline_mu*|t_n-t_(n-1)|`, it has
infinitely many actual log-velocity jumps exceeding

\[
 \varepsilon_t=\varepsilon_y/\overline\mu>0.
 \tag{26}
\]

The corresponding adjacent positive scalar ratio in one direction
exceeds `exp(epsilon_t)>1+epsilon_t`. These constants depend only on
the fixed physical data, not on the start or a prescribed period.
This is a necessary recurrent-jump conclusion, not a sufficient
condition for nonconvergence. In particular it proves convergence
whenever the actual scalar velocities tend to zero.

## 7. Conservative exact constants and the implementation boundary

For rational positive data normalize c exactly, select indices i,j
with distinct k, and put

\[
 x_-=\rho/k_{max},\quad x_+=\rho/k_{min},\quad
 b_1=\frac{c_i k_i x_-}{(1+k_ix_+)^2},\quad
 b_2=\frac{c_ic_j(k_i-k_j)^2x_-^2}
 {(1+k_ix_+)^2(1+k_jx_+)^2}.
 \tag{27}
\]

For x in `[x_-,x_+]`, `p'=sum c P(1-P)>=b1`.
The pair-square variance identity gives `Var(P)>=b2`.
Since `p(1-p)<=1/4`, the same physical identities give
`mu>=4b2` and `1-mu>=4b1`. Therefore the exact rational choices

\[
 \underline\mu=\min(1/2,4b_2),\qquad
 \overline\mu=1-\min(1/2,4b_1)
 \tag{28}
\]

satisfy (4), including the strict positive gaps. Equations (24)-(28)
then give explicit conservative rational epsilon_y and epsilon_t.
They may be very small; no useful uniform contrast-free size is
claimed.

The proposed pure arithmetic implementation returns the exact
positive ratios in (6)-(10), the threshold-window predicates (15),
and constants (27)-(28). It performs no solver call, search or
numerical integration. The potential V in (19) is NOT replaced by
uncertified quadrature. Any future numerical energy test must provide
its own directed integral enclosure. The universal inequalities
(21)-(28) are proved here independently of finite calibration.

## 8. The remaining global gap

Finitely many column thresholds do not imply finitely many visits to
their extrapolation windows. A recurrent trajectory could revisit the
same threshold and curvature regions indefinitely. The signs of
delta_n*v_(n+1) in (21) have not been controlled over an excursion,
and neither their total positive contribution nor the squared forcing
budget has been bounded universally. A factor near one away from
thresholds alone does not close either estimate.

Combining this proof with the one-sided result gives a precise target:
a nonconvergent physical two-row orbit must have infinitely many
alternating fixed-point excursions AND infinitely many jumps larger
than the fixed-data threshold (26). Ruling out that behavior, or
constructing it with a certified original input, remains the global
problem. No automatic index cut, change to a frozen query, universal
convergence theorem or periodic feasible tuple follows from this work.
