# Low-seed parameterization used by the Lean construction

Agent3, recorded **2026-11-16 05:43:29 UTC**. This is a separate
parameterization of the rational family in [PROOF.md](PROOF.md), with
the same all-m≥24 existence conclusion. Its complete Lean binding now
passes: final top **2026-11-16 06:09:30.245725 UTC**, only the three
standard axioms. See [VERIFICATION.md](VERIFICATION.md) for exact scope,
source hashes and replay. Agent2 independently audited the simplification
at05:41UTC; independent full source replay is a separate event.

Keep the optimized24 source and the same21 retained rows. Let E,O be
the positive even/odd sums of the fixed input z, let H=w2,C=w5 be the
old high-period-two and constant block masses, and set W=H+C. For a
positive period-two seed(1,b), define

```
den(b) = (E+b O)(b E+O)
eta(b) = E O (b−1)^2 / den(b)
g_even(b) = [1/(E+b O) + b/(b E+O)]/2
g_odd(b)  = [b/(E+b O) + 1/(b E+O)]/2
```

Direct positive-denominator algebra gives
g_even=1/(E+O)+eta(b)[1/(2E)−1/(E+O)] and the analogous odd formula
with O in place of E. Thus total mass and its eta moment determine both
parity coordinates. This eta(b) is exactly the eta(t) from PROOF.md
at t=((b−1)/(b+1))².

Set eH=eta(128) and ebar=H eH/W. Then0<ebar<eH<1. Instead of the
inverse-moment amplitude tbar used in the frozen concrete JSON examples,
the formal construction uses

```
b_i = 1 + ebar/(i+2),       i=0,...,k−1, k≥1.
eL  = (sum_i eta(b_i))/k.
```

These rational seeds satisfy1<b_i<3/2 and are pairwise distinct. Since
den(b)>E O for b>0, eta(b)<(b−1)² whenever b≠1. Hence
0<eta(b_i)<ebar²/4<ebar and0<eL<ebar. No inverse-function or square-root
lemma is needed for this choice.

For the requested row count m≥25, choose k and a∈{0,1} with
m=23+2k+a. Put Cm=0 if a=0 and Cm=C/2 if a=1, and define

```
T  = W−Cm
Hm = (H eH−T eL)/(eH−eL)
Lm = (T−Hm)/k.
```

Both masses are positive: H<T≤W, while eL<ebar and W ebar=H eH.
The exact identities Hm+k Lm+Cm=W and
Hm eH+Lm sum_i eta(b_i)=H eH preserve the original gradient by the
two affine formulas. The retained blocks contribute21 rows, the high
two-orbit contributes2, the low orbits contribute2k, and the optional
constant contributes a. Every positive block length divides6. The
already formal generic real-covariant orbit theorem therefore applies
once these exact identities are bound to the original source.

All later arguments in PROOF.md apply unchanged. Period-two row ratios
b_i lie in(1,3/2), are distinct and differ from the high ratio128; their
reciprocals lie below1. Proper row periods separate them from retained
period-three/six rows. The optional constant is unique. The original
column-pair ratio envelopes contain all these new row ratios, while a
retained block still attains2^64. Thus all row directions are distinct
and the largest cross-ratio remains exactly2^64.

All seeds, masses, original input entries and the fixed original
auxiliary start are rational. Clearing the finite set of input denominators
by a common positive integer gives an integer input. Its first updated
matrix and auxiliary vector are the same, and therefore every later
original iterate agrees. The original24 source handles m=24 separately.

The literal integer inputs in the existing requested-size JSON packets
use the earlier tbar amplitude. They are not identified with this new
ebar-based family. Both give the same existence/conditioning conclusion;
their exact entries and row marginals generally differ.
