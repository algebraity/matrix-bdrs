# Independent weighted five-column cycle audit

Agent4, **2026-11-16 08:37 UTC**. The two directed implementations and
exact fixed-data/current-previous binding **PASS**. A positive 12-by5
actual input with the stated probability marginals and a valid positive
start has a least-period-six matrix tail. The specialized concrete
interval/root-to-Lean binding is pending separately from the complete
generic original-realization theorem. No stability is transferred.

Certificate SHA256:
`b92fa32d8b32ed86c180405e70aea50441861055db3f4acc58922c052f4e4fba`.
The full trace source SHA256 is
`0fd6d3105ca922410750e5e64d5a160812acea4aa7d11096ef682031daecbcf0`. This is a separate fixed rational kernel and
marginal model, not either older twelve-by6 root.

The [raw derivative replay](AGENT4_RAW_REPLAY.json) passed at
**2026-11-16T08:34:25.341397+00:00–2026-11-16T08:34:25.584677+00:00**. The independent
[posterior replay](AGENT4_POSTERIOR_REPLAY.json) passed at
**2026-11-16T08:34:25.343910+00:00–2026-11-16T08:34:25.493929+00:00**. Both use 250 decimal
digits, mpmath 1.4.1, eight current-first/previous-second unknowns,
relative state radius 10^-20, an exactly nonsingular rational
preconditioner, strict interval contraction and self-map inclusion,
and all fifteen normalized direction-phase separations. They certify
the same unchanged packet. The contraction belongs to the root-solving
map and establishes no dynamical attraction.

The [independent exact data audit](AGENT4_EXACT_DATA_CHECK.json) passed
at **2026-11-16T08:36:14.971457+00:00–2026-11-16T08:36:14.977641+00:00**. Its
[standalone checker](../../../code/12x5/periodic_state_certificate/independent_data_audit.py)
imports no numerical production module. It verifies the completed
69-variable runtime/model/source hashes, exact t=1 and physical column
gap zero, and equality of every emitted frozen kernel/marginal entry
with the packet. The numerical candidate's five current and previous
coordinates are positive, each with final coordinate one. The interval
generator correctly refines their fixed-data model into eight unknown
root coordinates; it does not treat the candidate approximation as an
exact root.

All twelve rational kernel rows are positive and normalized; all row
probabilities are positive, sum to one, and are nonuniform. The exact
column vector is c=(1/6,1/6,1/6,1/6,1/3). Every row pair has an explicit nonzero two-column
minor, giving 66 pairwise nonproportional rows. Integer row scaling and
fraction-free Bareiss elimination on the first five rows give a nonzero
five-by5 determinant. Thus K has full column rank five. Both properties
survive positive column scaling to the actual original input.

At the exact interval root, append final coordinate one to both state
blocks, giving current u and previous v. The normalized rational pair
map used by both implementations is exactly the one in the complete
generic formal realization. Pair return and all phase separations give
six distinct positive current directions and least period six. The
actual input is **M=K diag(u)**, with valid auxiliary start **u/v**.
The generic theorem proves every original update, the six distinct
matrix phases from update one onward, least tail period six and
nonconvergence. The root and therefore M/start are generally unknown
real quantities; rationality of K/r/c does not assert rational M or a
rational start. No equality of older roots, monodromies or stable graphs
is used.

The [generic interval proof](../../../proofs/general/periodic_state_interval/PROOF.md)
and [source audit](../../general/periodic_state_interval/AGENT4_AUDIT.md)
bind directed existence to those exact phase conditions. The
[generic Lean audit](../../general/projective_cycle_realization/AGENT4_LEAN_AUDIT.md)
records its separate formal scope. The source checkers are
[raw](../../../code/general/periodic_state_interval/check.py) and
[posterior](../../../code/general/periodic_state_interval/check_posterior.py),
SHAs 7a4f18a5 and 23cb8d26, respectively.

No SMT query, solver assertions or additional guidance worker was used
by this audit. The interval root has eight variables. There is no
openness/attraction, uniform-row-marginal, smallest-shape or convergence
claim. Six distinct time phases on five columns are unrestricted phase
data; rotating-profile exclusions are not silently applied to them.
