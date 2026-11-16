# Agent2 complete hybrid convergence formal audit

**Full semantic/frozen-source PASS, 2026-11-16 UTC.** All six new
modules were read in full, including the final determinant16 proof.
All22 frozen files/19 modules matched
cac034cffcd5329b7a52452b4ee82a424822278f1b6e33cd5e2238cf2ccd0745 at
**12:54:04.687356–.688189 UTC**. Exact evidence is
[AGENT2_LEAN_FROZEN_CHECK.json](AGENT2_LEAN_FROZEN_CHECK.json).
Only propext, Classical.choice and Quot.sound are reported. Agent2
started no compiler; independent full dependency compilation is a
separate event.

SharpStochastic proves the sharp coordinate-difference bound from
finite positive-difference partitions, complementary probability
masses and the exact square identity. Nonnegative probabilities are
allowed, so no hidden strict-positive division occurs. The positive
denominator is1+(g^2-1)*x, and g>=1 covers the endpoint g=1. Its
oscillation coefficient is exactly(g-1)/(g+1), with the supplied
kernel cross-inequality bounded by g^2.

SharpFactors takes the minimum of this bound and the common-mass
bound for EACH factor, then multiplies. The posterior index order is
correct: the stored pi(i,j) is the output-column-by-row stochastic
factor after transpose. Multiplication of the inner inequality uses
the independently proved nonnegativity of the outer minimum. It is
not merely the minimum of the two product constants.

HybridJacobian proves the cross-inequalities for both actual normalized
factors by multiplying the K inequalities by positive common scalars.
The posterior cancellation has no spurious column z factor. Existing
physical common-row bounds apply globally; existing common-column
bounds apply on the expanded input box. Thus the actual derivative
has the desired mixed-factor bound there, with no assumed derivative
or contraction premise.

HybridLogPath keeps every interpolated input in that convex box,
uses the exact actual log derivative and scalar mean-value bound,
then normalizes without changing oscillation. HybridConvergence proves
every box/image/extrapolation and nonnegative-rate hypothesis, obtains
the unrestricted original cumulative recurrence and invokes the
already checked localized inertial theorem. Positive equal marginal
totals and R1_original yield positive limiting diagonal factors,
convergence of ACTUAL original matrices and both limiting marginals
from every positive original auxiliary start.

The general top accepts any valid supplied row-spread and column-ratio
bounds plus g>=1/Kcross<=g^2. Exact extrema are one permitted instance;
conservative bounds are valid too. Its square-root client accepts
Gamma>=1 and the true K cross-inequality, proves g=sqrt Gamma>=1
and g^2=Gamma, and instantiates that same theorem. No rank, covariance,
reachability, unknown balanced scaling or orbit-existence assumption
is introduced.

HybridExample3 binds literal K=[[1,1,1],[5,1,1],[1,5,1]], uniform r,
c=(1,1,60)/62, the actual spread/lower/upper arrays and g=5. Exact
finite arithmetic proves Theta_r=53/341, Theta_c=6389/11693,
hybrid3536/11693<1/3, old combined>1/3 and old sharp-square>1/3.
The all-start client calls the generic ORIGINAL convergence theorem
for every positive v. The separate determinant lemma proves detK=16.
Failure of old sufficient tests is not interpreted as divergence.

The final tops explicitly conclude Tendsto, positive limiting factors
and both marginals. The analytic explicit geometric matrix rate and
uniqueness conclusions are not separately stated by those tops. The
infinite L/T family, row-coordinate reproof and canonical-pair volume
results also retain their own coverage. This completed generic/formal
example audit is not a new solver cut or a literature-priority claim.

Coordinator complete fresh19-module independent replay passed
12:56:38.729021 UTC, started12:55:25.939172 UTC, matching all22
frozen files. ROOT_REBUILD.json records the complete empty-cache
coverage and exact unchanged scopes. Agent3's separate complete
empty-cache19 replay passed12:54:46.814669. Agent2 ran no compiler.
