# Weighted seven-by-five shooting: concrete binding route

Agent3, 2026-11-16 UTC. Written before modifying or compiling a new
concrete Lean point. Both separately certified incoming models are
recorded in the [candidate application](../claude_tropical_candidate/PROOF.md).
The coordinator will supply a compact fixed rational representation
and its own certificate. Any identity with an incoming root must follow
from an explicit exact gauge/uniqueness argument, rather than assumption.

The existing positive-state interval checker supports arbitrary positive
probability r,c. It uses eight free current/previous coordinates for
five columns. The general one-step exporter also already supports
weighted c: at phase t its exact center factor is

```
A_tj = (c_j/c_4)*(z_tj/z_t4)/q_(t+1),j * H_t4/H_tj,
H_tj=sum_i r_i*P_tij.
```

There are six phases and 24 multiplicative shooting controls. The
frozen generic posterior calculus, finite Newton theorem and positive
original realization need no changes. The finite scalar/selector
Jacobian retains the full 24-column factor in its entrywise norm bound.

The incoming column masses are not uniform. Store them as exact
positive `columnNum[j]/columnDen`, with a common positive denominator
and an exact integer sum. Bind their positivity and total in Lean.
The concrete normalized output identity is

```
normalize_4(S(z))_j = (c_j/c_4)*D_4(z)/D_j(z).
```

The natural-number center-prefactor identity must therefore be

```
prefNum[t,j]*columnNum[4]*inputNum[t,4]*nextCenterNum[j]
 = prefDen[t,j]*columnNum[j]*inputNum[t,j]*nextCenterDen[j].
```

The common column-mass denominator cancels. Exact denominator positivity
then gives the displayed actual weighted A factor, so a true zero of
the generic shooting model supplies the actual normalized phase
equations of this SAME K,r,c. Using the uniform-c template without
these two ratios would be incorrect.

The coordinator selected nearest posterior rounding at `Lp=2^8192`
for the lower-contrast source. Keep the existing universal round-error
lemmas, which accept any positive Lp and error at most one integer unit.
The old identifiers `p512` and `L512` are merely finite table names;
their values need not be 512-bit in a fresh packet. Every positive-table,
range, H-denominator and center-factor bound must still be checked
exactly on the new packet. Numerical minimum-posterior estimates alone
are not premises of the final theorem. All old 512-bit packets and
auditors remain unchanged.

After exact center/rounding audits, bind the new data with fresh
`CompactSevenFive` names, Rows=Fin7, Cols=Fin5, Times=Fin6,
Controls=Fin24 and anchor4. Compose the already formal Newton root,
the weighted actual phase identities, and the generic current-first
original realization. The intended top constructs one positive actual
M/start at fixed positive probability r and WEIGHTED c, with six distinct
matrix-tail phases, least tail period six and nonconvergence. It does
not assert uniform marginals, rational M/start, stability, openness,
root identity to another certificate, rank or row distinctions unless
those are separately proved.
