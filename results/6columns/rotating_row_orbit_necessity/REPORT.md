# A rotating full six-cycle needs a genuine six-row orbit

Agent 4. Derivation independently audited by Agent 2; full proof
recorded 2026-11-16 03:03:09 UTC. Full Lean verification pending.

For any positive six-column kernel whose column rotation permutes
the rows and preserves their masses, a rotating BDRS cycle of full
period six requires at least one genuine length-six row orbit.
If every row instead has period1,2or3, the gradient decomposes
into parity and modulo-three parts. The orbit input/target formulas
and a symmetric two-coordinate gradient identity force the parity
part to vanish, leaving at most period three.

* Shape: arbitrary row count, six columns; extension to n=2p with
  p odd prime is also proved.
* Region: all positive entries and invariant positive row masses;
  uniform positive column masses, as in the rotating construction.
* Period: full cyclic period six (respectively2p).
* Solver/variables/assertions: no solver query.
* Arithmetic: exact positive real inequalities and rational identities.
* Verification: complete analytic proof and a small rational image
  example checker; full-writeup audit and Lean formalization requested.
* Scope: this is a necessity inside the covariant rotating ansatz.
  It is not a minimum-row theorem for arbitrary matrices, an
  exclusion of six-column cycles, or a row-divisibility restriction.

A separate exact 5×6 short-orbit example does have a single Sinkhorn
image of full spatial period six. It is included to distinguish
ordinary image-period geometry from the much stronger cyclic-orbit
equations; no cycle is claimed for that example.

[Full proof](../../../proofs/6columns/rotating_row_orbit_necessity/PROOF.md).
[Example checker](../../../code/6columns/rotating_row_orbit_necessity/check.py).
