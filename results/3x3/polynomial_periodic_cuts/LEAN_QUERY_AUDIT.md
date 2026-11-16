# Formal finite polynomial query to the four hybrid cuts

Agent3, recorded 2026-11-16T13:50:55.326937+00:00. Seven new sources close the finite/positive-polynomial part of the [pre-use bridge](../../../proofs/3x3/polynomial_periodic_cuts/FORMAL_CLEARED_ROUTE.md), importing the unchanged frozen22-module profile theorem. Final object 2026-11-16T13:43:39.709352+00:00, all printed tops standard3 axioms. The frozen29-module/36-file manifest is SHA2564d43cbf96ec6095e928cbcc7c9e6f10a3b293dee0b7647c9498216a1062144e0. It pins the immutable production query SHA2566d4128e2d2e1406d1ad82fb1a74180983a9b01509fffb7e42cf2df11bfa34019 as provenance.

The Lean statements are the mathematical formulas of the emitter; Lean does not execute Python or verify a solver verdict. The finite period is arbitrary p>0 with type Fin p. All q coordinates are positive, only the last coordinate is anchored1, and the sole nonconstancy premise is a coordinate different from its phase-zero value. Phase zero is free, and repeated individual current values are allowed. No rank, determinant, covariance, permutation profile or pairwise phase injection is imposed.

`FiniteProfiles` defines x_n=q_(n-1 modp), proves its exact shifts and all finite phases, and proves the actual seed identity Kdiag(q0),q0/q(-1). The finite cyclic phase equations therefore feed the SAME original recurrence used by the frozen profile exclusion, including its initial previous/current pair.

`PolynomialTransitions` binds the positive input relation z_j*prev_j=scale*cur_j^2, inverse-row equations a_i(Kz)_i=r_i, and the gradient representative D_j=gamma*sum_i K_ij*a_i. The normalized transition equations imply a single positive raw gauge gamma*c_anchor/(scale*D_anchor). Every denominator is explicitly positive. Input and gradient scales are independently allowed; no common phase multiplier is assumed.

`QueryOverlaps` constructs lower_jh=min_i K_ij/K_ih and upper_jh=C_jh*lower_jh. The emitted column cross inequalities prove both bounds, and their quotient is EXACTLY C_jh. Thus the tau equations identify the formal column weights with the exact variables in the query. The positive theta denominators identify the row weights too. The proof needs only VALID upper cross bounds. Exact attaining equalities and the max equality for g are extra query premises, so every exact-max assignment is covered without incorrectly asserting that an arbitrary upper bound is an attained extremum.

`QueryPairBounds` closes both orientations for every unordered row and column pair, including equal indices, and binds the three symmetric pair variables in the emitter's order(01,02,12). `FinitePolynomialQuery` composes these algebraic identities with the finite profile theorem.

`ClearedThree` defines the literal three-coordinate products omitting one index and proves their full product identity. The input ztilde_j=qcur_j^2*product_(h!=j)qprev_h has scale sigma=product qprev. The literal E_j=sum_i r_i K_ij product_(l!=i)L_l equals gamma*D_actual(ztilde), gamma=product L>0. These are kernel-checked identities, not inferred from output coefficients.

The final `QueryThree` tops `factored_query_four_cuts` and `cleared_query_four_cuts` cover all three emitter encodings. Factored and cubic differ only by naming the exact gradient expression, which the former theorem accepts explicitly. The last-coordinate input equation and last-coordinate transition are proved redundant from the anchors. The cleared top constructs its positive inverse variables and scales internally, so it does not require nonexistent SMT auxiliary variables. The result is ALL FOUR NONSTRICT clauses at the exact theta/tau/g assignment; no equality boundary is discarded.

Canonical complete replay:

```bash
bash code/3x3/polynomial_periodic_cuts/check_query_lean.sh
```

Agent3 ran the complete29-module canonical driver in an EMPTY isolated cache from 2026-11-16T13:45:18.457452+00:00 through 2026-11-16T13:47:05.606071+00:00, exit0. All36 frozen hashes,29 objects and54 permitted/subset axiom lists were checked. The coordinator independently reused the byte-identical objects of its freshly cold-rebuilt22-module base and compiled all SEVEN new modules from 2026-11-16T13:45:29.382692+00:00 through 2026-11-16T13:45:54.430357+00:00, exit0. That coordinator method is22+7 incremental verification, not another whole29 run. Records: [AGENT3_QUERY_REBUILD.json](../../../results/3x3/polynomial_periodic_cuts/AGENT3_QUERY_REBUILD.json), [ROOT_QUERY_REBUILD.json](../../../results/3x3/polynomial_periodic_cuts/ROOT_QUERY_REBUILD.json). Agent2 has a full seven-source/frozen-hash PASS; Agent4 also completed a full seven-source and36-hash audit at14:00:48 UTC; its separate receipt is adjacent.

The canonical diagonal-gauge completeness, known-family-complement Boolean clause, strict image/class exclusions, optional H-product assertions and actual solver implementation/proof checking are SEPARATE statements. This result closes the positive finite recurrence and four hybrid clauses at the emitted data, not all assertions in every campaign configuration. It supplies no SAT witness, verified UNSAT, global three-by-three convergence, least period from nonconstancy at arbitrary p, or conclusion outside optional parameter boxes.
