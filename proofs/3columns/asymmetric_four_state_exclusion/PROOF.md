# A two-input order certificate excludes irregular four-state data

Original four-phase separator found by Agent 1 at
2026-11-16 01:31:03.131546–01:31:03.167870 UTC.
Sparse/order simplification by Agent 4, recorded
01:32:56 UTC. Exact analytic exclusion and standalone checker;
matching Lean verification pending.

Consider proposed successive column directions

\[
q^0=(1,1,1),\quad q^1=(1/64,1/32,1),\quad
q^2=(16,1/64,1),\quad q^3=(64,1/2,1),
\]

and the positive column marginal \(c=(2,1,8192)/8195\).
No positive matrix with three columns, any finite number of rows,
and any positive equal-total row marginal can realize this
projective BDRS four-cycle.

These data pass all twenty simple multiplicative input-cycle
constraints. This exclusion therefore records information those
constraints omit; passing them is not an orbit certificate.

## 1. Normalize the first two input directions

The first two raw inputs are \((1/64,2,1)\) and
\((1/4096,1/1024,1)\). Their positive multiples

\[
Z^0=(1,128,64),\qquad Z^1=(1,4,4096)
\]

give the same normalized row-probability and target features as
the original inputs. From the Euler formulas, the forced first
coordinate probability targets are

\[
h_{00}=1/4129,\qquad h_{10}=1/268437505.                 \tag{1}
\]

For example the unnormalized phase-zero target terms, after
cancelling the common column-mass denominator, are
\((128,4096,524288)\); at phase one they are
\((1/8,256,33554432)\). These give (1) by exact division.

## 2. A universal inequality for every positive row

For any \(s=(s_0,s_1,s_2)>0\), put

\[
L_0=s_0+128s_1+64s_2,\qquad
L_1=s_0+4s_1+4096s_2.
\]

The first-coordinate row features are \(a_{00}=s_0/L_0\),
\(a_{10}=s_0/L_1\). Their separator obeys

\[
L_0L_1(64a_{10}-a_{00})
=s_0(64L_0-L_1)
=63s_0^2+8188s_0s_1>0.                                \tag{2}
\]

All factors divided out are positive. Therefore every positive
mixture of rows satisfies \(64h_{10}-h_{00}>0\). But the forced
target (1) gives

\[
64h_{10}-h_{00}
=\frac{64}{268437505}-\frac1{4129}<0,
\]

since \(64\cdot4129=264256<268437505\). This contradiction
proves the exclusion. It uses only two phases and one coordinate;
no quartic solver certificate is needed after simplification.

## 3. General order restriction exposed by the certificate

For any positive inputs z,w, put
\(a=\min_h w_h/z_h\), \(b=\max_h w_h/z_h\). Positive rows give
\(a(Mz)_i\le(Mw)_i\le b(Mz)_i\), hence componentwise

\[
b^{-1}D(z)\le D(w)\le a^{-1}D(z).
\]

If w and z are not proportional, the row inequalities, and then
all displayed gradient component inequalities, are strict because
every entry of M and every row mass is positive. These necessary
constraints should accompany multiplicative constraints in orbit
data searches. The quadratic (2) is a sparse instance.

The exclusion does not prove universal three-column convergence
or a general period-four exclusion. It concerns the stated
directions/marginal, allows every positive matrix entry and any
row count, and is stronger than the twenty multiplicative checks
on those same data.

[Standalone certificate](../../../results/3columns/asymmetric_four_state_exclusion/certificate.json)
and [exact checker](../../../code/3columns/asymmetric_four_state_exclusion/check.py)
contain every rational quantity needed for independent verification.
