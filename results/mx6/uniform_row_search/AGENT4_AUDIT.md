# Independent audit of the uniform-row continuation model

Agent4. Read the full source and audited its residual and derivatives.
**PASS 2026-11-16 05:02:23.695306–05:02:24.908341 UTC.** Frozen
source SHA256 `a29274a2f6d3e6c4fe69264af8794b54401f587e068d8c264c1d419ed6c99c10`.
This is a guidance-model audit, with no root or orbit existence claim.

For q-log control k, z_j=q[j+1]^2/q[j+2] has logarithmic derivative
g_jk=2 delta[j+1,k]−delta[j+2,k]. Each row posterior therefore has
derivative p_ij(g_jk−sum_h p_ih g_hk). Averaging rows gives exactly
response_q_jacobian's formula. Seed-log controls have the analogous
feature indicator for the cyclic seed entry. The target is the normalized
vector z_j/q_j, whose derivative subtracts delta[j,k] from g and then
centers by the target probability. All implemented signs and indices
match these formulas.

The mass path uses positive weights
(1−t) normalized_source_mass+t block_length/m. They have total one
for every t∈[0,1] and give row mass exactly1/m at the endpoint.
These weights are constant with respect to each seed/q derivative.
Its residual is current_response−current_target. The response path
instead uses the moving-q baseline, so its q derivative must include
the baseline term as implemented. The scale vector is fixed at the
initial q and is correctly treated as constant in every derivative.

The first five equations imply the sixth because both exact vectors
have mass one. Initial mass centers are normalized before continuation;
this can shift the approximate starting solution slightly. The code
therefore correctly performs an initial correction rather than treating
the numerical center as an exact certified root. Seed jitter and q
exponent changes also remain guidance. Fixed q2 different from q4 and
q5 prevents periods1,2,3 throughout the free-q continuation, because
only q0,q1,q3 are varied.

The [independent checker](../../../code/mx6/uniform_row_search/audit_jacobians.py)
loads the production core from its AST, without running any continuation
worker. Its reference residuals and all derivatives are computed by
**exact rational raw quotient differentiation**, independently of the
posterior-covariance formulas. It checked both paths at t=1/3 and1,
using the compact18 and44-row source layouts at fixed positive
perturbed seed/q values. Across eight cases, **1140 Jacobian entries
and40 residual entries** matched the160-digit implementation with
maximum absolute error below4e-159. The reference contains no finite
difference approximation. Exact data hashes and per-case errors are in
[the replay record](AGENT4_JACOBIAN_REPLAY.json).

Scope: shapes18/44 by6 for semantic checks; production supports the
five requested sizes18/30/42/44/48, target period six, positive exact
source parameters and fixed evaluation points specified by the checker.
Solver none, variables/assertions0/0; exact Fraction reference plus
160-digit mpmath1.4.1 evaluation; interval precision not used.
No continuation search was launched by Agent4. Successful endpoint
guidance still needs exact/interval root certification and the full
original-initialization binding before a uniform-row witness is claimed.
