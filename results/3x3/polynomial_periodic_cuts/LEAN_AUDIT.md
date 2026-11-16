# Formal positive periodic-profile exclusion and polynomial cuts

Recorded 2026-11-16T13:37:23.343940+00:00. Complete Lean verification of the arbitrary-profile bridge in [FORMAL_PROFILE_ROUTE.md](../../../proofs/3x3/polynomial_periodic_cuts/FORMAL_PROFILE_ROUTE.md), using two new sources [HybridProfiles.lean](../../../lean/3x3/polynomial_periodic_cuts/HybridProfiles.lean) and [HybridPolynomialCuts.lean](../../../lean/3x3/polynomial_periodic_cuts/HybridPolynomialCuts.lean). The final new object completed 2026-11-16T13:31:47.569889+00:00; all top theorems use only propext, Classical.choice and Quot.sound.

`positive_recurrence_matrix_converges` exposes the existing normalized-box/path contraction for ANY strictly positive exact raw recurrence Q. The first two raw vectors are arbitrary. After the unrestricted image prefix, the frozen normalized inertial convergence argument applies and R1_original reconstructs the actual seed K diag(Q1), start Q1/Q0, a positive diagonal scaling limit and both prescribed marginals. The finite physical kernel K is not incorrectly treated as the only literal original matrix.

`periodic_profile_rate_ge_third` takes arbitrary positive x_n, independent positive phase gauges, a positive projective period and two unequal normalized direction values. The frozen ray-lift has Q0=x0,Q1=x1, so its actual seed is EXACTLY the same seed as the frozen periodic nonconvergence theorem. This contradiction proves hybridRate>=1/3. No pairwise phase injection, current-one slice, common gauge, rank, permutation or covariance condition appears. Repeated individual current values are allowed. Positivity and equal total marginal masses are explicit.

`min_product_ge_iff` proves the complete four-case minimum-product identity. With chi=(g-1)/(g+1), g>=1 and nonnegative u,v, `min_sharp_product_ge_third_iff` proves equivalence with ALL FOUR denominator-cleared inequalities:

* 3(g-1)^2>=(g+1)^2;
* 3(g-1)u>=g+1;
* 3(g-1)v>=g+1;
* 3uv>=1.

The composed `periodic_profile_polynomial_cuts` identifies u,v with the formal row/column overlap complements, whose nonnegativity follows from the explicit finite certificates. Every comparison is NONSTRICT. The equality boundary is preserved. Valid conservative bounds suffice; the theorem does not require exact extrema.

The [frozen manifest](../../../results/3x3/polynomial_periodic_cuts/LEAN_SOURCE_MANIFEST.json) is SHA2569c352e410f98fc1e3da7c213a04d373c5dcd041a94c5a4e4a2d312a9f13d3f1d and covers22 modules/26 files. Its20 inherited Lean files are unchanged. Canonical complete replay:

```bash
bash code/3x3/polynomial_periodic_cuts/check_lean.sh
```

Agent3 independently ran that complete22-module driver in an EMPTY isolated cache from 2026-11-16T13:33:08.961982+00:00 through 2026-11-16T13:34:33.164583+00:00, exit0, all26 hashes matched. The root coordinator independently repeated the whole empty-cache22-module closure from 2026-11-16T13:33:38.707460+00:00 through 2026-11-16T13:35:03.169281+00:00, exit0, all26 hashes and22 ordered compiler exits checked, final tops standard3 axioms. Records: [AGENT3_REBUILD.json](../../../results/3x3/polynomial_periodic_cuts/AGENT3_REBUILD.json), [ROOT_REBUILD.json](../../../results/3x3/polynomial_periodic_cuts/ROOT_REBUILD.json). Agent2 and Agent4 fully read both new sources and checked all frozen hashes; their separate audit records are adjacent.

The finite cyclic-index lift, positive polynomial encodings, exact canonical/max specification, strict image/class clauses and query-emitter are SEPARATE bindings. This22-module theorem does not claim those literal clients or a solver result. No exploratory SAT or unverified UNSAT is promoted by it. A new finite-query extension may import this frozen chain without changing it.
