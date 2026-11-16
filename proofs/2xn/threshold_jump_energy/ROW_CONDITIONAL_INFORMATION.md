# Same-kernel conditional information and exact finite-block budgets

Agent2, 2026-11-16 UTC. Complete normalization and time-index derivation
before use. This supplements the [forced-energy proof](PROOF.md), with
no edit to that frozen source. The static Bernoulli potential and KL
comparison are already in [the entropy-control proof](../bernoulli_entropy_control/PROOF.md);
the general literal auxiliary KL drift is separately established in
[the auxiliary proof](../../general/auxiliary_log_drift/PROOF.md).
The new form here explicitly tracks the TWO row conditionals, their
shared likelihood ratio, and average versus signed log moment work.
It does not prove a new Lyapunov law or global convergence.

## 1. Exact probability normalization of one fixed physical model

Normalize positive finite column masses c to sum one, keep rho>0,
and set `a=rho/(1+rho)`. For a log scalar t define

\[
 P_j(t)=\frac{k_je^t}{1+k_je^t},\quad p_t=\sum_jc_jP_j(t),
\]
\[
 \pi_0^t(j)=c_jP_j(t)/p_t,\qquad
 \pi_1^t(j)=c_j[1-P_j(t)]/(1-p_t).
 \tag{1}
\]

All probabilities and denominators are strictly positive, and both
pi rows sum to one. The actual column-normalized matrix is
`B(t)=(p_t*pi_0^t,(1-p_t)*pi_1^t)` and has entries cP,c(1-P).
Let t_star be its unique balanced scalar, so p_star=a. Let
`Y(t)=sigma(t)=t+log(rho)-logit(p_t)` be the SAME ordinary diagonal.
The row likelihood ratio is exactly

\[
 \frac{\pi_0^t(j)}{\pi_1^t(j)}
   =k_j\exp[Y(t)]/\rho.
 \tag{2}
\]

For any two logs t,u put

\[
 \kappa_i(t,u)=\sum_j\frac{\pi_i^t(j)^2}{\pi_i^u(j)}\ge1,
 \quad v=Y(t)-Y(u),\quad
 \delta(t,u)=\log\kappa_1-\log\kappa_0.
 \tag{3}
\]

The inequality is finite Cauchy for positive probability rows.
Using the row weights in the accepted proof, kappa_i is exactly the
product `E[s]E[1/s]` there. Hence for s=log F(exp t,exp u),

\[
 s=2Y(t)-Y(u)+\delta(t,u).
 \tag{4}
\]

Thus delta is the actual output forcing, not a new independent
quantity. The logarithm of kappa is a conditional order-two Renyi
divergence; only the explicit finite expression (3) is used here.

## 2. A special binary linear constraint on both moment products

Let `r_j=pi_1^t(j)/pi_1^u(j)`. Equation (2) gives
`pi_0^t(j)/pi_0^u(j)=exp(v)*r_j`. Normalizing the two rows gives

\[
 \sum_j\pi_1^u(j)r_j=1,\qquad
 \sum_j\pi_0^u(j)r_j=e^{-v}.
\]

The unchanged column marginal says pointwise

\[
 p_t\pi_0^t(j)+(1-p_t)\pi_1^t(j)
 =p_u\pi_0^u(j)+(1-p_u)\pi_1^u(j)=c_j.
\]

Substitute the ratios, multiply each identity by r_j and sum. The
result is the exact two-row relation

\[
 \boxed{p_te^{-v}\kappa_0+(1-p_t)\kappa_1
                =p_ue^{-v}+1-p_u.}
 \tag{5}
\]

Equivalently,

\[
 p_te^{-v}(\kappa_0-1)+(1-p_t)(\kappa_1-1)
           =(p_t-p_u)(1-e^{-v})\ge0.
 \tag{6}
\]

For distinct ratios Y is strictly increasing along with p, giving
the displayed sign. For constant ratios v=0 and both kappa equal
one, so (5)-(6) still hold without dividing by v or variance.

These are constraints from the same positive Stieltjes weights.
The two conditional moment products cannot be chosen independently.
For example (6) and kappa>=1 imply the valid pointwise bounds

\[
 -\log\left(1+\frac{(p_t-p_u)(e^v-1)}{p_t}\right)
 \le\delta\le
 \log\left(1+\frac{(p_t-p_u)(1-e^{-v})}{1-p_t}\right).
 \tag{7}
\]

The added terms in both logarithms are nonnegative; both denominators
are positive. These bounds by themselves are not signed work bounds.

## 3. Exact extrapolation followed by an actual column projection

