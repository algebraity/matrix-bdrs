# Actual chiral circulant coordinates for the finite PATH-core payment

Agent4, 2026-11-17 UTC. Complete algebra and actual-history binding
BEFORE use. This applies the proved finite core/interface comparison
to the original chiral circulant coordinates. It is not a new global
family theorem, all-start entry argument, or numerical experiment.
All earlier frozen source bytes and README remain unchanged.

## 1. Exact gauge, positivity, rank and the perturbation size

Fix 0<t<=1 and s>0. With P01=P12=P20=1 take the ORIGINAL kernel

    K=I+tP+sP^2=[[1,t,s],[s,1,t],[t,s,1]],
    E=diag(1,t^(-1),t^(-2)), D=E^(-1).

Both original prescribed marginals are C/3 for any common C>0.
Direct multiplication gives

    Khat=D K E=[[1,1,s/t^2],[s*t,1,1],[t^3,s*t,1]].       (1)

Let K0 be the literal unit directed PATH. Set

    delta=max(t^3,s/t^2)>0, B=(Khat-K0)/delta.

Since s*t<=s/t^2 for0<t<=1, every entry satisfies 0<=Bij<=1.
At each of the FOUR zeros of K0 the corresponding B entry is
strictly positive. Thus Khat is exactly K0+delta B, with bmax=1
in the finite positive-kernel transfer, even when B varies with
the original t,s. No fixed relative coefficient pattern is required.

For example an unevaluated tolerance delta0<=1 can be enforced by

    0<t<=min(1,delta0^(1/3)), 0<s<=delta0*t^2.

These are merely parameter coordinates for the finite block theorem;
they are NOT asserted to imply its reference/entry hypotheses.

When 0<s<t<1 this original K is genuinely chiral: its two directed
off-diagonal cycle products are t^3 and s^3. Their ratio is unchanged
by positive row and column gauges and is not one. Its determinant is

    det K=1+t^3+s^3-3ts
         =(1+t+s)*[(1-t)^2+(t-s)^2+(s-1)^2]/2>0.

Thus the application concerns actual positive full-rank3x3 data;
it does not silently replace that data by a rank-two or symmetric
matrix. No determinant value or parameter was numerically evaluated.

## 2. Exact column recurrence, auxiliary and literal matrix outputs

First use normalized equal targets or raw equal ones; their common
scale cancels in the ordinary map. For every positive q,

    S_K(q)=c/[K^T(r/(Kq))].

Positive row gauge D cancels from this formula. Positive column
gauge E gives the exact functional equality

    S_Khat(q)=E^(-1) S_K(Eq),                      (2)

with the SAME numerical target vectors r,c. This identity holds
coordinatewise and does not depend on an asymptotic approximation.

For ANY actual original cumulative pair and history, put
Qhat_n=E^(-1)Q_n. Coordinatewise extrapolation obeys
Qhat_n^2/Qhat_(n-1)=E^(-1)(Q_n^2/Q_(n-1)). Equation(2) therefore
conjugates EVERY subsequent literal update, and

    Rhat_n=Qhat_n/Qhat_(n-1)=Q_n/Q_(n-1)=R_n.       (3)

In particular the raw velocities, their projective kinetic L and
the original common scale are retained. For an ORIGINAL canonical
seed Q0=1/v_initial,Q1=ones, the transformed honest seed is

    Qhat0=E^(-1)/v_initial, Qhat1=E^(-1).

It is generally NOT a ones-current seed for a newly initialized
Khat problem. The finite transfer accepts the actual transformed
pair. It must not be replaced by an unrelated canonical start.

There is also a literal output identity. At original bare z set
p=r/(Kz), qplus=c/(K^T p). At transformed bare zhat=E^(-1)z,
the row and column factors are phat=D^(-1)p and qhatplus=E^(-1)qplus.
Consequently

    diag(phat) Khat diag(qhatplus)
                 =diag(p) K diag(qplus).           (4)

This is the SAME actual normalized matrix, not only its direction
or its grouped margins. With targets C/3, the factors in(4) retain
that original total. No algorithm is changed by these coordinates.

## 3. The exact finite payment obtained, and the missing global step

Use the explicit finite comparison and two-interface proof 337d7e6b
with bmax=1. Given its fixed G<GammaBar, overlap scale qstar and
smaller boundary cutoff epsilon, it derives finite N, Cbias, qtol
and an actual positive perturbation tolerance

    delta0=qtol/[Cbias*(6^N-1)/5]>0.

If necessary replace this by min(delta0,1). Whenever the ORIGINAL
circulant parameters obey delta=max(t^3,s/t^2)<=delta0 AND its
actual transformed entry pair lies in the stated reference tube,
the proved physical Khat recurrence has net wall-functional loss
at least kstar/4 across that finite core and its two interfaces.
Equations(2)--(4) apply that loss to the ORIGINAL actual K history.

For clarity the transformed position coordinates used there are

    Uhat=t*Q1/Q0, Vhat=t*Q2/Q1, qhat=t^2*Q2/Q0.

The interface wall coefficients are these literal weighted physical
edge ratios. They are not the unweighted original Q1/Q0,Q2/Q1.
Velocities in all the endpoint functionals are the unchanged(3).
Thus all input, gauge, seed and storage conventions have explicit
original-coordinate meanings.

The proof does NOT show that every original positive auxiliary
enters that tube, nor pay a full positive cyclic itinerary, its long
flights, different contact types or larger incoming amplitudes.
It supplies no all-start convergence, actual periodic orbit or
failure. The unrestricted positive3x3/3xn/mx3 goal remains open.
No source/query/solver/compiler, symbolic or numerical arithmetic,
trajectory, original-model substitution or frozen edit was used.
