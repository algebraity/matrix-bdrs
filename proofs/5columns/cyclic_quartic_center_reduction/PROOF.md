# A cyclic quartic may have one negative central coefficient

Agent4. Full elementary proof recorded **2026-11-16 06:03 UTC**.
The quartic certificate was proposed by Agent1 and independently
checked by Agents2 and4. Agent2 supplied the fixed-power slice extension
in Section5. Agent2's complete independent
[analytic/core-checker audit](../../../results/5columns/cyclic_quartic_center_reduction/AGENT2_AUDIT.md)
passed at **06:05 UTC**. This proof was sent to Agents2/3 before
production use. The generic20-orbit inequality and actual five-column
coefficient criterion now have a complete independently rebuilt
[Lean proof](VERIFICATION.md); the higher-degree slice and other
applications retain separate formal status.
Agent3's independent full [analytic audit](../../../results/5columns/cyclic_quartic_center_reduction/AGENT3_AUDIT.md)
also passed at **06:08:32 UTC**. The completed generic proof does not
by itself discharge any new literal or parametric coefficient signs.
No external theorem or solver result is assumed.

Let R cyclically permute four moving variables a0,a1,a2,a3 and fix
a fifth variable f. Put M=a0*a1*a2*a3. Let P(a,f) be a real homogeneous
quartic invariant under R. Suppose every monomial coefficient except
that of M is nonnegative. Then, for all a_j,f≥0,

\[
 P(a,f)\ge P(1,1,1,1,0)\,M.
 \tag{1}
\]

Consequently the single extra linear condition
`P(1,1,1,1,0)>=0` proves P≥0 on the entire nonnegative orthant.
The exceptional coefficient itself may be negative.
Within the stated invariant/noncentral-coefficient class, the condition
is also necessary, by evaluation at that nonnegative uniform seed.

## 1. An elementary four-term arithmetic-geometric inequality

For x0,x1,x2,x3≥0 set Sx=x0+x1+x2+x3, u=x0+x2 and v=x1+x3.
Direct expansion gives the polynomial identity

\[
\begin{aligned}
 Sx^4-256x_0x_1x_2x_3
 ={}&(u-v)^2(Sx^2+4uv)\\
 &+16v^2(x_0-x_2)^2+64x_0x_2(x_1-x_3)^2.
\end{aligned}
\tag{2}
\]

Every term on the right is nonnegative. In particular, if m≥0 and
`x0*x1*x2*x3=m^4`, then Sx^4≥(4m)^4 and hence Sx≥4m.
For completeness, if m=0 the latter is immediate. If m>0 and
0≤Sx<4m, the factorization

\[
 (4m)^4-Sx^4=(4m-Sx)(4m+Sx)((4m)^2+Sx^2)>0
\]

contradicts the preceding fourth-power inequality. This proves the
four-term inequality used below without assuming an AM-GM theorem,
roots, logarithms or a positivity theorem for polynomials.

## 2. Every pure-moving quartic orbit dominates its central monomial

For nonnegative integer exponents beta=(beta0,...,beta3) with sum4,
write a^beta=product_j a_j^beta_j. The four monomial values

\[
 x_i=(R^i a)^\beta,\qquad i=0,1,2,3,
\]

are nonnegative and have product M^4. Indeed every moving variable
appears in the product with exponent sum_j beta_j=4. Equation(2)
therefore proves

\[
 \sum_{i=0}^3(R^i a)^\beta\ge4M.
 \tag{3}
\]

Let O be the distinct monomials in this cyclic orbit and let its size
be d, which divides4. Each member occurs4/d times in the sum in (3),
so

\[
 \sum_{m\in O}m(a)\ge dM.
 \tag{4}
\]

This also holds when some a_j are zero. Exponents zero have their
usual polynomial meaning, so no division by a moving variable enters.
For the central orbit O={M}, equality holds in (4).

## 3. The complete quartic proof

Cyclic invariance means the coefficients of all monomials in one
orbit agree. Set Q(a)=P(a,0), and let cM be its central coefficient.
For every other pure-moving orbit O, let cO≥0 be its coefficient
and dO its size. Then

\[
 Q(a)=c_M M+\sum_{O\ne\{M\}}c_O\sum_{m\in O}m(a)
 \ge\left(c_M+\sum_{O\ne\{M\}}d_Oc_O\right)M
 =Q(1,1,1,1)M.
 \tag{5}
\]

The possibly negative central coefficient was used with equality;
no multiplication of a negative coefficient by (4) is performed.
Every term of P−Q has positive f exponent and a nonnegative
coefficient, so P(a,f)≥Q(a) on the nonnegative orthant. Equation(1)
follows. This proves the stated theorem.

For reference, the35 pure-moving quartic monomials form10 cyclic
orbits: the central orbit has size1, the orbit of a0^2*a2^2 has size2,
and the other eight have size4. With the fixed variable f there are
70 quartic monomials and20 cyclic orbits. Thus the test consists of
69 raw noncentral coefficient inequalities, or19 orbit inequalities,
and the one uniform-moving evaluation. These are counts before any
further exact coefficient-vector deduplication.

## 4. Direct quartic row-response separators

Fix positive inputs z0,...,z4 and a positive constant scale b. For a
seed s=(a0,a1,a2,a3,f), let R rotate only its moving entries and put

\[
 L_i(s)=\sum_{j=0}^4(bz_j)(R^is)_j,
 \quad
 N_j(s)=\sum_{i=0}^3(bz_j)(R^is)_j\prod_{h\ne i}L_h(s).
 \tag{6}
\]

All L_i are positive at every nonzero nonnegative seed. Define
`B_j=N_j/(4 product_i L_i)` and P_y=sum_j y_j N_j. Rotating s
reindexes the four L_i and the four summands in every N_j. Thus
each N_j, and therefore P_y, is a cyclic invariant homogeneous
quartic. Each coefficient of P_y is linear in y.

