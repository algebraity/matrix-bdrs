# Every eventually one-sided positive two-row scalar orbit converges

Agent2, 2026-11-16 UTC. This fully proves Lemma A suggested in
[the human's new-ideas record](../../../results/general/provenance/CLAUDE_NEW_IDEAS_20261116.md).
The argument below uses the exact physical map and does not assume
global two-row convergence. It is written before formalization or use
in a query. No solver or numerical campaign is involved.

## 1. Physical map and the properties actually needed

Let a nonempty finite column set have positive ratios k_j and positive
column masses c_j. Normalize the masses to sum one; this leaves the
scalar map unchanged. For rho>0 define

\[
 F(x,y)=\rho\frac{\sum_j c_j(1+k_jy)/(1+k_jx)^2}
                    {\sum_j c_jk_j(1+k_jy)/(1+k_jx)^2},
 \quad G(t,u)=\log F(e^t,e^u),\quad\sigma(t)=G(t,t).
 \tag{1}
\]

Consider ANY positive scalar history x_0,x_1 and its exact recurrence
`x_(n+1)=F(x_n,x_(n-1))` for n>=1. Write t_n=log x_n. All subsequent
outputs lie in the fixed finite open interval

\[
 I=(\log(\rho/k_{max}),\log(\rho/k_{min})).
 \tag{2}
\]

Indeed 1/F is 1/rho times a strictly positive weighted mean of the
ratios. If all ratios coincide with k0, F is the constant rho/k0 and
the history is constant after its first recurrence output. This case
already converges. Henceforth assume at least two distinct ratios;
then (2) is nonempty and the weighted mean is strictly between its
endpoints. Every t_n for n>=2 lies in I, so the tail is bounded.

The [physical Bernoulli identities](../bernoulli_momentum/PROOF.md) give

\[
 p(t)=\sum_j c_j\frac{k_je^t}{1+k_je^t},\qquad
 \sigma(t)=t+\log\rho-\log\frac{p(t)}{1-p(t)},\qquad
 0<\sigma'(t)=\mu(t)<1.
 \tag{3}
\]

For clarity, the strict inequalities follow directly from positivity:
`p'=E[P(1-P)]>0`, and
`p(1-p)-p'=Var(P)>0` for distinct ratios. The function p strictly
increases from zero to one. There is therefore a unique t_star with
`p(t_star)=rho/(1+rho)`, and this is the unique diagonal fixed point.
Equation (3) proves the strict diagonal restoring inequalities

\[
 t<t_{star}\Longrightarrow t<\sigma(t)<t_{star},\qquad
 t>t_{star}\Longrightarrow t_{star}<\sigma(t)<t.
 \tag{4}
\]

The map G is continuous and strictly decreasing in its second
argument. In fact, with moments A,B,C at fixed x,

\[
 F(x,y)=\rho(A+yB)/(B+yC),\quad
 \partial_yF=\rho(B^2-AC)/(B+yC)^2<0.
 \tag{5}
\]

Finite positive weighted variance gives AC>B squared for distinct
ratios. Only weak previous-antitonicity is needed in the strict
velocity argument below. Strictness in (5) handles a visit exactly
to the fixed-point axis. No current derivative or planar topology
theorem is needed.

## 2. A velocity directed toward the fixed point cannot reverse early

If `t_n>t_star` and `t_n<=t_(n-1)`, previous-antitonicity and (4) give

\[
 t_{n+1}=G(t_n,t_{n-1})\le G(t_n,t_n)=\sigma(t_n)<t_n.
 \tag{6}
\]

Thus, as long as the orbit stays above t_star, a nonpositive velocity
forces every subsequent velocity to be strictly negative. Similarly,
if `t_n<t_star` and `t_n>=t_(n-1)`, then

\[
 t_{n+1}\ge\sigma(t_n)>t_n.
 \tag{7}
\]

A nonnegative velocity below the fixed point remains strictly positive
until the orbit leaves that side. These conclusions include a zero
velocity: a flat step away from the fixed point is followed by a
strict step toward it.

## 3. Every eventually one-sided tail converges to the fixed point

Suppose first that t_n>=t_star for every n>=N. Increase N if necessary
so all states used are in the bounded tail. If t_m=t_star for any
m>=N+1, its predecessor is at least t_star. Strict previous-antitonicity
shows that a predecessor strictly above t_star would give
`t_(m+1)<t_star`, contrary to the hypothesis. Hence the predecessor
equals t_star, and the fixed pair makes every future state equal
t_star. This case converges.

Otherwise t_n>t_star for every sufficiently large n. There must be an
index m on this tail with `t_m<=t_(m-1)`. If there were none, the bounded
tail would be strictly increasing and have a limit ell>t_star.
Continuity of G and the recurrence would give
`ell=G(ell,ell)=sigma(ell)`, contradicting the unique fixed point.

Starting at that index m, (6) now makes the entire remaining tail
strictly decreasing while it remains above t_star, as it does by
assumption. Its limit ell is at least t_star. Continuity again makes
ell a diagonal fixed point, so ell=t_star.

The case of an eventually nonpositive tail `t_n<=t_star` is the
order-reversed argument using (7). Thus

\[
 \boxed{\text{An eventually one-sided physical scalar orbit converges
 to }t_{star}.}
 \tag{8}
\]

This proves the proposed one-sided lemma for all positive finite data,
including the separately handled constant-ratio case.

## 4. Exact infinite-crossing and excursion consequences

If an orbit does not converge, then for every N it has both an index
n>=N with t_n<t_star and an index m>=N with t_m>t_star. Otherwise it
would be eventually one-sided and (8) would apply. Therefore it makes
infinitely many visits to both STRICT sides of the fixed point.

Crossing terminology requires care: a crossing may pass through a
state exactly equal to t_star. We do not assert infinitely many pairs
of adjacent strictly opposite signs. If a nonfixed history has
`t_n=t_star`, (5) says the next state's sign relative to t_star is
opposite the preceding state's sign. Two consecutive root states
instead give the fixed orbit. Thus isolated root visits are genuine
passages between sides, not a hidden exception to the infinite-crossing
statement.

There is also a precise quadrant statement. If t_n>t_star and
`t_(n-1)<=t_star`, then
`t_(n+1)>=sigma(t_n)>t_star`. The reflected statement holds on entering
the lower side. Away from the axes, the pair `(t_n,t_(n-1))` therefore
visits quadrants in the cyclic order

\[
 ++\ \longrightarrow\ -+\ \longrightarrow\ --\
 \longrightarrow\ +-\ \longrightarrow\ ++,
 \tag{9}
\]

allowing residence for several steps in ++ or -- and inserting axis
states when necessary. The two crossing quadrants each force the next
pure quadrant. This follows from (4)-(5), rather than merely from a
Jacobian sign pattern.

Finally every positive excursion has increasing states until its first
nonpositive velocity, then strictly decreasing states until exit by
(6). At most one flat step can occur at its maximum. Negative
excursions have the corresponding single-minimum form. A nonconvergent
history consequently has infinitely many finite alternating upper and
lower excursions. This does not bound their amplitudes or rule out a
periodic or other recurrent orbit.

## 5. Binding to arbitrary original two-row starts and remaining scope

The [exact two-row reduction](../row_ratio_reduction/PROOF.md) supplies
a positive scalar history for every positive original two-row input,
positive auxiliary start and positive equal-total marginals. Fixed
column factors and a finite initial prefix are retained by that
reduction. On the matrix tail, the actual column-normalized phase at
scalar x has entries

\[
 B(x)_{0j}=c_j\frac{k_jx}{1+k_jx},\qquad
 B(x)_{1j}=c_j\frac1{1+k_jx}.
 \tag{10}
\]

Use the original c in (10) if their total is not one. If the extracted
scalar history is eventually one-sided, (8) and continuity show that
the SAME original matrix sequence converges to B(exp(t_star)). Its
column sums are c, and the fixed-point identity gives its row sums r:
after normalizing the total, its first row sums to
`p(t_star)=rho/(1+rho)`.

Conversely the scalar can be recovered continuously from any first-row
entry of (10): `x=B_0j/[k_j(c_j-B_0j)]`. The bounded scalar interval
keeps the limiting entries strictly between zero and c_j. Thus matrix
convergence on this tail implies scalar convergence, and a
nonconvergent original two-row orbit must have the infinite crossing
behavior above. This agrees with the existing
[scalar-to-original transfer](../scalar_convergence_transfer/PROOF.md),
without assuming its unresolved global scalar hypothesis.

Universal two-row convergence remains open: (8)-(9) do not exclude an
orbit that alternates sides forever. No area argument, fixed-point
index theorem, multiplier cut, SAT/UNSAT outcome or change to a frozen
query is claimed here.
