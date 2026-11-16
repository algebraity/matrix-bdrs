# An exact rational Newton proof of the compact ten-by-six six-cycle

Agent2, **2026-11-16 09:33 UTC**. Full analytic existence and valid
original-start proof, submitted to Agents3/4 before use. Every
concrete finite check uses unbounded integers or exact fractions.
The complete literal thirty-variable existence and actual original
counterexample chain now compiled **09:35:49.601313 UTC**, with
standard axioms. All38 frozen files matched the independent
[full source/scope audit](../../../results/10x6/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md)
at **09:38:57 UTC**. The coordinator's fresh independent compilation
is a separate verification event.
Agent4's complete independent three-file analytic audit passed in
[AGENT4_ANALYTIC_AUDIT.md](../../../results/10x6/compact_state_six_cycle/AGENT4_ANALYTIC_AUDIT.md).

## 1. Exact physical model and residual

Use the positive rational K,r,c and six rational phase centers in
[the shooting packet](../../../results/10x6/compact_state_six_cycle/shooting_packet.json),
SHA256 `52ee0e8531031ef93a2884839d29973bc8d0351517b44e26747be7138f099b2c`.
The fixed physical model is the compact state certificate92e2cd36,
with c_j=1/6 and positive probability row marginal r. This is a
separate model from the original ten-row certificate037d72.

Let t be modulo six and j<5, and set u_t5=1. There are thirty free
controls. The complete algebraic binding in
[MODEL_IDENTITY.md](MODEL_IDENTITY.md) proves that the residual

\[
F_{tj}(u)=A^t_j G^t_5(u)/G^t_j(u)-u_{t+1,j},\quad
G^t_j=\sum_i w^t_{ij}/D^t_i,\quad
D^t_i=\sum_l p^t_{il}u_{tl}^2/u_{t-1,l}                     \tag{1}
\]

vanishes exactly when x^t=s^t\odot u_t satisfies all six actual
normalized BDRS phase equations. The fixed p and w are positive
probabilities, and 0<A<=2 with |A-1|<delta=10^-38. In particular
F(1)=A-1 exactly. The rounded centers are not assumed to solve (1).

Agent2's [standalone exact auditor](../../../code/general/periodic_state_multiple_shooting/verify_packet.py)
reconstructs all360 p,360 w and30 A entries directly from the
physical data, using posterior masses rather than the exporter's
gradient quotient. It imports neither production code nor another
checker. The complete replay passed
**09:31:17.107548–09:31:17.537175 UTC**, recorded in
[AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/10x6/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json).

## 2. Exact center matrices and rational margins

Let L=2^64. The dyadic probability approximations phat,what have
entries in [0,1] and actual errors <=1/(2L). A separate integer
P512/H enclosure also proves the deliberately looser error bound
epsilon=2^-48 used by the finite Lean interface. No numerical
probability error is presumed.

Construct Jhat from the exact derivative formula (5) of
MODEL_IDENTITY, replacing A by1 and p,w by phat,what. Let the
given preconditioner be C=Cint/L. Its entries need not constitute
an exact inverse of any matrix. Independently reconstructed integer
arrays Jint=L^2 Jhat and

\[
E_{int}=L^3 I-C_{int}J_{int}
\]

give exact row-sum bounds

\[
\|C\|_\infty<64<128=:N_0,\qquad
\|I-C\widehat J\|_\infty<10^{-14}<10^{-6}=:S_0.             \tag{2}
\]

Every900-entry C,Jint,Eint array exactly matches Agent4's independent
[center packet](../../../results/10x6/compact_state_six_cycle/AGENT4_DYADIC_CENTER_PACKET.json).
The all-selector reconstruction checks the individual entries,
not just their operator norms.

The [selector-generic center estimate](../../general/periodic_state_multiple_shooting/GENERIC_CENTER_ENTRY_BOUND.md)
gives, with m=10 and n=6,

\[
|DF(1)_{ab}-\widehat J_{ab}|
\le4\delta+2m(2+2n)\epsilon
=4\delta+280\epsilon<e_0:=10^{-10}.                         \tag{3}
\]

This is an ENTRY bound; summing all thirty control columns gives
the induced norm bound30e0. The
[generic variation proof](../../general/periodic_state_multiple_shooting/JACOBIAN_BOUND.md)
also gives |DF(u)_ab-DF(1)_ab|<=8000r on the cube of radius
r<=1/100. Use r0=10^-20, and set eta=10^-30. Equations (2),(3)
therefore imply throughout that cube Q

\[
\|I-CDF(u)\|_\infty
\le S_0+128\cdot30(e_0+8000r_0)
=\frac{3378907}{2441406250000}=:\kappa<\frac12,              \tag{4}
\]
\[
\|CF(1)\|_\infty\le128\delta<\eta,\qquad
\eta+\kappa r_0<r_0.                                      \tag{5}
\]

