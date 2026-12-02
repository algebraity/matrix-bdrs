# Convergence from asymptotic row groups and quiet temporal blocks

Two new analytic results reduce the five-distinct-row-direction proof
objective to concrete questions about actual row responses. Each complete
proof has passed three independent full mathematical and original-history
reviews. Specialized Lean verification is pending. Neither result proves
that four row directions always converge.

For the same original positive kernel, targets and cumulative columns, write

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=S_K(z_n).

The results permit every positive original start and arbitrary finite column
count. Positive row and column targets may differ and have any common total.
No period, heavy-row pattern or reset architecture is assumed.

## At most two asymptotic row groups

The [complete six-section proof](../../../proofs/general/two_group_row_clock_convergence/PROOF.md)
shows whole original convergence if the rows can be partitioned into at
most two groups such that every within-group ratio

    (K_i dot z_n)/(K_k dot z_n)

has a limit. The fixed positive kernel automatically bounds these ratios
above and away from zero. The theorem imposes no ordinary-rank condition.

One fixed positive two-row comparison reproduces the original ordinary
response with an error tending to zero along the actual inputs. The proof
derives a common compact pair box, uniform finite capture by the completed
two-row theorem and a local contraction. It then proves convergence of
the actual perturbed history without requiring summable errors. Continuity
and Euler's identity restore the SAME original positive scaling factors
and BOTH original target marginals.

With three rows, convergence of any one pair ratio suffices. With four
rows, a settled triple and a singleton suffice, as do two settled pairs.
Consequently any remaining failure needs at least three equivalence
classes of rows under convergence of these actual ratios. The existence
of the needed limits is not proved automatic.

## Four rows of rank three: a finite quiet block suffices

The [complete seven-section proof](../../../proofs/4xn/vanishing_temporal_null_convergence/PROOF.md)
strengthens the earlier
[exact temporal compression theorem](../../4xn/temporal_row_compression/REPORT.md).
For four distinct positive row directions with ordinary rank three, fix
a nonzero vector beta spanning ker(K^T), and define

    B(z)=(beta_i*(K_i dot z))_i / ||(beta_i*(K_i dot z))_i||_2,
    delta_n=||B(z_(n+1))-B(z_n)||_2.

Vanishing delta_n implies whole original convergence. More strongly, for
each fixed model there are some finite H and eta>0 such that any actual
H-step block with every delta<=eta, after both cumulative profiles are
produced outputs, forces convergence. These constants are qualitative.
The proof derives the original fixed point and its open local basin;
compactness then reduces a hypothetical arbitrarily long quiet sequence
to the exact compression theorem. No infinite perturbation argument or
arbitrary-box invariance is assumed.

Every remaining failure in this case must therefore satisfy

    liminf_N (1/N)*sum_(n=3)^(N+2) delta_n^2 >= eta^2/H > 0.

In particular, even a zero subsequential average suffices for convergence.
The same defect is bounded above by eight times the sum of the two
first-to-second Radon-side temporal KL divergences. A failure requires a
positive lower average of that information as well. Its moving weights
cannot be substituted for the original row targets; the required global
information budget remains unproved.

## Verification and scope

The [final review index](FINAL_MATH_GATES.json) records three independent
full gates for EACH proof. The [source equivalence record](PUBLIC_SOURCE_EQUIVALENCE.json)
authenticates the unchanged reviewed bodies, including the sole final
logarithmic-coordinate clarification in the second proof. Historical
before-use headers in those bodies retain their original pending-review
wording; the final receipts supersede that review status. The
[verification note](VERIFICATION.md) separates analytic review from Lean.
The [manifest](ANALYTIC_SOURCE_MANIFEST.json) pins all new files and direct
closed dependencies and checks the earlier frozen packets without edits.

Derivation and publication UTC times are recorded in the author and
publication records. Shapes are arbitrary finite m-by-N for the first
conditional theorem, and four-by-N of rank three for the second. Parameters
are all strictly positive data satisfying the displayed actual-history
conditions. There was no new solver, compiler, mathematical program,
numerical rank test or interval calculation. Period, solver version,
variables/assertions and arithmetic precision are inapplicable to these
exact real proofs. README is unchanged.

The unrestricted rank-three cases with three or four rows, and the
full-rank four-row case, remain OPEN. The team's primary objective is
still to prove convergence for every matrix with at most four distinct
positive row directions, including aperiodic histories.
