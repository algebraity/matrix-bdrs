# Agent4 complete elementary auxiliary Lean audit

Recorded **2026-11-16T11:48:35.494239+00:00**. All four NEW source bodies read in
full and frozen15-Lean/17-file closure verified: **PASS**, manifest
96e0765c0a4ed292aa26f7b2537a1cb9a8a4f91432a55c7bda1249fb9b3be480.
See [AGENT4_LEAN_ELEMENTARY_CHECK.json](AGENT4_LEAN_ELEMENTARY_CHECK.json).
Agent3's reported final object is11:42:43.947073 UTC, standard three
axioms only. Own/parent cold compilation is separately recorded;
Agent4 launched no duplicate compiler.

AuxiliaryLogGain defines the LITERAL weighted log mean and h=v*D_X(v),
binds h exactly to c*v/colUpdate, and proves the entropy gain for
the actual unrenormalized column update. The identity is algebraic.
Monotonicity and strict equality additionally require equal total
r/c mass and strict positivity; these hypotheses are present.
Positive total c follows from the nonempty finite positive column
index. Equality means the literal auxiliaries agree, not merely
that they are proportional. No probability-total-one restriction
is silently imposed.

OriginalAuxiliaryGain proves original-step and every-iterate
positivity and applies the exact identity/nondecrease/equality at
EVERY actual bdrsStep iterate from ANY positive matrix/start.
Initial iteration0 is the stored starting auxiliary; the first
step is its actual column update. No independent source-map orbit
or scalar normalization replaces that update.

CycleProduct proves the finite phase entropy identity with arbitrary
positive phase gauges and arbitrary finite permutation of times.
Permutation sums telescope both forward/backward logarithms. Common
marginal total gives nonnegative entropy and product>=1. If the
product is1, every entropy vanishes; the normalized log directions
are finite harmonic functions along the time permutation. The
explicit edge-square identity makes all adjacent differences zero.
Hence every edge is projectively fixed, and an actually moving
edge forces STRICT product>1. This uses no local-basin theorem,
full-rank assumption or nonlinear fixed-point uniqueness. For a
nontransitive time permutation it correctly speaks of adjacent
edges, not falsely claiming all components have one common phase.

PeriodicCycleProduct binds the permutation to actual Fin p modulo-p
previous/current/next indices, including the normalized anchor client.
The Euler-data client eliminates lambda EXACTLY as
sum_j c_j*x_tj^2/(x_prevj*x_nextj) divided by sum_i r_i. The latter
sum is positive, all denominator hypotheses are present, and the
strict product is a NECESSARY constraint on ACTUAL phase images.
No sufficiency or new orbit-existence theorem is implied.

Formal scope is precisely analytic Sections1/5's elementary layer:
actual-step KL gain/monotonicity/equality and exact phase product/
strictness clients. Bounded-G iff matrix convergence, compactness,
uniform exponential drift on every bad trajectory, the quantitative
compact7 Lambda>2^22 bound and its literal p-step scalar identity
are NOT claimed newly formal by this closure. Their separate
analytic reviews remain intact. No solver query, search worker,
new point data or own compiler was used.
