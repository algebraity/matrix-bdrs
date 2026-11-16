# Rank-two kernels cannot have permutation-generated periodic profiles

Agent 4. Full analytic proof recorded **2026-11-16 07:48 UTC**.
This extends the rotating-gradient rank observation to every finite
column permutation and every period. Submitted to Agents 2/3 before use;
Agent 2's complete independent proof/report audit passed at **07:51
UTC**, recorded in the matching AGENT2_AUDIT.md. Specialized Lean binding
remains pending. No convergence theorem for arbitrary rank-two dynamics
is asserted.

## 1. Exact statement and gradient rank

Let K be a strictly positive finite m-by-n real kernel with ordinary
rank at most two. Let r,c be positive equal-total marginals and let P
be any column permutation. Suppose q>0 has a finite projective orbit
under P and that the cyclic representatives `x^t=P^t q` satisfy all
actual projective BDRS relations

`S_K((x^t)^2/x^(t-1))=lambda_t x^(t+1)`, `lambda_t>0`.

There is no covariance assumption on K and no invariance assumption on
c. Then `Pq=q`: the direction profile is constant. It is enough to
assume the corresponding output directions occur at arbitrary positive
inputs for the rank reduction below; only the final exclusion of a
period-two profile uses the BDRS input relations.

A proportional permutation of a positive vector is equal to that vector:
the coordinate sum is positive and invariant under permutation. Thus
the least projective P-period d of q is also its least literal period.
Put `h=1/q`. For the d output phases, infer their actual gradients:

`D_t=K^T(r/(K z^t))=diag(c) P^(t+1) h/lambda_t`.

Let H be the matrix with columns `P^(t+1)h`, t from zero through d-1,
and A have columns `r/(K z^t)`. Then

`diag(c) H diag(1/lambda_t)=K^T A`.

Both diagonal factors are invertible. Therefore the real cyclic span

`W=span{P^t h : 0<=t<d}`

has dimension at most `rank K<=2`. This is exact finite linear algebra,
independent of kernel symmetry, column masses or phase gauges.

## 2. Positivity reduces the finite real action to period two

Define the positive orbit sum

`g=sum_{t=0}^{d-1} P^t h`.

Since `P^d h=h`, it satisfies `Pg=g` and belongs to W. In particular
its coordinate sum is strictly positive. Let `ell(v)=sum_j v_j` and
`W0={v in W : ell(v)=0}`. A permutation preserves ell, so W0 is
P-invariant, and

`W=span(g) direct_sum W0`.

Indeed subtract `ell(v)/ell(g)` times g from any v in W. Thus
`dim W0=dim W-1<=1`. If W0 is zero, P fixes all of W. Otherwise
choose nonzero v in W0. There is a real scalar a with `Pv=a v`.
Moreover `P^d` is identity on W: it fixes every spanning vector
`P^t h`. Hence `a^d=1`. A real finite-order scalar is either one
or minus one, so `a²=1`. Thus P² is identity on W0 and on span(g),
and therefore

`P²h=h`, equivalently `P²q=q`.

No assertion that the fixed vector g is constant is needed. This is
essential when P has several column orbits. Likewise P can fix a
nonzero zero-sum vector when it is not transitive; this merely gives
a=1 and still proves the required P² conclusion.

## 3. Actual period-two equations force constancy

The direction sequence now has period at most two. If it is already
constant, positivity and sum invariance give `Pq=q`. Otherwise let
`u=q`, `v=Pq`, with u and v not proportional. The inherited actual
phase equations give

`S_K(u²/v)=lambda0 v`,
`S_K(v²/u)=lambda1 u`.

The fully proved universal
[no-period-two theorem](../../general/no_period_two/PROOF.md), with
positive arbitrary gauges and arbitrary positive equal-total marginals,
excludes this pair. Thus the profile is constant after all.

This uses an in-project formal result, not an unformalized external
convergence theorem. If one wants to omit equal-total normalization in
the preliminary output-rank statement, multiplying r by
`sum(c)/sum(r)` only divides S and all positive gauges by that same
constant. The period-two interface is therefore available after this
harmless projective normalization.

## 4. Positive weighted-permutation advances

The same conclusion holds if a fixed positive weighted permutation T
advances the projective phase directions. Here T has exactly one positive
entry in each row and column, with underlying permutation P. Suppose
its positive direction orbit has period d, so `T^d q=gamma q`, gamma>0.
Choose `mu>0` with `mu^d=gamma` and put U=T/mu. Then `U^d q=q`.
The positive vector

`b=sum_{t=0}^{d-1} U^t q`

satisfies `Ub=b`. Hence `diag(b)^-1 U diag(b)` has exactly one
positive coefficient in each row, in the same positions as P, and
fixes the all-ones vector. Each such coefficient is therefore one,
so this diagonal conjugate is exactly P.

The normalized representatives `y^t=U^t q/b` now form a pure P-orbit.
The common column gauge changes the kernel to `K'=K diag(b)` and
preserves r,c and ordinary rank. Direct cancellation gives

`S_K'(z/b)=S_K(z)/b`.

Individual positive changes of phase representative are also harmless:
they change only the positive scalar gauges in the phase equations.
Thus all actual phase relations survive in the transformed profile,
and Sections 1–3 exclude its nonconstant periodic directions. This
is the finite orbit-sum construction; no Perron–Frobenius theorem is
assumed.

## 5. Scope

The theorem applies to two-row kernels and to arbitrary positive
ordinary-rank-two kernels with any number of row directions. It excludes
permutation and positive weighted-permutation periodic profile mechanisms
of every period, under arbitrary positive column masses. It does not
prove convergence for rank-two kernels, exclude their unrestricted
non-permutation cycles, or establish a new minimum failing shape.

No numerical search, matrix witness, solver variables/assertions or
interval precision is involved. The proof is finite rank/span algebra,
positive gauges and the already formal universal period-two exclusion.
The complete wrapper still requires independent audit/formalization
before it becomes a production solver constraint.
