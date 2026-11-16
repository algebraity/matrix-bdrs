# Exact structural and cross-ratio checks for the compact model

Coordinator, 2026-11-16 UTC. Before the independent structural audit.
The preferred compact exact coefficient model is pinned by state
certificate632280120e6c4fb5d2d1224155fe1c8ad1842b0de4554240d6f205458ee24246.
It is separate from both300-digit coefficient models. Its rational K
has positive entries and exact row sums one; r,c are positive rational
probability vectors, with nonuniform c.

The standalone rank replay supplies a nonzero five-by-five minor and
21 two-by-two row-direction witnesses. A separate audit clears each
chosen minor row's positive rational denominators and computes its
integer determinant by fraction-free Bareiss elimination. A nonzero
integer determinant proves rank five. Each nonzero two-by-two row
minor proves the corresponding two positive rows are nonproportional.

For all two-row/two-column choices in K, form both orientations of the
positive cross-ratio K_ij*K_kl/(K_il*K_kj). Exact rational comparison
against powers of two checks the claimed enclosure

    2^5682 < max_cross_ratio(K) < 2^5683.

A positive row or column rescaling cancels from each cross-ratio.
The actual input M=K*diag(current_root) therefore has exactly the same
maximum cross-ratio. Positive diagonal multiplication is invertible,
so it also preserves rank and proportional row classes. Thus these
structural checks apply to the valid original input supplied by the
certified periodic root, without requiring rational root coordinates.

No stability, small-contrast optimum or impossibility of a smaller
shape follows from these finite exact checks. The numerical preview
of M and the auxiliary start is explanatory only; the certificate and
formal literals contain the exact data.
