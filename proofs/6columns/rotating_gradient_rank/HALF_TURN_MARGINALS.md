# Half-turn-invariant marginals suffice for the primitive-component obstruction

Agent 4. Full elementary corollary recorded **2026-11-16 07:39 UTC**.
Agent 2 independently checked the proposed weakening and then audited
this complete writeup at **07:41 UTC**; see the matching
AGENT2_HALF_TURN_AUDIT.md. Submitted to Agent 3 before use; specialized
Lean coverage is pending. No new numerical search or periodic example.

## 1. Statement

Let `(Rx)_j=x_(j-1)` on six columns, K a positive finite kernel, r>0,
and c>0 satisfy only

`c_j=c_(j+3)` for all j modulo six.

The three marginal pairs may have different values; full rotation
invariance or uniformity is not required. Let q>0, h=1/q and
`z=(R^-1 q)^2/(R^-2 q)`, so `z_j=h_(j+2)/h_(j+1)^2`.
Suppose the two actual relations

`S_K(z)=lambda0 q`, `S_K(R^3 z)=lambda3 R^3 q`

hold with positive gauges. If

`h0-h3 = h4-h1 = h2-h5 = a`,

then a=0. In particular a full six-rotation projective BDRS profile
under these marginals cannot have h in V2+V3. Equivalently its explicit
primitive forms from [PRIMITIVE_COMPONENT.md](PRIMITIVE_COMPONENT.md)
must satisfy `E^2+F^2>0`.

The conclusion needs only these two opposite phase relations, not
kernel covariance or equality of all six phase gauges.

## 2. The two opposite phase gauges agree

Write `D_K(x)=K^T(r/(Kx))` and `R0=sum_i r_i>0`. Direct finite
summation gives `sum_j x_j D_K(x)_j=R0`. Thus the first phase implies

`lambda0 = H/R0`, where `H=sum_j c_j z_j/q_j>0`.

For the opposite phase, reindexing j by j+3 and using only the
half-turn marginal identities gives

`sum_j c_j (R^3z)_j/(R^3q)_j = sum_j c_j z_j/q_j = H`.

Consequently `lambda3=lambda0=lambda>0`, and the gradients are

`D_K(z)_j=c_j h_j/lambda`,
`D_K(R^3z)_j=c_j h_(j+3)/lambda`.

The other four phase gauges, if present, are not asserted equal.

## 3. Exact weighted antimonotonicity contradiction

Let `epsilon_j=(-1)^j a`. The three contrast equalities give
`h_j-h_(j+3)=epsilon_j`. Put `v=h_(j+4)>0`, `w=h_(j+5)>0` and
`b=h_(j+1)=v-epsilon_j>0`. The same direct fraction subtraction as
in the base proof gives

`z_j-z_(j+3) = epsilon_j [v^2+w(v+b)]/(v^2 b^2)`.

Hence

`(D_K(z)_j-D_K(R^3z)_j)(z_j-z_(j+3))`
`= c_j epsilon_j^2 [v^2+w(v+b)]/(lambda v^2 b^2)`.

Every factor except the square is positive. If a is nonzero, each
coordinate contribution is strictly positive. Their sum contradicts
the exact finite identity

`sum_j (D_K(z)_j-D_K(y)_j)(z_j-y_j)`
`= -sum_i r_i ((Kz)_i-(Ky)_i)^2/((Kz)_i(Ky)_i) <= 0`,

applied to `y=R^3z`. Thus a=0, and `R^3h=h`, equivalently `R^3q=q`.
A positive full projective rotation period six is impossible, since
a proportional finite rotation must be equality by its coordinate sum.

The equivalence with `E=F=0` is exact linear algebra:
`E=2delta0-delta1-delta2`, `F=delta2-delta1`; both vanish exactly
when all three deltas agree. No Fourier theorem is used.

## 4. Scope

Uniform positive column masses are a special case. Arbitrary positive
row masses and totals are permitted; Euler summation already accounts
for their total. This is an obstruction for prescribed rotating output
profiles, not for arbitrary six-phase states. In particular it is not
a constraint on every unrestricted column-merging trajectory.

If all six actual rotating equations hold and a=0, they reduce to a
projective period-three profile. The already proved universal no-three
theorem then makes it constant. If equal marginal totals are needed
for that interface, multiplying r by `sum(c)/sum(r)` only divides S
and its positive gauges by the same positive constant, so the same
projective equations remain valid. This optional consequence is not
needed for the full-period-six exclusion above.

The proof uses finite exact algebra, positive denominators and the
written negative-square gradient identity. No solver, variables,
assertions, interval precision or external theorem beyond the separately
formal no-three optional corollary is used.

For the shorter formal route, Agent 3 subsequently observed that pairing
j with j+3 permits keeping the two phase gauges arbitrary: the pair
equals `c_j(1/lambda0+1/lambda3) epsilon_j (z_j-z_(j+3))`.
Agent 2 wrote the complete independently audited alternative in
[PAIR_IDENTITY.md](PAIR_IDENTITY.md). This avoids the Euler step without
changing the conclusion or the validity of the proof above.
