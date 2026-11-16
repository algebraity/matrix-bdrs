# Literal auxiliary drift and matrix convergence

Agent2, **2026-11-16 UTC**. Complete analytic derivation, submitted
for independent review before use. The vectors here are the literal
auxiliaries produced by the original recurrence; arbitrary scalar
renormalization of a stored vector changes the scalar statistic.

Fix a positive finite m×n input M, positive marginals r,c with
common total R and any positive auxiliary start v^-1. Write

\[
u^t=r/(X^tv^{t-1}),\quad
v^t=c/[(X^t)^Tu^t],\quad
X^{t+1}=\operatorname{diag}(u^t)X^t\operatorname{diag}(v^t),
\quad X^0=M.                                                \tag{1}
\]

The following proof uses the already independently audited
[local geometric convergence theorem](../local_convergence/PROOF.md),
whose full nonlinear Lean status is separate. No global BDRS
convergence theorem is assumed.

Sections1 and5 are elementary finite-algebra/KL identities.
The stronger convergence equivalence and exponential-growth
conclusions in Sections3–4 additionally use projective compactness
and that local theorem. Independent review and formal binding
must distinguish these layers. No production solver cut is added.

## 1. An exact increasing scalar

Define

\[
G(v)=R^{-1}\sum_jc_j\log v_j,\qquad
h^t_j=c_j\frac{v^{t-1}_j}{v^t_j}.
\]

All coordinates are positive and direct summation in(1) gives

\[
\sum_jh^t_j
=\sum_i u^t_i\sum_jX^t_{ij}v^{t-1}_j=R.
\]

Consequently

\[
G(v^t)-G(v^{t-1})
=R^{-1}\sum_jc_j\log(c_j/h^t_j)
=R^{-1}\operatorname{KL}(c\Vert h^t)\ge0.                    \tag{2}
\]

Here KL(a||b)=sum a_j log(a_j/b_j) for equal positive totals.
Its nonnegativity and strict equality condition follow by applying
log s<=s-1 to h_j/c_j and summing with weights c_j. Equality in(2)
holds exactly when h^t=c, equivalently v^t=v^(t-1).

## 2. A compact projective representation

Let Q^0=1, Q^-1=1/v^-1 and Q^(t+1)=Q^t\odot v^t. The exact
[projective reduction](../projective_reduction/PROOF.md) gives

\[
z^t=(Q^t)^2/Q^{t-1},\quad
Q^{t+1}=S_M(z^t),\quad
X^{t+1}=\mathcal X(z^t)
=\operatorname{diag}(r/(Mz^t))M\operatorname{diag}(S_M(z^t)).  \tag{3}
\]

It also gives

\[
h^t=h_M(z^t),\qquad
h_M(z)=z\odot M^T(r/(Mz)),\qquad \sum_jh_M(z)_j=R.            \tag{4}
\]

Both h_M and mathcal X are invariant under positive scalar
rescaling of z. Choose a column a as anchor and put x^t=Q^t/Q^t_a.
Set k_j^- =min_i M_ij/M_ia and k_j^+ =max_i M_ij/M_ia. The ratio
D_j(z)/D_a(z), where D=M^T(r/(Mz)), is a positive weighted mean
of these row ratios. Hence every normalized image belongs to
the fixed closed positive box

\[
\mathcal B=\{x:x_a=1,\quad
 c_j/(c_a k_j^+)\le x_j\le c_j/(c_a k_j^-)\}.
                                                                    \tag{5}
\]

Thus x^t belongs to B for t>=1, independently of the start. The
current-first pair s_t=(x^t,x^(t-1)) belongs to the compact invariant
set K=B×B for t>=2. Its smooth state map is

\[
F(x,y)=(\operatorname{normalize}_a S_M(x^2/y),x).             \tag{6}
\]

The normalized extrapolated inputs x²/y range over a fixed compact
positive set Z. In particular all matrix iterates after a finite
prefix belong to the compact positive image mathcal X(Z).

## 3. Bounded G is equivalent to matrix convergence

The map h_M is projectively injective. To see this, let
p_i(z)_j=M_ij z_j/(Mz)_i be the positive row posterior. Exact
cancellation of the rowwise normalization constants gives

\[
\sum_i r_i\{\operatorname{KL}(p_i(z)\Vert p_i(w))
              +\operatorname{KL}(p_i(w)\Vert p_i(z))\}
=(h_M(z)-h_M(w))\cdot\log(z/w).                             \tag{7}
\]

If h_M(z)=h_M(w), every positive-weight KL term vanishes. Equality
of the posterior vectors in any one positive row implies that
z/w is constant. Thus h_M is injective on anchored directions.

Suppose first that G(v^t) is bounded above. By(2) it converges,
so KL(c||h_M(z^t)) tends to zero. Compactness of Z and continuity
show that every limit point of its anchored inputs solves h_M(z)=c.
Such a limit point exists; equation(7) makes it unique, say z*.
It follows that the anchored inputs themselves converge to z*.
Since S_M(z*)=z*, equation(3) gives

