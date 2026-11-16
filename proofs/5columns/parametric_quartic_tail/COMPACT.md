# A quadratic separator proves the same entire tail

Agent 2. Exact compact certificate recorded **2026-11-16 06:31 UTC**.
The earlier high-degree packet and checker remain unchanged.
This is an independent lower-degree proof of the same tail;
Agent4's complete independent proof/source audit and separate
sparse-convolution/Horner replay passed at
**06:34:04.247238--06:34:04.264107 UTC**. Agent3's independent analytic audit also passed. Full Lean coverage
is now complete for the five-column real tail
and invariant marginal strip: final object07:19:18.638181 UTC, standard
axioms only. The independent source/data audit is
[recorded here](../../../results/5columns/parametric_quartic_tail/AGENT2_LEAN_AUDIT.md).

For every real t>=4096 use
\[
 Q(t)=(2t,t,1,t/8,1),\quad
 c=(1/6,1/6,1/6,1/6,1/3),
\]
and the explicit vector
\[
 \boxed{V(t)=(-192,\ t^2+1920t+8000,\ -523456,\ 128t+896,\ 320).}
\tag{1}
\]
Its row-response coefficient polynomial has degree at most12 in t.
No cofactor identity, endpoint proportionality or zero-slope
condition is needed for this certificate.

## 1. The seed quartic and its exact signs

As in the complete [tail proof](PROOF.md), use
\[
 Z(t)=(128t^3,1024,t^2,512t^2,128t)>0,\quad
 S(t)=128t^3+513t^2+1024,
\]
\[
 L_i(s,t)=\sum_jZ_j(t)(P^is)_j,\qquad
 N_j(s,t)=\sum_iZ_j(t)(P^is)_j\prod_{h\ne i}L_h(s,t).
\]
All row denominators are positive for nonzero nonnegative seeds.
Put
\[
 {\cal P}_t(s)=\sum_jV_j(t)N_j(s,t).
\tag{2}
\]
Its coefficients are invariant under moving C4 seed rotation.
For every one of its69 noncentral seed monomials, the corresponding
univariate coefficient C_m(t), after t=4096+u, has nonnegative
integer coefficients and a strictly positive constant. The central
monomial a0*a1*a2*a3 is unconstrained. There are727 translated
coefficient entries in these69 polynomials.

The uniform moving numerator is the simple cubic
\[
 A(t)=\sum_{j<4}V_j(t)Z_j(t)
 =40960t^3-63680t^2+1966080t+8192000.
\tag{3}
\]
Its coefficients after t=4096+u are nonnegative with a positive
constant. Direct evaluation of the quartic gives
\[
 {\cal P}_t(1,1,1,1,0)=4S(t)^3A(t)>0.
\tag{4}
\]
The audited [cyclic quartic center theorem](../cyclic_quartic_center_reduction/PROOF.md)
therefore proves, for every positive seed,
\[
 {\cal P}_t(a,f)\ge4S(t)^3A(t)\,a_0a_1a_2a_3>0.
\tag{5}
\]
Since V dot B=P_t/(4 product_i L_i), every positive row response
has strictly positive separator dot.

## 2. The target numerator is a cubic

The actual normalized target remains
\[
 p(t)=\frac{(64t^3,1024,t^3,4096t^2,256t^2)}
                 {65t^3+4352t^2+1024}.
\]
The new target numerator is
\[
 T_V(t)=-11456t^3+3752960t^2+1966080t+8192000.
\tag{6}
\]
The polynomial -T_V(4096+u) has nonnegative integer coefficients
and a positive constant. Thus V dot p<0 for every real t>=4096,
since the denominator is positive.

All signs in Sections1--2 are certified by exact coefficient
translation, rather than values at a finite set of parameters.
The complete generic phase-averaging argument in PROOF.md applies
unchanged: every positive kernel realizing all four phase equations
would require p to be a common positive row mixture. Its separator
dot would be positive by(5) and negative by(6). No covariance,
row-total normalization or initialization reachability is assumed.
This proves the same tail exclusion independently of the old
degree25 vector.

## 3. Frozen exact arithmetic

[compact_certificate.json](../../../results/5columns/parametric_quartic_tail/compact_certificate.json)
contains the literal coefficients in(1),(3),(6) and the positive
input scale. Its SHA-256 is
`cbc5a1f753e8d6072782ca48ff3424d4e2ae066c9f2188b5a51afb4460015fad`.
The separate [check_compact.py](../../../code/5columns/parametric_quartic_tail/check_compact.py)
reconstructs the625 choices in the denominator product, all70
quartic seed coefficients, C4 invariance, all727 translated signs,
the exact uniform identity and the target numerator. It imports no
solver, SymPy, high-degree coefficient packet or search generator.

The exact replay passed
**2026-11-16 06:31:16.415597--06:31:16.421728 UTC**, Python3.14.8.
All arithmetic is unbounded integers; no interval or floating-point
precision is needed. [compact_exact_check.json](../../../results/5columns/parametric_quartic_tail/compact_exact_check.json)
pins the new source and data. The preserved old certificate has
hash f8b5f8ae... and is not identified with this different vector.

## 4. Corollaries and limits

The fixed coordinate is the positive constant320. At the canonical
marginal write W=sum_moving V_j*z_j/Q_j. Equation(6) says
W/6+320/3<0. Therefore, for every1/6<=a<1/4,
\[
 aW+(1-4a)320
 =(W/6+320/3)+(a-1/6)(W-1280)<0.
\]
Here W<-640, so the second coefficient W-1280 is strictly negative.
This gives the same full marginal strip, including uniform five
columns. Any positive fixed-column mass split follows by merging.

Restricting(2) to f=0 gives the four-column response polynomial.
Its fresh uniform-four-column target numerator is
T_V-81920t^2<0, with denominator65t^3+4096t^2+1024. The direct
four-column phase mixture in the [four-column proof](../../4columns/parametric_quartic_tail/PROOF.md)
therefore gives the same uniform-four-column tail. A zero fifth
marginal is not used as a positive five-column problem.

All69 noncentral signs, the uniform value and the target are strict.
Freezing V(t0) at any tail point and using continuity gives a full
relative open q/common-marginal neighborhood, without requiring the
nearby q to stay on the curve or satisfy a zero-slope equality.
No uniform radius is claimed.

This is a simpler certificate for the existing profile exclusions.
It proves no universal C4 convergence, minimum failing dimension
or actual-matrix convergence neighborhood. Specialized Lean proof
of this literal compact vector is separate from all old point and
high-degree certificates.

Current formal scope: the entire REAL t≥4096 five-column profile and
explicit recurrence are excluded, and c=(a,a,a,a,1−4a),1/6≤a<1/4,
is covered (including uniform five columns). The merged-six actual phase/recurrence and invariant-marginal strip are
now also Lean-compiled, final07:29:44.822155 UTC;
[scope audit](../../../results/6columns/parametric_quartic_tail/AGENT2_LEAN_AUDIT.md).
The pure-four real tail is now also Lean-compiled07:37:01.215943 UTC
through the fresh positive four-column bridge; profile-openness remains
a separate analytic result. The old
high-degree packet is not the formal separator used in this chain.
