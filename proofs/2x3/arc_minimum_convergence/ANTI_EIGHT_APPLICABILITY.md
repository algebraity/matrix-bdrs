# Applicability of the all-start theorem to the frozen anti-eight query

Coordinator, 2026-11-16 UTC. This is a complete semantic binding of the
specified live query to the [all-start convergence theorem](PROOF.md).
It does not change the query, invoke a solver check, or report an SMT
UNSAT verdict. The complete specialized Lean theorem is still a
separate unfinished gate; the running process is retained until that
gate and independent applicability review are closed.

## 1. The exact frozen query and its physical interpretation

The input is
`.work/symmetric-eight-p8-20261116-1722/input.smt2`, SHA256
`89d63ab334fd97e11b9d5d4f341a2513ed5a88a628d8b1fdfe9937941237cdc8`.
Its manifest fixes five real variables `T,d,a,q,p` and thirteen
assertions. The [original full derivation](../symmetric_antiperiodic_eight/PROOF.md)
and [emitter specification](../symmetric_antiperiodic_eight/EMITTER_SPEC.md)
give, without a finite upper parameter cutoff,

```
d>1, d*a>=1, a<1, d*q>=1, q<=d, d*p>=1, p<=d,
T>2, T*d>d*d+1, P0>0,
G1*P0-G0*P1=G2*P0-G0*P2=G3*P0-G0*P3=0.
```

Here `(Gi,Pi)` are the four cleared phase pairs in that derivation.
In particular `G0=(1+p)(a-1)(d*d+T*d+1)^2<0`. Thus every putative
real solution reconstructs

```
M=(T+sqrt(T*T-4))/2>d>1, eta_query=-G0/P0>0.
```

Only strictly positive factors were cleared. These values give the
same physical kernel with rows `(1/M,1,M)` and `(1,1,1)`, balanced
row marginals, and column probabilities

    c_query=(eta_query,1,eta_query)/(1+2*eta_query).

The four equations and reciprocal symmetry give all transitions of
the temporal word `(1/d,a,q,p,d,1/a,1/q,1/p)`. Weak endpoint
inequalities retain repeated scalar phase values.

## 2. The two mass conventions agree exactly

The convergence theorem uses

    c_theorem=(1,eta_theorem,1)/(2+eta_theorem),
    M>1, eta_theorem>0.

Set `eta_theorem=1/eta_query`. Positivity is preserved and, entry by
entry,

    1/(2+1/eta_query)=eta_query/(1+2*eta_query),
    (1/eta_query)/(2+1/eta_query)=1/(1+2*eta_query).

Consequently `c_query=c_theorem` exactly. No limiting mass, symmetry
of a start, contrast cap, rationality or additional parameter bound
is needed. The same three ratios and balanced row marginals satisfy
every premise of the all-start theorem.

## 3. The purported original counterexample is also covered

For `phi(s)_j=c_query,j/(1+k_j*s)`, the query's physical realization
uses the original input and auxiliary start

    K_input=K*diag(phi(a)),
    v_initial=phi(a)/phi(1/d).

Both are strictly positive. Positive column scaling leaves every
physical row ratio `k_j` unchanged. The all-start theorem includes
these arbitrary original column factors and this exact positive
start, rather than only a normalized input or a symmetric start.
Thus the SAME original matrix sequence must converge to a positive
scaling with both prescribed marginals.

On the other hand, the exact physical realization in the query
derivation would give the repeated output tail

    B(q),B(p),B(d),B(1/a),B(1/q),B(1/p),B(1/d),B(a),

where `B(s)_0j=c_j*k_j*s/(1+k_j*s)` and
`B(s)_1j=c_j/(1+k_j*s)`. For every positive `k_j,c_j`, this matrix
depends injectively on positive `s`. Since `d>1`, the two repeated
subsequences `B(d)` and `B(1/d)` have different limits. This
contradicts convergence of that same original sequence. In fact no
classification of smaller periods is needed for this contradiction.

Therefore the frozen query has no real solution as a consequence
of the all-start analytic convergence theorem. This is a
mathematical implication, not a solver-produced UNSAT certificate.

## 4. Literal input and verification gates

A finite applicability checker must first verify the recorded
input, manifest, builder and pure emitter hashes, then regenerate
the thirteen assertions from the unchanged pinned builder and
compare the literal input bytes. It must check the two mass
normalization identities symbolically and retain the explicit
original-input/start mapping above. It may construct arithmetic
terms and a solver assertion container, but must not call a
solver's `check` method or modify the running input.

Those finite checks validate the literal source binding; the
universal convergence and physical realization implications are
the complete analytic proofs. Independent semantic review and the
complete same-original Lean convergence theorem remain required
before retiring the owned live worker. Its recorded outcome on
such retirement must say mathematical supersession and the actual
process exit status, with no SMT SAT/UNSAT verdict attributed to it.
No general two-row, general three-by-three or README result follows
from this query-specific applicability note.