\[
X^t\longrightarrow
P=\operatorname{diag}(r/(Mz^*))M\operatorname{diag}(z^*),     \tag{8}
\]

which has the prescribed row and column marginals. Also
x^(t+1)=normalize S_M(z^t) tends to the same anchored z*.
Consequently log(v^t_j/v^t_a)=log(x^(t+1)_j/x^t_j) tends to zero.
Since G has a finite limit, v^t tends to gamma times1 for some
finite gamma>0. Thus the literal matrix/auxiliary state converges.

Conversely suppose the matrices converge, without initially
assuming that their limit is balanced. By the positive compact
image in Section2 their limit is positive. For any fixed row i,

\[
x^t_j=\frac{X^t_{ij}/M_{ij}}{X^t_{ia}/M_{ia}}\qquad(t\ge1), \tag{9}
\]

because every iterate is a positive diagonal scaling of M with
right factor Q^t. Hence x^t converges to some x*. Continuity of(6)
makes its pair limit(x*,x*) fixed, so S_M(x*)=lambda x*. Euler's
identity sum h_M=R and equal marginal totals give lambda=1.
Thus the limiting matrix is precisely the balanced matrix(8).

The local theorem applies to the eventually nearby projective
pair and gives geometric convergence of s_t to(x*,x*). The smooth
nonnegative function

\[
g(x,y)=R^{-1}\operatorname{KL}(c\Vert h_M(x^2/y))             \tag{10}
\]

vanishes at that fixed pair. A bounded derivative on a small
neighborhood therefore bounds g(s_t) by a geometric sequence.
By(2), summing those gains proves G(v^t) is bounded above.
This proves both implications, including convergence to a
positive balanced matrix rather than an unspecified limit.

For n=1 the same conclusions hold directly: h_M is identically c,
the auxiliary is unchanged and the first matrix update is balanced.

## 4. Every bad trajectory has exponential literal drift

Assume n>=2. Let x* be the unique anchored scaling fixed point;
existence and uniqueness are also established in the cited local
proof. Choose an open invariant local attracting neighborhood U
of its pair in K, all of whose states give matrix convergence.
Define the continuous nonnegative two-step gap

\[
W(s)=g(s)+g(Fs).
\]

Its only zero in K is s*=(x*,x*). Indeed g(x,y)=0 implies
x²/y is proportional to x*, hence the next anchored output is
x*. If g(F(x,y))=0 as well, (x*)²/x is proportional to x*, so
x=x*. The first equality then gives y=x*, using the anchor.

If a nonconvergent original trajectory exists, K outside U is a
nonempty compact set not containing s*. Thus

\[
\varepsilon:=\min_{K\setminus U}W>0.                       \tag{11}
\]

Every nonconvergent trajectory avoids U at every time, since
entering U would force convergence. For all t>=2, equations(2)
and(10) therefore give

\[
G(v^{t+1})-G(v^{t-1})=W(s_t)\ge\varepsilon.
\]

Monotonicity and summation along every second time imply

\[
G(v^t)\ge G(v^1)+\tfrac\varepsilon2(t-2)\quad(t\ge1).       \tag{12}
\]

Let L=max_j log(B_j^+/B_j^-), with the endpoints in(5). For t>=1,
|log(v^t_j/v^t_a)|<=L and hence |log v^t_j-G(v^t)|<=2L. Therefore

\[
v^t_j\ge \exp(G(v^1)-\varepsilon-2L)
                   \exp(\varepsilon t/2)\qquad(t\ge1).      \tag{13}
\]

The positive exponential rate depends only on M,r,c and the
chosen common local neighborhood; the prefactor may depend on
the start. This is uniform over bad starts for those fixed
physical data. If no bad trajectory exists the assertion is
vacuous. It does not assert that the matrices themselves become
unbounded: they stay in the compact positive image in Section2.

## 5. Exact period profiles have positive scalar multiplier

Let any positive p-periodic direction profile satisfy
S_K(z^t)=lambda_t x^(t+1), z^t=(x^t)²/x^(t-1), at equal-total
positive marginals. Then h^t=c z^t/(lambda_t x^(t+1)) has total R.
Summing the logarithms and using phase periodicity yields exactly

\[
\log\prod_{t=0}^{p-1}\lambda_t
=R^{-1}\sum_{t=0}^{p-1}\operatorname{KL}(c\Vert h^t).       \tag{14}
\]

If the projective direction sequence is nonconstant, not all gaps
can vanish: two successive zero gaps would give the fixed pair
by Section4's argument. Hence product lambda_t>1. The exact
original realization has v^(t+p)=(product lambda_t)v^t, although
its matrices are periodic. This reconciles literal full-state
growth with a bounded periodic matrix tail. Formula(14) is an
Euler/Jensen consequence, not a new fixed-profile feasibility cut.

All assertions concern the unmodified original auxiliary update(1).
They supply a conditional convergence criterion and a drift
dichotomy, not a proof that every matrix trajectory converges.
Full specialized Lean coverage and independent full reviews are
separately pending.
