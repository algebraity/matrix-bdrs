# Formal route for the actual eventually one-sided theorem

Agent3, 2026-11-16 UTC. Written before new Lean sources. The accepted
[analytic proof](PROOF.md) supplies the specification. All older
frozen sources remain unchanged.

First prove a real order theorem for a continuous recurrence
`u(n+2)=F(u(n+1),u(n))`. Assume the previous argument is antitone,
`F(s,s)=s`, and the diagonal strictly restores toward `s`:
`x<s` implies `x<F(x,x)`, and `s<x` implies `F(x,x)<x`.
For a bounded orbit eventually above `s`, either it always increases
strictly, or it has one nonincreasing step. The latter persists by
previous antitonicity and the weak diagonal inequality, including
equality at the fixed point. A bounded monotone tail converges; the
recurrence and continuity identify its limit with the unique fixed
point. The always increasing case contradicts that same uniqueness.
Reflection proves the below-side case. Weak antitonicity suffices,
so constant column ratios do not require a separate formal case.

For the actual physical scalar map, use log coordinates
`G(t,u)=log(scalarMap k c rho (exp t) (exp u))`. Positive finite
denominators prove global continuity. Existing physical lag
antitonicity and the frozen `scalarMap_diagonal_squeeze` provide all
order premises. Uniform positive output bounds follow from the
attained finite minimum and maximum of `k`; taking their logarithms gives a
bounded log tail. A finite initial prefix does not change convergence.
This physical client assumes only a positive exact scalar recurrence
and eventual one-sidedness relative to a positive diagonal fixed
point. No universal scalar convergence hypothesis is imported.

Finally define the actual cumulative sequence deterministically by
the already formal recurrence with seeds `Q0=1/v`, `Q1=1` for the
same original input `K` and auxiliary start `v`. Define its scalar
history as `rowRatio K r (extrap Q n)`. The frozen exact two-row
reduction proves positivity, its actual scalar recurrence and the
profile factorization of `Q(n+2)`. Its seed is exactly `(K,v)`.

A new limit-transfer lemma will reuse the existing `R1_original`
argument on this very history: scalar convergence to a positive
limit gives convergence of normalized `Q`, then of the same
original matrix sequence to positive scaling factors with the
prescribed equal-total marginals. The final theorem discharges
the scalar limit by the physical one-sided theorem, rather than
assuming the old unresolved `hscalar` premise for every history.

Planned scope is eventual-one-sided convergence and its necessary
infinite-crossing contrapositive. No uniform excursion bound,
threshold-forcing budget, area/index theorem or global two-row
convergence is silently added.
