# Actual fixed-target work and one invariant terminal

All three independent full mathematical reviews are closed, recorded
2026-11-17 UTC in the [frozen analytic packet](FIXED_TARGET_WORK_SOURCE_MANIFEST.json).
The scope is **every finite positive kernel, every rank and arbitrary
positive equal-total original targets**. This is a conditional global
convergence tool: reaching the terminal remains unproved in general.
No numerical, solver, compiler or specialized Lean result is claimed.

The [rank-free proof](../../../proofs/general/two_reversible_row_metrics/RANK_FREE_FIXED_TARGET_SLOW_WORK.md)
assigns each actual intermediate marginal by the positive row-projection
map, whose inverse exists independently of matrix rank. The convex
function `Psi=Fstar-KL(.,c)` may be degenerate. The proof never inverts
its gradient: the finite conjugate defines

    P(u)=Psi(c)+Psi*(u)-c.u=D_Psi(c,p), u=gradPsi(p).

This is the old fixed-target proper potential. Adding the old Jensen
kinetic would recover old E1; that energy is not revived. Here the
kinetic is the distinct FIXED target covariance quadratic,

    Q_n=P(u_n)+v_n^T C_c v_n/2, C_c=diag(c)-c*c^T.

The SAME actual step has the exact work law

    Delta Q=[softmax_c(g)-c-C_c*g].v_next
              -g^T C_c g/2-D_Psi(p_next,p_current),
    g=v_current-v_next.

The global softmax remainder bound gives strict force loss at every
outgoing Euclidean speed at most `min(c)/2`. An eventually slow tail
therefore converges as a whole. Local UPPER curvature of Psi near c
also gives a global Huber lower bound for P by legitimate simplex
competitors, even when Psi is not strict. This derives one positive
model-dependent Q sublevel which is forward invariant on actual
pairs. **ONE entry** into it implies SAME-original matrix convergence
with positive factors and BOTH original unnormalized margins.
The proof derives all later slow-step premises after that entry.
It does not assert universal entry or finite total large-velocity work.

The separate [conditional-correlation budget](../../../proofs/general/two_reversible_row_metrics/FIXED_TARGET_CONDITIONAL_CORRELATION_BUDGET.md)
uses the finite SAME-kernel cross-ratio Gamma to prove
`0<=D_Psi(p,q)<=log Gamma` at every positive pair of intermediate
marginals. Its exact first/second difference formulas have bounded
fixed-target endpoint terms. They do not absorb the remaining
conditional work. The [original full-rank slow-work derivation](../../../proofs/general/two_reversible_row_metrics/FIXED_TARGET_QUADRATIC_SLOW_WORK.md)
remains unchanged; the rank-free companion supplies its broader
subgradient/Fenchel and invariant-terminal completion.

Actual original indexing is retained: the first intermediate output
is p2, and the work is used after the honest n>=3 prefix. The canonical
history is Q0=1/v, Q1=ones for the SAME original K and auxiliary.
Original target totals are restored by the unchanged projective
reconstruction. One-column data are immediate. No rank, supplied
Psi inverse, local-stability or future-tail premise is hidden in the
ONE-entry terminal statement.

This energy differs from the [exact dual-column entropy energy](../../3x3/entropic_column_energy_increase/REPORT.md),
whose specified pointwise payment has a proved physical increase.
That guard does not refute the present quadratic slow-work identity;
neither result proves unrestricted all-start three-row/column convergence.

Scope metadata: all finite positive shapes; no period search or
parameter box; solver/version and variables/assertions none;
arithmetic consists of exact inequalities, finite-dimensional convex
analysis and analytic existence. No floating-point, interval, energy,
trajectory, certificate, numerical L/tau evaluation or compiler run was
performed for this packet. The earlier unsubmitted lower-curvature
terminal draft is preserved in `.work`; it was superseded before use
by the rank-free proof. Frozen earlier sources and README are unchanged.
