# Signed injection can be positive over a complete upper/lower excursion

Agent2, 2026-11-16 UTC. Complete analytic obstruction before finite
coefficient calibration. This refutes the proposed shortcut that
the signed output-forcing work must be nonpositive over every full
excursion. It does NOT refute domination by the dissipated energy,
the forced-energy inequality, or convergence. The example is an
already convergent two-by-two physical model.

## 1. One fixed exact positive physical model and valid starts

Take

\[
 k=(22/3,2/3),\quad c=(1/2,1/2),\quad
 r=(16/25,9/25),\quad\rho=16/9,
 \quad K_{0j}=k_j,\ K_{1j}=1.
 \tag{1}
\]

At scalar one the two column Bernoulli probabilities are
`P=(22/25,10/25)` and their c-mean is a=16/25. Thus the exact scalar
fixed point is one and its log is zero. Their variance is36/625,
while a(1-a)=144/625, giving the actual diagonal derivative

\[
 \mu_* =1/4.
 \tag{2}
\]

For a positive parameter theta set
`x_0=1+theta`, `x_(-1)=1/(1+theta)` and iterate the SAME physical
map. Equivalently let epsilon=log(1+theta), so the initial log pair
is `(t_0,t_(-1))=(epsilon,-epsilon)`.

These scalar starts have literal original realizations. With
`phi_j(x)=c_j/(1+k_j*x)`, take

\[
 M=K\operatorname{diag}(\phi(x_0)),\qquad
 v=\phi(x_0)/\phi(x_{-1}).
 \tag{3}
\]

They are positive for every theta>0. For rational theta they are
rational. The exact scalar/original realization gives successive
actual matrices B(x_1),B(x_2),... of this same recurrence. No cycle
or freely unattached state is assumed. The existing all-start
two-column theorem proves that these positive two-by-two original
orbits converge; that conclusion is not being challenged.

## 2. Exact local coefficient of the actual output defect

Use Y(t)=sigma(t) and the row conditionals pi_i^t in
[the complete information derivation](ROW_CONDITIONAL_INFORMATION.md).
The literal output forcing is

\[
 \delta(t,u)=\log\kappa_1(t,u)-\log\kappa_0(t,u),\quad
 \kappa_i=\sum_j(\pi_i^t(j))^2/\pi_i^u(j).
 \tag{4}
\]

At fixed current t, write w=t-u. In the equivalent moment-product
expression, the likelihood factors are

\[
 s_j=\frac{1+k_je^{t-w}}{1+k_je^t}
     =1-P_j(t)w+P_j(t)w^2/2+O(w^3).
\]

Multiplying the expansions of `E_pi[s]` and `E_pi[1/s]` shows

\[
 \log\kappa_i(t,t-w)
       =\operatorname{Var}_{\pi_i^t}(P(t))w^2+O(w^3).
\]

All functions are smooth near the fixed point. Hence jointly near
t=u=0,

\[
 \delta(t,u)=\gamma(t-u)^2+O((|t|+|u|)^3),\quad
 \gamma=\operatorname{Var}_{\pi_1^0}(P)
              -\operatorname{Var}_{\pi_0^0}(P).
 \tag{5}
\]

For (1) the normalized conditional weights and variances are

\[
 \pi_0^0=(11/16,5/16),\quad\operatorname{Var}_{\pi_0^0}(P)=99/2000,
\]
\[
 \pi_1^0=(1/6,5/6),\quad\operatorname{Var}_{\pi_1^0}(P)=4/125,
 \qquad\gamma=-7/400.
 \tag{6}
\]

These are finite exact rational identities. No numerical derivative
or integrated energy value supplies their sign.

## 3. A genuine complete excursion at all sufficiently small starts

The actual linearized log map is

\[
 (t,u)\mapsto(2\mu_*t-\mu_*u,t).
\]

For the first seven current states write
`t_n=A_n*epsilon+O(epsilon^2)`. Direct finite recursion from
A_(-1)=-1,A_0=1 and (2) gives

\[
 (A_{-1},A_0,\ldots,A_6)
 =(-1,1,3/4,1/8,-1/8,-3/32,-1/64,1/64).
 \tag{7}
\]

Every displayed coefficient is nonzero. Thus for all sufficiently
small positive epsilon the ACTUAL signs are

\[
 t_{-1}<0,\quad t_0,t_1,t_2>0,\quad
 t_3,t_4,t_5<0,\quad t_6>0.
 \tag{8}
\]

Time zero and time six are successive entries into the positive side.
The steps0,...,5 comprise one entire upper excursion and one entire
lower excursion, not only a selected one-step increase. No unproved
global ordering theorem is needed for this finite sign claim.

## 4. Strictly positive total signed work

Let `b_n=A_n-A_(n-1)`. From (7),

\[
 (b_0,\ldots,b_6)=(2,-1/4,-5/8,-1/4,1/32,5/64,1/32).
\]

The exact finite cubic sum is

\[
 \sum_{n=0}^5 b_n^2b_{n+1}=-148701/131072.
 \tag{9}
\]

Equations (2),(5),(7) give
`delta_n=gamma*b_n^2*epsilon^2+O(epsilon^3)` and
`Y(t_(n+1))-Y(t_n)=mu_*b_(n+1)*epsilon+O(epsilon^2)`.
Therefore the signed injection from the accepted energy equation is

\[
\begin{aligned}
 \mathcal I(\epsilon)
 &=\sum_{n=0}^5\delta(t_n,t_{n-1})[Y(t_{n+1})-Y(t_n)]\\
 &=\frac{1040907}{209715200}\epsilon^3+O(\epsilon^4)>0
\end{aligned}
 \tag{10}
\]

for every sufficiently small positive epsilon. Analyticity of the
finite rational recurrence and of logarithm near positive values
justifies all remainders and the strict neighborhood conclusion.
Since `epsilon=log(1+theta)=theta+O(theta^2)`, the same positive
coefficient multiplies theta cubed. Arbitrarily small positive rational
theta can be chosen in this neighborhood, yielding rational valid
original inputs/starts by (3).

The exact jet checker independently expands the raw rational physical
recurrence and output-defect ratios in theta to degree three. Its
finite coefficient check does not select an explicit theta or replace
the analytic positive-neighborhood proof above.

## 5. The exact obstruction and the remaining question

The global statement `total signed injection<=0 over every complete
upper/lower excursion` is false even for already convergent positive
two-column data and valid original starts. Counting complete excursions
instead of individual steps does not justify that sign.

This example does NOT show that the actual forced energy increases
over the excursion. Near the fixed point, dissipated quadratic energy
dominates the positive cubic injection in (10), consistently with
local convergence. It therefore does not refute the stronger target
of quantitatively bounding injection by kinetic/potential dissipation.
No periodic orbit, instability, divergence, global convergence
extension or new solver assertion is claimed.
