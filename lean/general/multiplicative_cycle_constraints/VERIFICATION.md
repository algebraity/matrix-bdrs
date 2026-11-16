# Multiplicative cycle necessity for every positive matrix

The complete matrix-potential and orbit-data theorems compiled successfully
at **2026-11-16 01:30:53 UTC**, Lean 4.35.0, standard axioms only.
Run `bash code/general/multiplicative_cycle_constraints/check_lean.sh`
for the complete current source chain. The generic checker documents
read-only mathlib paths, overrides, one-worker execution and scratch artifacts.

`logarithmic_tangent` proves directly from the scalar logarithm tangent
inequality and finite-sum identities that, for F(z)=Σr_i log((Kz)_i),
D(z)=Kᵀ(r/(Kz)) and R=Σr_i,

`F(w)−F(z) ≤ R log((D(z)·w)/R)`.

It normalizes the positive ratios (Kw)_i/(Kz)_i by their exact weighted
mean and proves the cancellation rather than assuming a log-homogeneity
or Jensen inequality premise.

`multiplicative_permutation_constraint` considers any finite family of
positive inputs z_k and any permutation π of its index type. It telescopes
the actual potential, proves positivity of all pairings and concludes

`∏_k (D(z_k)·z_{π(k)}/R) ≥ 1`.

`orbit_data_ratio` assumes an actual positive Sinkhorn relation
S(z)=λq, with positive λ,q, and derives

`(D(z)·w)/R = (Σ_j c_j w_j/q_j)/(Σ_j c_j z_j/q_j)`.

The Euler identity used here is proved by the existing exact marginal
mass lemma. No value of R or λ, or marginal normalization, is assumed.

The top `orbit_data_permutation_constraint` combines these identities:
for every finite family with S(z_k)=λ_k q_k,

`∏_k (Σ_j c_j z_{π(k),j}/q_{k,j})/(Σ_j c_j z_{k,j}/q_{k,j}) ≥ 1`.

Here q_k denotes the **target image** at input z_k. In a BDRS orbit it is
the next cumulative direction. This indexing distinction is essential for
the reduced solver queries.

Any directed cycle of any subset of candidate inputs is covered by using
that subset as the finite index type and its cyclic permutation. The
vectors themselves need not be distinct. Thus pair, triangle and longer
subset constraints all follow, for every row count and every positive
matrix. These are necessary orbit conditions, not sufficient realization
conditions and not a convergence theorem.

Agent4 independently audited the semantic correspondence at
2026-11-16 01:31:43 UTC. All top axiom reports contain only propext,
Classical.choice and Quot.sound, with no `sorry`, custom axioms,
native-decide, solver, interval or floating-point premises.
Analytic proof:
[PROOF.md](../../../proofs/general/multiplicative_cycle_constraints/PROOF.md).
