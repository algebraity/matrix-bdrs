# Deriving small-force output storage from the same actual posterior

Root, 2026-11-17 UTC. Complete derivation BEFORE TraceForcePotential.lean.
This is the actual one-small-force client of the fully reviewed8ee route,
Section7. The same12d+9beta, tau/64 and tau/2 interfaces are retained.
An already verified Taylor inequality gives a shorter first estimate;
there is no new input condition, numerical calculation or assumed state.
All earlier source bytes remain unchanged.

## 1. Literal definitions and actual force control

Let K>0 be3-by-3 with diagonal one and satisfying EntryCriterion. Use
exactly the existing physical profile exp(z), posterior A, column masses
nu, potential V, centered force g=actualForce(K,z), actual output z-g,
and W=actualStorage. Here z is ANY Euclidean three-vector; it need not be
mean-zero or belong to an assumed history. Put d=detectionD(K)>0.
The only dynamical hypothesis of the intended theorem is ||g||<=d.
The entry criterion already derives

    d<=1/16, d<=tau/1536, beta<=tau/1152, tau=1/65536.

The actual identity physicalGradient(K,z)=centeredSoftmax(g), together
with g's derived mean zero and the global verified Taylor estimate gives

    ||physicalGradient-g||<=9||g||^2/4.

Since 0<=||g||<=d<=1/16, one has ||g||^2<=||g||/16. The triangle inequality
therefore gives ||physicalGradient||<=2d. Each literal component is
nu_j-1, so its absolute value is at most2d. Thus

    sum_j |nu_j-1|<=6d<=12d.

All probabilities, norms and gradients here refer to the SAME physical
K and z. No bound on future velocity, position or scalar gauge is used.

## 2. Exact diagonal division bounds the bare row ratios

Let f_ij=Aij off the diagonal and zero on it, e_i=sum_j f_ij and
Eoff=sum_i e_i. The verified actual flow theorem gives

    0<=Eoff<=sum_j |nu_j-1|+9beta
            <=12d+9beta<=tau/64<1/2.             (1)

For each row, nonnegativity gives0<=e_i<=Eoff. Literal row probability
normalization gives Aii+e_i=1. For the existing rowOffRatio R_i>=0,
its exact diagonal identity is Aii=1/(1+R_i), hence

    e_i*(1+R_i)=R_i.

Since e_i<=1/2, multiplying that bound by R_i>=0 proves R_i<=2e_i.
Summing the three rows gives

    sum_i R_i<=2Eoff.                            (2)

Every denominator is at least one. No row-ratio assumption is supplied;
(2) is derived from the physical posterior and its actual diagonal.

## 3. Actual output, storage and precise implementation interface

The actual output is exactly z-g. Since ||-g||=||g||<=d<=1/16<1/4, the
already proved rowOffRatio_add_bound gives R_i(z-g)<=2R_i(z). Therefore
sum_i R_i(output)<=4Eoff. The actual potential row-log identity and
log(1+R)<=R for R>=0 give

    W(output)<=8V(output)<=8sum_i R_i(output)
                         <=32Eoff<=tau/2.        (3)

The global8V bound was DERIVED for the same K in TraceSmoothBounds and
TraceInverseStorage, rather than supplied to the intended actual top.
All original uniform target scalings cancel in this physical response;
this helper is used in the later original-history client, not as an
independently supplied convergence premise.

The intended named theorem actual_small_force_storage takes ONLY K>0,
diag(K)=1, EntryCriterion and ||actualForce(K,z)||<=detectionD(K), and
returns actualStorage(K)(actualOutput(K,z))<=tau/2. It has no incoming or
outgoing velocity, terminal entry, local stability, work-budget, artificial
posterior or history premise. Existing actual definitions are imported
unchanged. It is one required implication, not a complete convergence
statement by itself.

Actual source/API bodies read before this route: TraceActualEnergy,
TraceProjectiveMap, TraceRowRatios, TraceFlow, TraceSoftmaxTaylor,
TraceParameters and the positive posterior normalization in
PosteriorOverlap. Finite sums and elementary ordered-ring bounds suffice.
Independent full mathematical/source-API gates precede implementation.