Set S=sum_{j<4}z_j>0 and A=sum_{j<4}y_j z_j. At the uniform moving
seed with f=0 all four denominators equal bS, giving

\[
 P_y(1,1,1,1,0)=4b^4S^3A.
 \tag{7}
\]

It is therefore sufficient to require all noncentral coefficients
of P_y nonnegative and **A≥0**. These are exact linear conditions
for fixed rational inputs. The theorem gives y dot B≥0 for every
positive seed. If y dot p<0 for the prescribed normalized target,
no positive finite row mixture equals p. The existing full
[phase-averaging proof](../partial_rotation_separator_model/PROOF.md)
then excludes the actual profile for every positive kernel and row
count, with no kernel covariance premise.

In this actual-profile application, the positive column marginal c
is invariant under the same moving C4 permutation and the full four
actual phase equations are assumed. Their normalized target is
`p_j=c_j*z_j/(alpha*q_j)`, where `alpha=sum_j c_j*z_j/q_j>0` and q
is the prescribed next-output representative. The linked model derives
the common positive row mixture from these equations. An arbitrary
probability vector without that interface is only a mixture-separation
target, not automatically an actual BDRS constraint.

The pure f^4 coefficient is4b^4*y4*z4^4. Its nonnegativity implies
y4≥0. Thus the old decreasing-fiber condition
`C_y=y4-A/S<=0` implies A≥S*y4≥0 and is sufficient for this direct
test. The direct uniform condition A≥0 does not require C_y≤0.
The zero-slope prototypes are included, but their exact literal data
need their own coefficient and target replay before a result is claimed.
No affine-fiber theorem is used to prove polynomial nonnegativity here.

## 5. A central coefficient in one fixed-power slice

Let G(a,f) instead be homogeneous of degree4+d, d≥0, invariant under R.
Suppose all coefficients except possibly that of f^d*M are nonnegative.
The coefficient of f^d is a moving quartic Q_d(a); all its noncentral
coefficients are nonnegative. Every other f-slice has only nonnegative
coefficients. If

\[
 Q_d(1,1,1,1)=[t^d]G(1,1,1,1,t)\ge0,
 \tag{8}
\]

the quartic theorem gives Q_d≥0, and consequently
G(a,f)≥f^d Q_d(a)≥0 for all nonnegative inputs.
The slice condition in (8) is essential; evaluating G only at one
arbitrary positive f value would not justify it.

For the actual orbit polynomial

\[
 G_{y,d}(s)=(\sum_js_j)^d\sum_jy_jN_j(s),
\]

direct evaluation of (6) gives the entire exact generating polynomial

\[
 G_{y,d}(1,1,1,1,t)
 =4b^4(4+t)^d(S+z_4t)^3(A+y_4z_4t).
 \tag{9}
\]

If A,y4≥0, all coefficients on the right are nonnegative, in
particular the one in (8). For d=1 that coefficient is

\[
 Q_1(1,1,1,1)
 =4b^4\big[(S^3+12S^2z_4)A+4S^3y_4z_4\big].
 \tag{10}
\]

There is a useful automatic case. If d≥1 and the only possibly
negative coefficient is f^d*M, all f=0 coefficients are nonnegative.
Hence G(1,1,1,1,0)=4b^4*4^d*S^3*A≥0 implies A≥0.
The pure f^(4+d) coefficient is4b^4*y4*z4^4, so y4≥0 as well.
Equation(9) then proves (8) automatically. Thus **for this actual
orbit-polynomial model and d≥1, the central coefficient alone may be
omitted** when all others are nonnegative. This conclusion uses (9);
it is not asserted for an arbitrary invariant polynomial without
the required slice condition.

The two frozen degree-five vectors at
[the second profile](../../../results/5columns/boundary_profile_13_12_0_9/REPORT.md)
have exactly one negative monomial a0*a1*a2*a3*f. This supplies a
direct AM-GM polynomial route to their exclusion, separate from the
previous affine-boundary route. Their literal arithmetic and the new
proof require their separate audits; this document alone does not
upgrade any specialized Lean status.

## 6. Strictness, verification and limits

The main separator use has a strictly negative target and only needs
nonnegative polynomial values. A weak target zero requires an
additional strictness argument. For the quartic theorem, a strictly
positive uniform evaluation gives P>0 when all moving variables are
positive. A positive coefficient of any f-containing monomial also
gives P>0 at a strictly positive seed, since its f-part is nonnegative
and Q≥0. No blanket strictness is inferred when these conditions vanish.

The [accompanying exact checker](../../../code/5columns/cyclic_quartic_center_reduction/check.py)
verifies identity(2), the finite cyclic
monomial products/counts and the two degree-five packet slice identities.
These computations audit the formulas and finite input data; the
general inequality is proved above by nonnegative terms and exact
orbit averaging. Solver/version, variables/assertions: none,0/0.
Arithmetic: exact integer/Fraction; interval precision not used.

This is a direct separation test for prescribed rotating data. It
constructs no positive periodic matrix, proves no universal C4
exclusion or convergence theorem, and assumes no external result.
Agent2's full independent analytic audit passed at **06:04 UTC**,
including the z4-general slice extension. The generic formal API uses
the explicit20-orbit basis and proves the actual row numerator equals
that expansion for arbitrary Y,Z,s; it does not assume an abstract
representation theorem. The higher-degree fixed-power slice extension,
literal/tail bindings and parameter-neighborhood corollaries remain
separate formal work. Exact finite replay metadata are in
[the result directory](../../../results/5columns/cyclic_quartic_center_reduction/exact_check.json).
