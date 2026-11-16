# Proposed exact emission for the reciprocal-symmetric eight-word

The [complete proof](PROOF.md) is the semantic specification. The
[pure arithmetic module](../../../code/2x3/symmetric_antiperiodic_eight/polynomials.py)
creates no solver, assertions, input or process. The coordinator owns
all future calibration and query construction.

Create exactly five real variables in the order `T,d,a,q,p`. Call
`pairs=compressed_polynomials(T,d,a,q,p)`, then
`p0,e1,e2,e3=eliminate_eta(pairs)`. The four pairs describe exactly

1. `F(1/d,1/p)=a`;
2. `F(a,1/d)=q`;
3. `F(q,a)=p`;
4. `F(p,q)=d`.

Emit the following polynomial conditions, with the indicated strict
and weak comparisons unchanged:

```
d > 1
d*a >= 1
a < 1
d*q >= 1
q <= d
d*p >= 1
p <= d
T > 2
T*d > d*d+1
p0 > 0
e1 == 0
e2 == 0
e3 == 0
```

This is an unbounded family domain with relative state and physical
ratio bounds. There is no artificial mass floor, finite upper box or
extra ordering of a,q,p. The weak endpoint comparisons retain repeated
phase values. They do not prevent least period eight, because the full
word is `(1/d,a,q,p,d,1/a,1/q,1/p)`, its four-step shift is reciprocal,
and `d>1` rules out any period dividing four.

Recover the mass ratio as `eta=-pairs[0][0]/p0>0`. Recover the unique
M>1 solving `M*M-T*M+1=0`; the domain gives M>d. Set
`k=(1/M,1,M)`, `c=(eta,1,eta)/(1+2*eta)` and `r=(1/2,1/2)`.
The actual input is `K*diag(phi(a))` and its auxiliary start is
`phi(a)/phi(1/d)`, where `K` has rows k and 1 and
`phi(s)_j=c_j/(1+k_j*s)`. Its first matrix output is B(q), not B(a).
The full eight-output order is specified in proof (26).

Keeping eta as a sixth positive real variable and all four equations
`g_i+eta*p_i==0` is an equivalent alternative within the same family.
The five-variable proposal uses the lossless elimination because g0
is strictly negative throughout the entire domain. Omitting `p0>0`
would introduce spurious elimination branches.

No feasible tuple, search outcome or rational-density claim accompanies
this proposal. A rational compressed tuple need not produce rational
M. Any candidate requires independent physical/original binding, and
any unchecked UNSAT remains unverified and restricted to this family.
