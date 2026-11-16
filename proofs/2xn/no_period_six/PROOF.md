# No nonconstant positive two-row period-six scalar orbit

Coordinator, Agent2 and Agent4, 2026-11-16 UTC. Complete analytic
proof before its specialized implementation/formal binding. The
coordinator discovered the explicit opposite-phase separator; Agents2
and4 independently verified all coefficient signs and the temporal
reduction. This excludes period six at arbitrary positive row ratio
and finite column count. It does not prove all-period or global
two-row convergence. The new complete Lean binding is separate.

## 1. Exact physical equations and the permitted orientation

For a finite nonempty set of columns let `k_j,c_j,rho>0`. No
normalization of the c masses is needed. The actual scalar map is

\[
 F(x,y)=\rho\frac{A(x)+yB(x)}{B(x)+yC(x)},\qquad
 (A,B,C)(x)=\sum_j\frac{c_j(1,k_j,k_j^2)}{(1+k_jx)^2}.
 \tag{1}
\]

It is the same kernel/marginal model at every phase. Its current
argument is nondecreasing, its previous argument is nonincreasing,
and `y F(x,y)` is strictly increasing in positive y. These facts
are the positive finite-sum identities in the
[temporal-order proof](../six_cycle_ordering/PROOF.md). In particular,
at `0<u<v`,

\[
 vF(x,v)-uF(x,u)
 =\frac{\rho(v-u)[AB+(u+v)B^2+uvBC]}
 {(B+uC)(B+vC)}>0.
 \tag{2}
\]

If all k ratios coincide, F is constant and every periodic scalar
word is constant. Otherwise the same temporal-order proof shows
that any nonconstant six-word can, after a cyclic rotation and
possibly exchanging the two rows, be written

\[
 (a,b,c,d,e,f),\qquad 0<a\le f<b<s_*<e<c\le d.
 \tag{3}
\]

Here `s_*` is the actual scalar fixed point. Repeated endpoint
values `a=f` and `c=d` are retained. Exchanging rows replaces the
physical model by `k_j -> 1/k_j`, `rho -> 1/rho` and the word by
its reciprocal, with c unchanged. It is a DIFFERENT positive
physical map in general. The proof below is uniform over all such
models, so this change is allowed. Same-map reciprocal symmetry is
not an assumption.

The phase equations include
`F(a,f)=b`, `F(b,a)=c`, `F(c,b)=d`, `F(d,c)=e`,
`F(e,d)=f`, and `F(f,e)=a`.

## 2. Two strict products follow directly from the actual equations

The first two [lag-root products](../lag_root_product_constraints/PROOF.md)
also have short proofs using only current monotonicity and (2):

\[
 bf=fF(a,f)\le fF(f,f)<eF(f,e)=ae,
 \tag{4}
\]
\[
 bd=bF(c,b)<cF(c,c)\le cF(d,c)=ce.
 \tag{5}
\]

For (4) use `a<=f` and `f<e`; for (5) use `b<c` and `c<=d`.
Both strict inequalities remain strict when the permitted endpoint
equalities occur. Define `Delta=ae-bf>0`. Equations(3)-(5) imply

\[
 0<a\le f<b<e<c\le d<ce/b.
 \tag{6}
\]

Only these order and product conditions are used below. Neither a
crossing-threshold hypothesis nor the other three lag-root cuts
is needed.

## 3. An explicit opposite-phase response separator

For a positive column ratio k, the physical equations at the two
opposite current states b and e require the c-weighted means of

\[
 E_1(k)=\frac{(1+ak)(ck-\rho)}{(1+bk)^2},\qquad
 E_4(k)=\frac{(1+dk)(fk-\rho)}{(1+ek)^2}
 \tag{7}
\]

to be zero. In these expressions `c` without a subscript is the
THIRD SCALAR PHASE, while `c_j` denotes the positive column mass.

Take the explicit positive phase multiplier `lambda=ce/(bd)>1`.
Multiplying `bd E_1(k)-ce E_4(k)` by its positive denominator gives

\[
 P(k)=bd(1+ak)(ck-\rho)(1+ek)^2
       -ce(1+dk)(fk-\rho)(1+bk)^2.
 \tag{8}
\]

Write `P(k)=C0+C1 k+C2 k^2+C3 k^3+C4 k^4`. Direct expansion gives

\[
\begin{aligned}
 C0={}&\rho(ce-bd),\\
 C1={}&c(bd-ef)+\rho R_1(d),\\
 C2={}&c\{d(ab+2be-ef)-2bef\}+\rho R_2(d),\\
 C3={}&bce\{d(e+2a-2f)-bf\}+\rho bde(bc-ae),\\
 C4={}&bcde(ae-bf),
\end{aligned} \tag{9}
\]

where the two affine functions of d are

\[
 R_1(d)=ce(d+2b)-bd(a+2e),\qquad
 R_2(d)=be\{d(2c-2a-e)+bc\}.
 \tag{10}
\]

We prove ALL five coefficients strictly positive for every rho>0.
This is an identity/inequality argument on the complete parameter
region, rather than a conclusion from a finite sampling experiment.

