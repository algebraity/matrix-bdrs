# Exact review and focused design for the embedded four-cycle seed pool

Agent4. Read the entire production pool source at
**2026-11-16 04:52 UTC**. Pinned version:
`code/general/embedded_four_cycle_search.py`, SHA256
`5b5e9637787810202dac40cb3abd5cfd51564402a9f2c7d545068c12bbd0320a`.
Agent1 owns this production code; this review does not edit it or run
a feasibility query. No cycle or global exclusion is reported.

## 1. Correlated period and spread choices

The reviewed generator chooses period2 exactly when index mod4=0,
and uses `[12,24,40,64][index mod4]` for the spread. Therefore **every
period-two draw has spread12**, while the full-four draws use spreads
24,40,64 and never12. These choices should be independent.

An exact reproduction of the first default pool, RNG seed2401 and
512 draws, gave:

| Period | Exponent spread | Draws |
| --- | --- | --- |
| 2 | 12 | 128 |
| 4 | 24 | 128 |
| 4 | 40 | 128 |
| 4 | 64 | 128 |

After exact duplicate removal there were41 singleton blocks,
109 two-row blocks, and384 full-four blocks. Of the full-four blocks,
20 were reflection-even and364 were asymmetric. All364 asymmetric
dyadic seeds had both odd quartic channels nonzero. The exact count
record is [initial_pool_structure_audit.json](initial_pool_structure_audit.json),
started04:52:58.144348 and stopped04:52:58.154677 UTC. This count
concerns that frozen finite pool only.

## 2. Powers of two omit both isolated orientation channels

For entries that are exact powers of two, equality between sums of two
entries forces equality of their unordered pairs. To prove this, clear
negative exponents by a common power of two. If the two exponents
coincide their sum has one nonzero binary digit; if they differ it has
two, at exactly those positions. Uniqueness of the binary expansion
then identifies the pair.

Thus B=a0+a2−a1−a3=0 forces an adjacent-pair reflection equality.
Likewise C=±D forces one of
a0+a3=a1+a2 or a0+a1=a2+a3 and hence a reflection equality. In the
orientation formula the two quartic coefficients are

\[
ABCD/8,\qquad CD(D^2-C^2)/8.
\]

Consequently every asymmetric seed using only powers of two has
**both coefficients nonzero**. Such a pool cannot exactly include a
seed with only the first orientation channel, or only the second.
This does not prove that its convex response cone is deficient: mixed
columns can combine their two channels. It does identify a restriction
that is unnecessary for rational exact search.

## 3. Suggested rational/integer seed families

Add both reflection orientations of each family, together with the
existing broad generic samples. Cyclic rotations of a seed produce
the same orbit response and can be canonicalized before insertion;
reflection is generally a different response.

The first channel is isolated by the arithmetic progression

\[
a=(u,u+h,u+2h,u+3h),\qquad u,h>0.
\]

Here C=D=−2h and B=−2h. The second quartic channel is zero, while
the first and its linked cubic channel are nonzero. Vary h/u over a
wide rational range, for example powers of two, while the entries
themselves need not all be powers of two. The seed(1,2,3,4) is the
smallest simple example.

The second channel is isolated by

\[
a=(u-c,u-d,u+c,u+d),\qquad0<c,d<u,\quad c\ne d.
\]

Now B=0, C=−2c and D=−2d. The cubic and first quartic channel vanish,
but the second is nonzero. The seed(1,2,5,4) is one small example.
A broad integer family is

\[
(1,2^t,2^{s+1}-1,2^{s+1}-2^t),\qquad1\le t<s.
\]

Because B=0, these blocks have zero alternating moving-gradient
coordinate D0−D1+D2−D3 at every positive input. They must be mixed
with blocks that supply the required alternating component. Broad
period-two blocks and first-channel blocks provide such components.
This is another reason to decouple period-two contrast sampling from
the small spread12 choice.

Generic mixed channels can be sampled directly through positive
Fourier coordinates: choose E,O>0, |C|<E and |D|<O and use
((E+C)/2,(O+D)/2,(E−C)/2,(O−D)/2). This independently controls
parity imbalance E−O and the two opposite differences while keeping
strict positivity. Sampling near both boundaries and interior points
can complement the isolated-channel families.

## 4. Choose the fixed contribution independently

For a moving seed and fixed phase input z, set
L_i=sum_{j<4} a[j−i] z_j>0. With fixed inputs both one and equal
fixed seed entries f/2, the combined fixed response is

\[
\Phi(f)=\frac1d\sum_i\frac f{L_i+f},\qquad
\Phi'(f)=\frac1d\sum_i\frac{L_i}{(L_i+f)^2}>0.
\]

It increases continuously from zero to one. Thus the fixed coordinate
alone can be bracketed for every moving seed, without changing its
orientation. If delta is the desired projected fixed target, exact
brackets are

\[
f_{\rm lo}=\frac{\delta L_{\min}}{1-\delta},\qquad
f_{\rm hi}=\frac{\delta L_{\max}}{1-\delta},\qquad
\Phi(f_{\rm lo})\le\delta\le\Phi(f_{\rm hi}).
\]

These are rational for rational seeds and z. Exact rational bisection
or a rational scale grid inside/across this interval can sample fixed
responses on both sides of delta. Avoid forcing all columns to have
exactly the same fixed response: that removes one affine direction
from the five-coordinate pool and may make an assumed five-column
basis singular. Choose several fixed-response levels instead.

This design addresses specific correlations and omitted directions in
the reviewed sampler. It does not change the status of any old finite
UNSAT result, or promise a feasible positive kernel. All eventual SAT
candidates still require the original-algorithm, exact/interval and
formal binding checks maintained by Agent1 and Agent3.
