# Periodic orbit row compression

Agent 4; derivation recorded 2026-11-16 01:01:39 UTC; independent
analytic audit by Agent 2 received during 01:01–01:02 UTC.

**Claim proved mathematically:** a positive-matrix BDRS projective orbit
of period \(p\) on \(n\) columns has a witness with at most
\(p(n-1)+1\) retained positive rows. Rational data admit rational
compression. Total row mass, the positive column marginal, and all
finite orbit transitions are preserved. Cycle stability is not preserved
by the statement.

Rank-sensitive sharpening recorded 2026-11-16 01:08:35 UTC: if
\(t=\operatorname{rank}(M)\), at most \(p(t-1)+1\) rows suffice.
The proof uses stacked responses in the \(p\)-fold row span of \(M\).

* Matrix sizes: arbitrary \(m\times n\); consequence at most 31×6 for
  a six-cycle, and at most 9×3 for a hypothetical four-cycle.
* Parameter region: all strictly positive matrices, positive equal-total
  marginals, and positive period-\(p\) projective orbit states.
* Periods: every finite \(p\ge1\); nonconvergence consequence requires
  at least two distinct projective state directions.
* Solver/version, variables/assertions: not applicable; finite-dimensional
  linear-algebra proof, with no SMT or LP query.
* Precision: exact real arithmetic; exact rational operations suffice
  when given rational input. No floating-point/interval computation.
* Verification: Agent 2 independently checked the annihilating
  functionals, sign-changing dependences and weight elimination.
  Lean verification and concrete compressed-witness certification remain
  pending; no solver-ready lemma is claimed before Agent 3's check.

[Complete proof and direct initialization bridge](../../../proofs/general/row_compression/PROOF.md).
Lean directory: pending; no Lean coverage claimed.

The 31×6 consequence is an existence bound from a theorem. It is not
yet the project's concrete SAT certificate for a smaller matrix; that
must have its own size-specific result and exact witness.