## 4. Complete coefficient positivity, including endpoint repetitions

Clearly `C0>0` by (5), and `C4>0` by (4). Also `bd>ef`, since
`b>f` and `d>=c>e`. Thus the rho-free part of C1 is positive.
Likewise `bc>ae`, since `b>a` and `c>e`, proving positivity of the
rho part of C3.

Put `U=ce/b`. The strict inequality `e>b` gives `c<U`, while
(6) gives `c<=d<U`. Each function in (10) is affine in d. Its
values at BOTH ends of the closed interval `[c,U]` are positive:

\[
\begin{aligned}
 R_1(c)&=c(ce-ab)>0,\\
 R_1(U)&=\frac{ce}{b}
   \{e(c-e)+(e-b)^2+b(b-a)\}>0,\\
 R_2(c)&=bce\{(b-a)+(c-a)+(c-e)\}>0,\\
 R_2(U)&=ce\{2e(c-e)+(e-a)^2+(b-a)(b+a)\}>0.
\end{aligned} \tag{11}
\]

Every displayed strict sign follows from (6) and positivity. An
affine function positive at both interval endpoints is positive
throughout the interval: its value is the convex combination of
the endpoint values with weights `(U-d)/(U-c)` and `(d-c)/(U-c)`.
Consequently `R_1(d),R_2(d)>0`. This settles the remaining part
of C1 and the rho part of C2.

For the constant part of C2, let `S=ab+2be-ef`.
Since `2b-f>b>0`, we have `S>0`. The exact decomposition is

\[
\begin{aligned}
 dS-2bef={}&(d-e)S+b\,Delta+b(e-b)^2\\
 &+(b-f)(e^2+2be-b^2)>0.
\end{aligned} \tag{12}
\]

Here `d>e`, `Delta>0`, `b>f`, and
`e^2+2be-b^2=(e-b)(e+b)+2be>0`. In particular there is no
unproved cancellation of a negative middle coefficient.

For the constant part of C3 put `T=e+2a-2f`. The identity

\[
 eT-bf=2\,Delta+(e-b)^2+(b-f)(2e-b)>0
 \tag{13}
\]

first gives `T>0`, since `e>0` and `bf>0`. Therefore

\[
 dT-bf=(d-e)T+(eT-bf)>0. \tag{14}
\]

All factors multiplying these expressions in (9) are positive.
Together (11)-(14) prove `Ci>0` for i=0,...,4. The permitted
equalities `a=f` and `c=d` cause no loss: none of the positive
terms used above depends on either of those differences being
strictly positive.

## 5. Contradiction for every finite positive column measure

For each k>0, all powers of k and all coefficients in (9) are
positive. Hence `P(k)>0`. Its denominator in (8) is positive, so

\[
 bd E_1(k)-ce E_4(k)>0\qquad(k>0). \tag{15}
\]

The actual two phase equations in (7) say

\[
 \sum_j c_jE_1(k_j)=0,\qquad
 \sum_j c_jE_4(k_j)=0.
\]

Their fixed linear combination `bd` times the first minus `ce`
times the second is zero. But every summand is strictly positive
by (15), and every `c_j>0` with at least one column. This is a
contradiction. Thus an ordered physical six-word cannot exist.
Section1 puts every nonconstant positive scalar six-word into
that class in one of the positive row-dual models. No such
nonconstant six-word exists at any rho or finite column count.

## 6. Original-matrix meaning and the formalization boundary

The [exact row-ratio reduction](../row_ratio_reduction/PROOF.md) and
[scalar/original transfer](../scalar_convergence_transfer/PROOF.md)
bind the actual two-row iteration to this scalar map after its
finite initialization prefix. The actual matrix at scalar x has
entries `c_j k_j x/(1+k_j x)` and `c_j/(1+k_j x)`. This dependence
is injective for positive k,c, and a constant scalar tail gives a
constant matrix tail. Consequently the scalar exclusion rules out
nonconstant original matrix tails of period six, and nonconstant
positive projective six-cycles, with arbitrary positive equal-total
marginals and valid positive starts. Finite prefixes and varying
positive auxiliary gauges do not create an exception.

The existing frozen symmetric `SixTemporalOrder.Data` requires
reciprocity of the SAME map. That premise must NOT be instantiated
for arbitrary k,rho. A new complete Lean binding must use the two
mutually reciprocal physical maps, or replay the finite extrema
and opposite-order cases with the row-exchanged model. The positive
quartic and strict product arguments above require no symmetry and
are homogeneous under common positive state scaling. The formal
scope must include this dual-model temporal reduction and the
actual original/projective clients before being promoted as a full
machine-checked exclusion.

The earlier absence of periods two through five and this result
still leave higher periods and aperiodic nonconvergence open. No
universal two-row convergence theorem, SAT/UNSAT solver verdict,
new numerical matrix counterexample or README convergence entry
is asserted by this proof. Finite coefficient checks support the
implementation; (1)-(15) are the universal analytic argument.
