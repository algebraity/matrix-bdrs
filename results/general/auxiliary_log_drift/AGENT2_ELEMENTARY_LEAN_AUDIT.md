# Agent2 full elementary auxiliary-chain semantic audit

**PASS, 2026-11-16 UTC.** All four new sources were read in full:
AuxiliaryLogGain, OriginalAuxiliaryGain, CycleProduct and
PeriodicCycleProduct. All17 frozen files/15 Lean modules matched
at **11:44:52.574309–.575213 UTC**, manifest
`96e0765c0a4ed292aa26f7b2537a1cb9a8a4f91432a55c7bda1249fb9b3be480`.
The closure reports only propext, Classical.choice and Quot.sound.
No Agent2 compiler was started; independent fresh replay is separate.

The formal logMean is exactly sum(c_j log v_j)/sum c, matching
the normalized scalar in the analytic proof. The actual mass is
v_j*colDen(X,r,v)_j, whose sum is sum r. The ratio lemma binds it
to c_j*v_j/colUpdate(X,r,c,v)_j, rather than to an independently
normalized auxiliary. Exact gain follows by positive log division.
Equal positive totals give KL nonnegativity, and the strictly
positive coordinate gap proves equality iff the literal update
is identical. No matrix-equality converse is smuggled in.

OriginalAuxiliaryGain proves positivity of every actual matrix
and auxiliary and transports the identity, monotonicity and
equality to every iterate from any positive start. At iterate0
the state auxiliary is the prescribed v^-1, so the next-state
statement matches the first update. No periodicity, rank or
reachable-state assumption restricts these tops.

The cycle identity covers arbitrary finite next permutations
with positive phase representatives and arbitrary positive gauges.
Inverse/next reindexing telescopes exactly. Equal-total positivity
is imposed for nonnegative KL and product>=1. Product equality
forces every phase entropy zero, hence input=Sinkhorn(input)
and input=lambda*next. Subtracting two coordinate logs gives
a finite harmonic sequence. The proved sum-of-edge-squares
identity forces adjacent projective phases proportional, even
on nontransitive phase permutations and rank-deficient kernels.
The strict top correctly requires a nonproportional EDGE; it
does not infer edge variation merely from two different components.

The Fin-p clients use t-1/t+1 via finRotate, with p nonzero.
Anchored unequal adjacent vectors give strict product>1. The
Euler client substitutes the actual phase mass identity to
remove lambda, retaining all positivity and actual transition
hypotheses. No common-gauge, covariance or probability-total-one
assumption is silently introduced.

These tops certify the elementary gain and phase KL/product
identities. The compactness/local-basin convergence equivalence
and uniform exponential drift remain separately analytic. The
literal v^(t+p)=Lambda*v^t scalar-lift formula and the point
bound Lambda>2^22 are not explicit conclusions of these four
new files, despite their separate proved analytic derivations.
No new numerical root, global convergence theorem or automatic
production cut is inferred from this generic formal chain.
