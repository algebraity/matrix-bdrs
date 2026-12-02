# Two concrete all-start convergence families in three columns

The two complete proofs establish whole-history convergence for every positive
cumulative pair and every positive original auxiliary in the following families.
Both original prescribed margins and their raw common total are retained.

- **Reflected rows, any finite row count.** A positive m-by-3 kernel has a row
  involution swapping columns0 and1, fixing column2 and preserving each row
  target. The first two individual column targets agree. If every row satisfies
  `((K_i0-K_i1)/(K_i0+K_i1))^2<=11/16`, all starts converge. Different reflected
  row pairs may have unrelated coefficients and third-column backgrounds;
  fixed rows and nonuniform reflected row masses are allowed.
- **Two equal retentions, unequal matching targets.** For positive `w` and
  `H=1*w^T+diag(b,b,d)`, targets are `r=c=lambda*w`, `lambda>0`. Literal positivity
  requires `b>-min(w0,w1)` and `d>-w2`. Put `A=(w0+b)(w1+b)`, `B=w0*w1` and
  `chi=|sqrt(A)-sqrt(B)|/(sqrt(A)+sqrt(B))`. If `chi^2<=11/16`, all starts converge.
  The third retention has no further bound and may have a different sign.

The [reflected-row proof](../../../proofs/general/three_column_sector_clients_convergence/PROOF.md)
and [weighted-retention proof](../../../proofs/general/three_column_sector_clients_convergence/WEIGHTED_PAIRED_RETENTIONS.md)
are exact copies of their independently reviewed sources, totaling457lines.
All six full independent Root/Agent3/Agent4 mathematical/history gates passed.
[Final analytic gates](ANALYTIC_FINAL_GATES.json) bind each source and review.

Each proof derives the literal ALL-positive-input fixed-column-pair sector;
its two scalar halves may both reverse order, while the final sign is restored
by an exact square. Positive summation handles arbitrarily many reflected rows.
The [generic sector theorem](../../../proofs/3x3/paired_column_synchronization_convergence/SECTOR_CRITERION.md)
then gives global synchronization, an actual tied-column rank-two ALL-pairs
bridge, compact-cluster entry into a derived physical local basin, and the
whole positive matrix limit. No fixed point, local basin, rank/PSD condition,
work sign, future velocity or entry time is supplied as a dynamical premise.
The [rank-two all-pairs bridge](../../../proofs/general/rank_two_neighborhood_convergence/PROOF.md)
Section2 is a direct prerequisite, rather than an assumed canonical-current-one
transfer.

The limits have explicit positive factors. For reflected rows and targets
`(c,c,d)`, the unique positive `R` solves
`sum_i r_i*K_i2*R/(K_i0+K_i1+K_i2*R)=d`; use `q=(1,1,R)` and row factors
`r_i/(K_i0+K_i1+K_i2*R)`. For weighted retentions let `u=w0+w1`, `v=w2`; the
unique positive root satisfies `(v+d)R^2+(u-v)R-(u+b)=0`. With
`q=(1,1,R)` and `h=u+b+vR`, row factors are `lambda*w_i*q_i/h` and column
factors are `q_j`. The proofs verify BOTH individual prescribed margins.
Arbitrary positive row/column gauges and finite relabeling retain the actual
transformed starting pair, including both canonical original seeds.

For the literal symmetric enhancement `J+diag(beta)`, the second result applies
at matching targets `lambda*w` when `beta0*w0=beta1*w1`; the third product
`beta2*w2` is unrestricted subject to literal positivity and the stated first
pair coefficient bound. This is broader than requiring all three weighted
retentions to agree. It includes mixed signed retentions, rank loss and
indefinite strictly positive matrices.

These are ANALYTIC results. This packet adds no specialized Lean client or
runtime certificate. The generic paired-sector formal package has its own
source/cold-build verification path; its concrete uniform-target a,e client
must not be relabeled as a formal proof of these new clients.
[Verification scope](VERIFICATION.md) and
[public-source equivalence](PUBLIC_SOURCE_EQUIVALENCE.json) record the separation.
Three unrelated retentions, general chiral kernels and unrestricted positive
small-shape convergence remain open. No solver, CAS or numerical experiment
was used for these results; no earlier frozen source or README was changed.
