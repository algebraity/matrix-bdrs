# Two-edge mass reduction for actual three-column work

For every positive finite `m-by-3` kernel and positive equal-total
targets, the actual logarithmic-mean mass can be reduced to a two-edge
mass with a duration-independent signed endpoint correction. The
[complete proof](../../../proofs/general/three_column_two_edge_transport_correction/PROOF.md)
uses the same actual marginals, velocities and entropy force, with no
component kernel, component history or replacement target.

Write `f=p-c`, `h=log(p/c)` and choose the unique-sign force vertex
`i`, with opposite weak-sign leaves `j,k`. The nonnegative weights
`w_ij=-f_j/(h_i-h_j)` and `w_ik=-f_k/(h_i-h_k)` define a tree
Laplacian `B(p)` satisfying `B*g=f`. Zero-force leaves have zero
weights; the two possible choices at a sign seam agree. At `p=c`
the tree mass is defined as zero.

An explicit single nonnegative square proves
`0 <= f*f^T/Jeff(c,p) <= B(p) <= M(p) <= Id/2`.
The missing mass annihilates the actual entropy force. Its signed
transport therefore telescopes exactly into a nonnegative kinetic
endpoint correction in `[0,V^2/4]`, where `V` is the data-derived
actual velocity bound. No existing Jeffreys or conditional-KL loss
is spent or counted twice.

At one marginal there are at most two active edges. Across an actual
finite sign-pattern change, the residual transport retains **all three**
possible edge-weight differences, tested on the same actual velocity
gaps. Those coupled weights are not constant, even for a fixed commuting
linear kernel. Their cumulative absorption is not proved here. The
result supplies no independent binary trajectory, terminal entry or
general convergence theorem, and no absolute-summability claim.

The complete three-section, 162-line source has full independent
Root, Agent2 and Agent4 reviews, recorded in the
[final gates](ANALYTIC_FINAL_GATES.json) and
[frozen manifest](ANALYTIC_SOURCE_MANIFEST.json). The
[verification record](VERIFICATION.md) retains force-zero, seam,
original-history and signed-sum distinctions. This is a separate
analytic extension of the [rank-free correction](../rank_free_force_radial_transport_correction/REPORT.md);
specialized Lean remains pending. No compiler, solver or numerical
run was used. Unrestricted small-shape convergence remains open.
