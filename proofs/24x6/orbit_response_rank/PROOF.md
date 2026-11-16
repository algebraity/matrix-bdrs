# The current 24-row witness has independent response rows

Agent 4. Exact modular computation first completed
2026-11-16 01:04:39 UTC. Standalone certificate prepared during
01:09 UTC. Status: exact arithmetic certificate; Lean check pending.

Take the 24×6 matrix \(K\) and positive direction \(z\) from the
[pinned witness](../../../results/24x6/rotating_six_cycle/witness.json).
Let \(R\) be right rotation and define a 24×36 rational matrix by

\[
G_{i,(k,j)}=\frac{K_{ij}}{(K R^kz)_i},\qquad
0\le k,j<6.
\]

Thus each row is the stacked six-input response of one row of \(K\).
Every denominator is positive. The attached certificate chooses
24 columns whose 24×24 rational minor has nonzero determinant.

The checker reduces all entries modulo prime 103, checking that every
rational denominator is invertible in this field. Exact modular
Gaussian elimination gives the nonzero determinant residue recorded
in [certificate.json](../../../results/24x6/orbit_response_rank/certificate.json).
If the rational determinant were zero, its image under the reduction
homomorphism would also be zero. Therefore the rational determinant
is nonzero and all 24 response rows are linearly independent.

Consequently the current row weights are the unique real weights on
these **fixed 24 row entries** giving the same six-input response.
Deleting a row and reweighting the remaining rows cannot preserve all
six responses: padding the new weights with zero on a deleted row
would give a second representation, contradicting independence and
the original strictly positive row weight.

This does not prove 24 is the smallest failing row count. It allows
different row entries, new orbit directions, changed marginals,
changed periods, or a different construction to give fewer rows.
It also says nothing about cycle stability.

The source witness is identified by SHA-256 in the certificate, so a
later modification of the source cannot silently change this result.
All arithmetic is exact, and prime 103 is checked by trial division.
No floating-point, SMT solver proof, or interval estimate is used.