Normalize the powered row conditionals by

\[
 h_i(j)=\frac{\pi_i^t(j)^2}{\kappa_i\pi_i^u(j)},\qquad
 H_{0j}=a h_0(j),\quad H_{1j}=(1-a)h_1(j),\quad
 m_j=H_{0j}+H_{1j}.
 \tag{8}
\]

Both h rows are probabilities, H has exactly the target row masses,
and m is a strictly positive probability column vector. Combining
(2)-(4) gives

\[
 \frac{H_{0j}}{H_{1j}}
 =\rho\frac{h_0(j)}{h_1(j)}=k_j e^s.
\]

Consequently its ordinary column normalization is EXACTLY the actual
next matrix:

\[
 c_jH_{0j}/m_j=c_j\frac{k_je^s}{1+k_je^s},\qquad
 c_jH_{1j}/m_j=c_j\frac1{1+k_je^s}.
 \tag{9}
\]

There is no assumption that the extrapolated H already has column
marginal c, nor that its conditionals equal the next ones. The
column projection in (9) is essential.

## 4. A nonnegative mean-information budget with correct indices

Let D denote positive probability KL, and define

\[
 C(t)=aD(\pi_0^{star}\Vert\pi_0^t)
       +(1-a)D(\pi_1^{star}\Vert\pi_1^t)\ge0,
\quad K_r(t)=D_{Ber}(a\Vert p_t),
\]
\[
 K(t,u)=a\log\kappa_0(t,u)+(1-a)\log\kappa_1(t,u)\ge0.
 \tag{10}
\]

The usual row/column chain identities, obtained simply by splitting
the logarithms of positive factors, give

\[
 C(t)=V_0(t)-V_0(t_{star})-K_r(t),\quad
 V_0(t)=\sum_jc_j\log(1+k_je^t)-a t.
 \tag{11}
\]

Thus the static potential C is already implicit in the earlier
Bernoulli entropy comparison. Its derivative is `mu(t)*(p_t-a)`.
No static comparison is being renamed as a new dissipation law.

Let B_star=B(t_star). Expanding (8) gives

\[
 D(B_{star}\Vert H)=2C(t)-C(u)+K(t,u).
\]

Column projection (9) instead gives

\[
 D(B_{star}\Vert H)=D(B_{star}\Vert B(s))+D(c\Vert m)
                    =C(s)+K_r(s)+D(c\Vert m).
\]

Equating the two proves the exact one-step balance

\[
 \boxed{C(s)-2C(t)+C(u)
 =K(t,u)-K_r(s)-D(c\Vert m).}
 \tag{12}
\]

All KL terms in this identity refer to normalized positive
probabilities with the stated marginals. No discarded common scalar
factor changes them.

For an actual history write `C_n=C(t_n)`, `K_n=K(t_n,t_(n-1))`
and m_n for (8) at that same pair. Summing steps n=l,...,N yields

\[
 \sum_{n=l}^N[K_r(t_{n+1})+D(c\Vert m_n)]
 =\sum_{n=l}^N K_n
  -[C_{N+1}-C_N-C_l+C_{l-1}].
 \tag{13}
\]

This is valid over a complete upper/lower excursion as well as any
other finite block. Its boundary term does NOT disappear just because
the orbit next enters the same side. For a complete exact periodic
word it does vanish, giving equality of the two nonnegative total
information sums. That equality alone is not a contradiction.

## 5. Mean information is not the signed forcing work

The accepted energy injection is

\[
 \sum_{n=l}^N\delta_n[Y(t_{n+1})-Y(t_n)],\qquad
 \delta_n=\log\kappa_{1,n}-\log\kappa_{0,n}.
 \tag{14}
\]

Equation (13) controls their TARGET-WEIGHTED MEAN K_n, whereas
(14) uses their DIFFERENCE with a changing signed velocity. The
only immediate mean-to-difference bounds are

\[
 -K_n/a\le\delta_n\le K_n/(1-a).
 \tag{15}
\]

They follow from both log kappa being nonnegative. For example (15)
only bounds the positive work by K_n times a velocity-dependent
factor; it does not turn the nonnegative mean budget into a decreasing
energy or a finite total forcing sum. The binary identity (5) is an
additional common-weight constraint that may help control that
correlation over oriented excursions. No such correlation inequality
has been proved here.

The identities are exact structural progress toward that question.
They give no new query cut, periodic feasible word, finite energy
return contraction or universal two-row convergence theorem. They
must be kept distinct from the literal auxiliary log multiplier
identity, which is already valid at every original shape and also
permits positive drift on nonconvergent cycles.
