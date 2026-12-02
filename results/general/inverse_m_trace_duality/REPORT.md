# Exact trace certificates and a strict local shared-entropy reserve

The universal positive-prior trace comparison has an exact positive
quadratic certificate. For the unequal-clock class, that certificate
reduces to ONE strictly concave scalar maximization with a proved
positive branch. The shared-entropy threshold remains globally open.

A separate local theorem proves that threshold strictly near the
uniform input for each fixed positive symmetric PSD kernel in at least
three labels. These are finite analytic theorems; no scalar root or
certificate has been numerically evaluated.

## Exact finite comparison and duals

For a strictly positive symmetric stochastic matrix P and a positive
probability z retain the SAME functions

    A(p)=sum_i z_i*(Pp)_i^2/p_i,
    v=P^2z, B(p)=v dot p,
    rho=z*P(1/(Pz)), sum rho=N.

The comparison p ranges over all positive vectors, up to ONE common
scale. This is a sufficient enlarged domain; it does not declare
every comparison prior to be physically produced.

The [complete161-line quadratic-dual proof](../../../proofs/general/inverse_m_trace_duality/PROOF.md)
establishes, for EVERY fixed real s,

    A(p)/B(p)>=s for ALL positive p
      iff some x>0 satisfies 2P(sqrt(z)*x)-x^2>=s*v.

The exact completed square proves sufficiency. Boundary coercivity,
the Hessian graph-Laplacian and its unique positive minimizer prove
necessity and an attained max-min formula. For an inverse-M kernel,
the proof also gives a positive Dirichlet-root lower bound; it does
not prove that candidate meets the shared-entropy threshold.

For `P=diag(d)+a*a^T/k`, `a>0`, `sum a=1`, `k>max a`, and
`d_i=1-a_i/k`, the
[complete160-line scalar proof](../../../proofs/general/inverse_m_trace_duality/SCALAR_DUAL.md)
defines

    H0=sum_i a_i*d_i*z_i,
    E_i=d_i^2*z_i+2*a_i*H/k-s*v_i,
    G_s(H)=H0+sum_i a_i*sqrt(z_i)*sqrt(E_i)-H.

Its domain is exactly `H>max_i k*(s*v_i-d_i^2*z_i)/(2*a_i)`.
Every square root is strictly positive there. The all-prior bound
is EQUIVALENT to `max G_s>=0`. The maximum is attained at the unique
interior zero of its strictly decreasing derivative. The positive
branch and reconstruction of the unique prior optimum are derived,
without an assumed duality gap or discarded zero-radicand equality.

For THREE labels the proposed threshold is
`s=(rho0*rho1*rho2)^(1/4)`. Its global scalar feasibility is NOT
proved. No entropy of a component kernel replaces the actual rho.
The [separate normal-form result](../../3x3/inverse_m_trace_reductions/REPORT.md)
identifies precisely the positive symmetric inverse-M three-label
class to which the strict clock parametrization applies.

## Strict local sign of the true quarter-product target

The [complete187-line local proof](../../../proofs/general/inverse_m_trace_duality/LOCAL_RESERVE.md)
uses the true minimizing ratio lambda(z), rather than a sufficient
Minkowski relaxation. Put `e=ones/N`, `C0=I-P` and let sigma be the
smallest singular value of C0 on the mean-zero space. It derives

    p(e+t*d)=e+(t/2)*d+O(t^2),
    log lambda(e+t*d)=-(N*t^2/4)*||C0*d||^2+O(t^3),
    sum log rho=-(N^2*t^2/2)*||(I-P^2)d||^2+O(t^3).

For each fixed strictly positive symmetric PSD P and N>=3, a
sufficiently small positive neighborhood of e therefore has

    log lambda(z)-(1/4)*sum log rho
      >=N*(N-2)*sigma^2*||z-e||^2/16.

It is strict off e. The radius is not evaluated or uniform at
reducible boundaries, where prior uniqueness may fail. This is
LOCAL for the broader PSD class, not a global PSD closure.

Only for THREE labels, at a literally bound actual delayed-trace
step in this neighborhood, the result pays `K/4` plus the displayed
positive quadratic term, where `K=-(1/3)sum log rho`. It supplies no
all-start entry or global work sum.

## Review and remaining obligation

The three unchanged proof bodies total508 lines. Root, Agent3 and
Agent4 each independently reviewed every complete body: nine full
mathematical and scope gates. The [final gates](ANALYTIC_FINAL_GATES.json),
[source check](AUTHOR_SOURCE_CHECK.json),
[equivalence record](PUBLIC_SOURCE_EQUIVALENCE.json),
[direct dependencies](DIRECT_DEPENDENCIES.json),
[verification note](VERIFICATION.md) and
[source manifest](ANALYTIC_SOURCE_MANIFEST.json) preserve their exact bytes.

No solver, period, coefficient program, CAS, numerical root, trajectory,
interval job or compiler run belongs to these results. Precision and
solver-variable/assertion counts are inapplicable. Specialized Lean is
pending, and the previous UNKNOWN query attempts are not reinterpreted
as evidence. Global inverse-M shared-entropy feasibility, general actual
switch work and unrestricted positive3x3/3xn/mx3 convergence remain open.
All earlier frozen packages and README are unchanged.
