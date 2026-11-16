# Which four-row seed blocks cannot break reflection symmetry

Agent4. Recorded **2026-11-16 04:52 UTC**. Exact analytic classification;
complete new Lean formalization is pending. The exclusion corollary uses
the already independently audited D4 branch proof. It does not exclude
all positive four-cycle kernels.

Use the seed and input conventions of
[PRODUCT_ORIENTATION.md](PRODUCT_ORIENTATION.md). For a positive seed
a=(a0,a1,a2,a3), put A=sum a, B=a0−a1+a2−a3, C=a0−a2 and D=a1−a3.
Let P_a(x,f)=product_i(f+sum_j a[j−i]x_j), with f≥0 fixed. Say the
block is reflection-even if P_a(x,f)=P_a(sigma x,f) for every positive
x, where sigma(x)=(x0,x3,x2,x1).

The following statements are equivalent:

1. The block product is reflection-even.
2. CD=0, or both B=0 and C²=D².
3. At least one of the four conditions holds:
   a0=a2; a1=a3; (a0=a1 and a2=a3); (a0=a3 and a1=a2).
4. The reversed seed (a0,a3,a2,a1) is a cyclic rotation of a.

## Proof of the classification

The exact orientation formula has independent quartic odd components

\[
\frac{ABCD}{8}Q_1(x)
+\frac{CD(D^2-C^2)}8Q_2(x),
\qquad Q_1=SXYT,\quad Q_2=XY(X^2-Y^2).
\tag{1}
\]

It also has the cubic component f BCD XYT/2. A polynomial vanishing on
the positive orthant vanishes identically: fix all but one variable,
apply the elementary fact that a nonzero univariate polynomial has
finitely many roots, and repeat. Independence of Q1,Q2, and separation
of moving degrees three and four, show that reflection-evenness forces
ABCD=0 and CD(D²−C²)=0. Since A>0, these are equivalent to (2).
Conversely (2) makes both quartic terms and the cubic term zero, proving
(1) for every f≥0, including f=0.

If C=0 or D=0, the first two equalities in (3) hold. Otherwise B=0
means a0+a2=a1+a3. If D=C, adding/subtracting this relation with
a1−a3=a0−a2 gives a0=a1 and a2=a3. If D=−C, the same algebra gives
a0=a3 and a1=a2. This proves (2)⇔(3).

Write R for right rotation. Under the four cases of (3), respectively,
the reversed seed is R²a, a, R³a, or Ra. Thus (3) implies (4).
Conversely if the reversed seed is R^ka, compare entries for k=0,1,2,3
to obtain exactly the corresponding condition in (3). This completes
the equivalence proof. In particular the classification concerns the
whole orbit, so reflection symmetry need not fix its first seed row.

## Binary-valued moving seeds are all reflection-even

Every seed using at most two distinct moving entry values satisfies
(3). If either opposite pair is equal, this is immediate. Otherwise
both opposite pairs contain one copy of each value. Depending on which
value occurs at a1, the seed is then (u,u,v,v) or (u,v,v,u), up to a
rotation, and satisfies an adjacent-pair condition in (3).

For exactly three distinct values, the repeated entries are opposite
if and only if the seed is reflection-even. A three-valued seed with
the repeated entries adjacent is reflection-odd somewhere. Four distinct
moving values always give a non-even product. Thus any genuinely
reflection-asymmetric seed needs at least three moving values.

## Consequence for the four-moving/two-fixed cycle search

For one four-row block satisfying (3), choose k with reversed seed=R^ka.
The fixed column reflection j→−j on the first four columns is implemented
by the row involution i→k−i modulo four. Indeed

\[
a_{-j-i}=a_{j+i-k}.
\]

The last two row entries are fixed within the orbit and remain unchanged.
Equal row masses within each orbit are preserved by this involution.
Each proper length-one or length-two orbit also satisfies the same
reflection covariance. Different blocks may use different k while
implementing the same column reflection.

Consequently, if every full four-row block satisfies (3), the entire
kernel is reflection-covariant with a mass-preserving row permutation.
Together with C4 covariance this gives the two single-pair reflections
used in [the D4 exclusion](PROOF.md). With the uniform six-column
marginal and q4=q5=1, a nonconstant rotating period-four direction
orbit is impossible. This includes any pool consisting solely of
proper orbits and binary-valued four-entry seeds.

Therefore any successful kernel in this search class must contain at
least one positive-mass full four-row block violating (3). This is a
necessary condition. Keeping a chiral block does not guarantee failure;
different blocks can still restore a global reflection symmetry.
Reflection-even blocks may help a mixture once asymmetric blocks are
present, so the result does not authorize discarding all symmetric
blocks individually from a general response pool.

## Exact finite symbolic check

The [classification checker](../../../code/6columns/four_rotating_two_fixed/check_achiral_seeds.py)
verifies all16 binary patterns with two formal values, and all12
patterns with three formal distinct values where one repeats. All
four opposite-repeat patterns have zero reflection-odd polynomial;
all eight adjacent-repeat patterns have a nonzero odd polynomial.
The general classification above proves the statement for arbitrary
real positive seeds. No numerical experiment is used as that proof.
