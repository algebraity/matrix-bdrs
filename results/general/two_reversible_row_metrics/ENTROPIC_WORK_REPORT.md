# The general three-column global-work target

**The global work inequality is still unproved.** The new packet
gives an exact SAME-physical-kernel formulation of the remaining
problem for arbitrary positive full-column-rank `m-by-3` data,
including the general rank-three `3-by-3` case. It is not another
restricted convergence family or a period-by-period result.

The [full dual work derivation](../../../proofs/general/two_reversible_row_metrics/ENTROPIC_COLUMN_WORK.md)
uses the fixed mean-zero log-column plane. The function
`F(x)=sum r_i log(K exp(x))_i` has the actual intermediate column
marginal as its probability gradient. Finite coercivity gives
the global inverse on the positive simplex. The SAME physical
covariance gap makes `Psi=Fstar-KL(·||c)` strictly convex. The
actual cumulative-column recurrence is implicit mirror inertia
in those probabilities, with exact energy drift

```
E_next-E_old = C_Psi-KL(p_current||p_next),
E = KL(p_current||c)+D_Psi(p_previous,p_current).
```

The [conditional-information companion](../../../proofs/general/two_reversible_row_metrics/ENTROPIC_CONDITIONAL_INFORMATION.md)
identifies `D_Psi` with the column-weighted conditional KL of
actual row-projection couplings. It gives the literal old-auxiliary
row intermediate and original time indices. Consequently `C_Psi`
is four specified conditional-KL terms from the same kernel and
history. Data processing makes each term nonnegative; it does
not order their difference, whose column weights vary.

The precise sufficient target is a finite endpoint allowance
and a strict fractional payment of cumulative `C_Psi` by the
consecutive KL losses. The derivation proves that such an actual
history budget would yield SAME-original convergence, including
aperiodic histories. **No such budget or energy descent is
established in this packet.** Ordinary convexity pays the work
when the mirror curvature is constant; it does not justify
dropping the variable curvature term.

The [integrability guard](../../../proofs/general/two_reversible_row_metrics/ENTROPIC_CURL_GUARD.md)
gives an exact positive rational `3-by-3` input at whose actual
first output the inverse-map force has nonsymmetric Euclidean
derivative. This blocks an automatic scalar-potential extension
from one dimension. It rejects neither convergence nor an
adapted or varying-metric energy. Its explicit arithmetic is
analytic, not a numerical experiment.

The [earlier projective row work law](../../../proofs/general/two_reversible_row_metrics/PROJECTIVE_BREGMAN_WORK.md)
remains the parallel general three-row route. Direct transposition
does not identify that algorithm with the three-column dynamics.
All rank-deficient inverse issues and arbitrary row-target issues
remain separate; no unrestricted two-row, three-row or three-column
theorem is claimed here.

Full independent analytic reviews are recorded beside this report.
The [source manifest](ENTROPIC_WORK_SOURCE_MANIFEST.json) pins the
written derivations and dependencies. There is no implementation
calibration, solver condition, numerical energy test, new formal
client, production-source change or README edit in this packet.
