# Independent Agent 4 audit of stable-graph reachability

Audit began 2026-11-16 01:21–01:22 UTC. Full source/analytic audit
checkpoint 01:23:19 UTC. Independent replay reconstructed the exact
monodromy at 01:23:38.719330 UTC and returned PASS at
01:23:38.839609 UTC.

## Scope and metadata

* Shape/period: the exact 24×6 witness, period six, ten-dimensional
  projective two-state recurrence.
* Parameters: fixed positive row/column marginals and exact matrix data in
  [the pinned witness](../rotating_six_cycle/witness.json).
* Linear graph unknowns: 25 real entries of \(H\in\mathbb R^{5\times5}\).
  This audit runs no SMT query; assertions are exact source binding,
  Riccati contraction/self-map and strict stable/unstable norm bounds.
* Precision/implementation: Python 3.14.8, exact rational reconstruction;
  mpmath.iv 1.4.1, 120 decimal digits with outward-directed endpoints.
* Verification: source semantics audited; standalone frozen checker replay
  passes. Analytic nonlinear persistence/transversality proof independently
  audited. Full matching Lean proof remains pending.

## Exact semantic checks

The phase Jacobian code starts with previous direction \(R^{-2}q\)
and current direction \(R^{-1}q\). This is the periodic direction
state corresponding to the original actual input
\(M_0=K\operatorname{diag}(R^{-1}q)\), after a log-coordinate
translation. The translation does not alter the derivative.

The log-Sinkhorn Jacobian and gauge subtraction
\(J_{jh}=T_{jh}-T_{5h}\) are correct. The code orders state as
**current, previous**, giving phase derivative
\(\left(\begin{smallmatrix}2J&-J\\I&0\end{smallmatrix}\right)\).
Multiplying phase matrices in the implemented order gives the
derivative of the six-step return at that actual-input phase.

For monodromy blocks \(A_{11},A_{12},A_{21},A_{22}\), the Riccati
residual and derivative are exactly

\[
F(H)=A_{21}+A_{22}H-H(A_{11}+A_{12}H),\qquad
DF(H)[E]=U(H)E-EG(H),
\]

where \(G=A_{11}+A_{12}H\), \(U=A_{22}-HA_{12}\).
The 25×25 derivative's index ordering matches row-major vectorization.
The interval self-map and derivative norm conditions validate a unique
fixed point of \(H\mapsto H-CF(H)\) in the stored rational box.
The preconditioner is invertible: \(\|I-CDF\|<1\) makes the
square product \(CDF\) invertible, hence both square factors are
invertible. Thus a fixed point is a true Riccati root.

The right inverse residual \(I-U C_u\) and error bound
\(\|C_u\|\eta/(1-\eta)\) correctly enclose \(U^{-1}\) by a
Neumann-series estimate. Repeated interval matrix multiplication
encloses \(U^{-12}\), even though it loses dependency information.
The replay verifies

\[
\|G\|_\infty<1/20,\qquad \|U^{-12}\|_\infty<1/2.
\]

Consequently five modes contract and the five quotient modes are
strictly unstable. The invariant stable graph is
\(E^s=\{(x,Hx):x\in\mathbb R^5\}\), so its projection onto
the current coordinate is the identity. In the analytic proof's
**previous, current** order, it is \(\{(Hx,x)\}\), with the
same projection property. No attracting-cycle or open-bad-start
conclusion follows from these bounds.

The triangular-basis-to-invariant-complement construction was requested
explicitly in the analytic application: in coordinates
\((\text{current},\text{previous}-H\,\text{current})\), the matrix
is \(\left(\begin{smallmatrix}G&A_{12}\\0&U\end{smallmatrix}\right)\).
An adapted norm makes \(U^{-1}\) contract; the convergent series
\(L=\sum_{k\ge0}G^kA_{12}U^{-(k+1)}\) defines an invariant unstable
complement. This supplies the stable/unstable splitting used by the
nonlinear theorem.

## Nonlinear implication audited

Read the complete
[conditional analytic proof](../../../proofs/general/cycle_persistence_transversality/PROOF.md).
The weighted forward-sequence contraction, stable and unstable
convolution estimates, uniform differentiability with respect to matrix
parameters, and implicit-function intersection with the original slice
all check. The matrix output formula is continuous and distinct cycle
directions force different matrix phase limits.

The distinction between recurrence cycles and valid original starts is
essential. Periodic-orbit persistence alone does not give an open set
of bad original matrices, because column covariance changes the
current starting direction. The certified stable projection remedies
that gap: the nearby stable chart intersects the current-direction-zero
initial slice, allowing an adjusted positive auxiliary initialization on
each nearby **same actual matrix**.

Together with the explicit linear splitting construction, the audited
analytic theorem therefore implies an open neighborhood of actual
24×6 inputs, with the same fixed marginals, each admitting some
nonconvergent positive auxiliary initialization. It does not imply a
positive-measure set of bad auxiliary starts, an attracting cycle, or
failure from a randomly perturbed start. This analytic implication is
not yet a full Lean-certified theorem.

## Frozen evidence hashes at 2026-11-16 01:23:19 UTC

* `code/24x6/nondegenerate_cycle/check.py`:
  `ee5bbc3016fba6ef19022dde7872d568347acf9fa5d461a1a5274e3077f80ce3`
* `code/24x6/nondegenerate_cycle/check_stable_graph.py`:
  `feb793a3eae93615df579fd29e115c1a646a61f44e131611905a93965f4c5ff8`
* `results/24x6/nondegenerate_cycle/certificate.json`:
  `f8b0a175e7d2ec62ffef4d9fd2468e0848cddd4617b1f8d0eb82b00043c8fb68`
* `results/24x6/nondegenerate_cycle/stable_graph_certificate.json`:
  `6ff84084c4e784d0c2551e1a67b65aa9b5977150404add032a86addae669ca0f`
* Initial analytic proof version read before the explicit splitting
  supplement:
  `98465724f20496c0a1aa3eed651a80bc44762724ddd062f37df7d58b01015cac`

Later analytic supplements must be audited as such; these hashes
identify the exact computational evidence replayed here.