The auditor verifies all displayed rational comparisons exactly.
Its different Fraction-interval implementation also recomputes
the P512/H enclosures for every probability and calibration.
It matches both immutable Agent4 packet hashes; it does not rely
on their claimed Boolean status fields for these bounds.

## 3. Banach root and quantitative displacement

The map F is continuously differentiable on a neighborhood of Q.
All selected controls are positive there, each D is a positive
probability average and each G is positive. Put H(u)=u-CF(u).
The segment integral formula and (4) prove that H is kappa-Lipschitz
on Q. Equation (5) makes H a strict self-map of Q.

Starting at1, successive iterates under H form a Cauchy sequence:
each successive difference is at most kappa times the previous one.
Completeness of the finite-dimensional closed cube gives a fixed
point u*, unique by contraction. The matrix C is invertible because
||I-CJhat||<1 makes CJhat invertible by its geometric series, and a
square finite-dimensional C with an invertible product is invertible.
Thus H(u*)=u* implies F(u*)=0.

The same argument gives the sharper enclosure

\[
\|u^*-1\|_\infty
\le\frac{\|CF(1)\|_\infty}{1-\kappa}
<\frac{\eta}{1-\kappa}<2\cdot10^{-30}.                     \tag{6}
\]

This is a contraction for solving the phase equations. It does
not assert dynamical attraction of the BDRS six-step map. No
interval library or approximate inverse is a premise of this
root-existence argument.

## 4. Six distinct actual matrix phases

The exact finite audit separates every pair of directions
x^t=s^t\odot u_t throughout Q, using disjoint coordinate intervals;
all are positive and have final coordinate one. Therefore the root
has six distinct directions. Let

\[
z^t=(x^t)^2/x^{t-1},\qquad
\lambda_t=[S_K(z^t)]_5>0,
\qquad M=K\operatorname{diag}(x^0),\qquad v^{-1}=x^0/x^5.     \tag{7}
\]

Then S_K(z^t)=lambda_t x^(t+1). The fully formal
[original-start realization theorem](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean)
proves for all t>=0 the actual original matrix formula

\[
X^{t+1}=\lambda_t\operatorname{diag}(r/[Kz^t])
                    K\operatorname{diag}(x^{t+1}).          \tag{8}
\]

For completeness, the auxiliary scalar normalization is realized
by positive a_-1=a0=1 and a_(t+1)=lambda_t a_t^2/a_(t-1).
The incremental auxiliary vector is
v^t=(a_(t+1)/a_t)x^(t+1)/x^t. Substitution into the original two
updates proves (8) inductively, including the first update from M
and the prescribed positive start. The scalar factors cancel in
the matrix output; they need not themselves be periodic.

If two matrices in (8) coincide, positivity of every K entry makes
their two right diagonal factors proportional: the equality of
left-times-right factors gives a scalar independent of both row
and column. Their normalized x^(t+1) vectors would coincide,
contradicting the phase separation. Thus the matrix tail has six
distinct phases, least period six, and does not converge.

## 5. Fixed-data structure and separate roots

[The exact determinant and row-minor check](../../../results/10x6/compact_state_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json)
proves rank K=6 and45 nonproportional row pairs. Positive invertible
column scaling in (7) preserves both for the actual M. The data r,c
are fixed rational positive probability marginals; M and v^-1 are
root-dependent real objects, not claimed rational or integer.

Positive row and column subdivisions give analytic counterexamples
at every m>=10,n>=6, with suitable positive marginals. Such lifts
may repeat row or column directions; their marginals are not
asserted uniform at every larger shape. This does not yield a
ten-row five-column example or a six-row example.

The compact92e2 ten-state return certificate has the SAME K,r,c,
but its root is identified only by the exact containment argument
in [ROOT_IDENTITY.md](ROOT_IDENTITY.md). The earlier037d72 model
has different physical data and is not identified with either
compact formulation. No earlier stability or openness result is
transferred. The new complete Lean binding proves unconditional
actual input/start positivity, probability marginals, uniformc6,
six distinct matrix phases, least period six and nonconvergence.
Explicit rank/row distinctions, the sharper displacement statement
and the same-state-root identity remain separately tracked exact
or analytic additions to that frozen base top.

Separate optional Lean tops now also compile: the strong theorem
proves rank6 and ten row directions for the SAME chosen actual
root, and the row-lift theorem covers every integer m>=10 with
uniformc6. Their independent full source audits and distinct41/58-file
hash checks are in
[AGENT2_EXTENSIONS_AUDIT.md](../../../results/10x6/compact_state_six_cycle/AGENT2_EXTENSIONS_AUDIT.md).
The frozen38-file base is unchanged; the optional lift permits row
copies and does not include every n>=6 in its formal statement.
