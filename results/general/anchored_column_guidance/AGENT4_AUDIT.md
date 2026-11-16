# Agent4 full anchored-column source audit

Recorded2026-11-16 10:38 UTC. **PASS** after reading both complete
new sources and their inherited physical model/endpoint binding.
Source hashes:

- `anchored_periodic_column_model.py`: `924a043ad019c0aede61540c8f66ec248e88eda2993efcb9aec6bbd78a53af31`;
- `merge_periodic_columns_anchored.py`: `b121c0c5c1c0a41e28c70c06de4c61da10f8d92218071c89149aebfe641befce`;
- unchanged physical merger: `c9d18f7fac1175d42616b8adfd6b8bac7bb9ddc9fad7a4791578b1d35e607c9a`;
- fixed log-step/corrector: `c315427fb9f7b9a590a15c52623bfe7ed716541409c0b77b8bd283b3d1b18833`.

They are pinned in [AGENT4_SOURCE_SNAPSHOT.json](AGENT4_SOURCE_SNAPSHOT.json).
This audit adds no worker, numerical endpoint, solver query or certificate.

For the first-step derivative, write row probabilities a_iℓ and column
posteriors p_ij at the current physical input. The state block is exactly
the first output block of the inherited log-step derivative. A free row
log-mass derivative is p_i,anchor−p_ij: the common softmax derivative
cancels between normalized output coordinates. For kernel controlℓ in
row i, its log derivative on the blended last column is t ifℓ=h and0
otherwise. With that value d and row mean a_iℓ+d*a_i,anchor, the code
uses the exact derivative

`p_i,anchor*(d−mean) − p_ij*(1_(j=ℓ)−mean)`.

This includes the blended-column dependence and has the correct sign.
Column masses vary with continuation t but are fixed during a corrector,
so no omitted t derivative belongs in these variable columns.

The source targets are independent copies of the initial current,
previous and actual first-next retained coordinates, computed at t=0.
They remain fixed. The extension keeps the entire six-step return
residual/Jacobian and adds exact current/previous selector rows plus
the complete first-step derivative rows. The three row-index blocks
are disjoint and fully filled. For n columns there are3(n−2) anchors;
at12×5 this gives55 unknowns and17 equations, including9 anchors.
No array is aliased to a subsequently modified current iterate.

The physical kernel, normalized positive row masses, row-reference
gauge and last-column geometric path are the previously audited merger.
At t=1 its duplicated physical columns and equal column masses make
the next h log coordinate zero. An exact six-return additionally forces
the initial current and previous h coordinates zero. The retained
anchors then specify all free components of three consecutive directions.
Before that endpoint the omitted h components remain free; a full
anchored state bound is not automatically a uniform parameter bound
along the whole path.

Endpoint compression sums the equal physical columns, changes the
current/previous gauges by subtracting coordinate h, freezes positive
rational kernel/row masses and exact uniform column masses, then runs
the inherited actual-width fixed-data corrector. This last correction
is unanchored. A certified candidate therefore carries no claim that
the earlier numerical target coordinates remain exactly fixed.
Independent root, all15 phase and original-start checks remain required.

The parent independently differentiated a direct quotient/log residual
without posterior/monodromy calls: all1870 entries passed at150 decimal
digits10:35:28.074922–10:35:50.719996 UTC, worst absolute difference
8.25e-150. See [ROOT_JACOBIAN_REPLAY.json](ROOT_JACOBIAN_REPLAY.json).
This numerical derivative replay supports source correctness and is
not an existence result. No smaller-column endpoint, global compactness,
absence/convergence, row minimum or parameter-exclusion claim follows.
