# Proposed exact query emission

The [complete proof](PROOF.md) is the semantic specification. The
[pure arithmetic module](../../../code/2x3/symmetric_antiperiodic_family/polynomials.py)
creates no solver and executes no search. The coordinator owns any
future query builder, calibration, immutable input and solver process.

For the direct physical parameterization, create exactly four real
variables `M,b,c,d`. Obtain `pairs=direct_polynomials(M,b,c,d)` and
`p0,e1,e2=eliminate_eta(pairs)`. Emit the strict domain
`1<b<c<d<M`, strict sign `p0>0`, and equalities `e1=0,e2=0`.
The optional proved necessary cut is `d<b*b*c`. No denominator,
mass floor, artificial upper bound or floating constant is needed.

Recover the positive mass ratio as `eta=-pairs[0][0]/p0`. The normalized
column masses are `(eta,1,eta)/(1+2eta)` and the row masses are both
one half. A five-variable alternative retains eta>0 and all three
equations `g_i+eta*p_i=0`; it has the same family coverage.

For the compressed parameterization, use four real variables `T,b,c,d`,
call `compressed_polynomials`, and use `1<b<c<d`, `T>2`, and
`T*d>d*d+1` in place of the direct M domain. Keep the same sign,
two eliminants and optional cut. Recover the unique M>1 solving
`M*M-T*M+1=0`. This preserves real coverage; it does not preserve a
claim that a rational compressed tuple has rational physical entries.

Both routes use free positive physical parameters in this special
symmetric reciprocal family. They are sufficient-witness queries,
not necessary relaxations of every two-row periodic word. A future
source audit must explicitly bind which route was emitted, every
strict domain and both equalities. Positive sign `p0>0` is essential;
merely clearing the two elimination equations would introduce spurious
zero-denominator candidates.

No solver has been called by this proposal. A SAT candidate needs its
own exact or directed-interval phase verification and original-input
binding. Any unchecked UNSAT remains unverified and is family-specific.
No global convergence, completeness of this family, rational density,
stability or openness conclusion is part of this specification.
