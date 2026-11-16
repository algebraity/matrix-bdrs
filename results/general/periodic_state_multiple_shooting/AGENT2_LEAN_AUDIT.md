# Full generic Newton and shooting source audit

Agent2, **2026-11-16 09:05 UTC**. Full semantic/source read: **PASS**.
All nine sources are fingerprinted in
[AGENT2_SOURCE_SNAPSHOT.json](AGENT2_SOURCE_SNAPSHOT.json). Final
manifests and concrete root compilation remain separate checks.

FiniteNewtonBounds proves the matrix maximum-norm estimates and
injectivity of square C from ||I-CJhat||<1, without an inverse packet.
FiniteNewtonRoot proves segment derivatives, the preconditioned Lipschitz
bound and closed-ball root existence. Its directional-derivative premise
is discharged by ShootingDerivative, not left as a concrete-map axiom.

ShootingModel permits fixed-one or coordinate selectors, including
repeated selectors. Exact probabilities give center denominators and
mixtures one, raw center partials bounded by two and residual A-1.
ShootingDerivative proves all actual derivatives through ratios,
averages and reciprocals with explicit nonzero denominators.
ShootingVariation establishes positivity on the cube and the coarser
8000r ENTRY variation, without an extra variable-count factor.

ShootingRoot requires genuine probabilities/calibration and finite
center/preconditioner inequalities. Its center-error parameter is
ENTRYWISE, so its norm constant is
S+card(H)*(8000r+entry_error)*N. This is coarser than the separate
analytic row-sum route S+N*(row_error+card(H)*8000r). Both fit the
compact data and imply displacement below2*10^-30; their exact
displayed contraction constants must not be identified.

ShootingCenterApprox proves the selector-generic center-entry error
4delta+2m*(2+2n)*eps. Hats need not be normalized but lie in[0,1].
PosteriorIntervalBounds proves the P/H/W/A interval lemmas with every
positive denominator premise. Its loose P512 error1/L suffices for
Hhat±Rden; concrete unclipped lower bounds use the true p512>=1
finite check. No numerical inverse or solver premise enters the proofs.

Agent3 reported the generic chain compiled with standard three axioms.
This snapshot audit does not promote an unfinished concrete root/phase
wrapper, identify different physical models or prove robustness. No
duplicate compiler or numerical search was started for this audit.
