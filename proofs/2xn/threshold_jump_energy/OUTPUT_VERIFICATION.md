# Exact actual two-row output-error bound

The new two-module output component binds the signed defect of the
same literal physical scalar map and its own diagonal:

```
|log F(x,y)-2 log F(x,x)+log F(y,y)|
 <=2 log cosh((log x-log y)/2) <=(log x-log y)^2/4.
```

It assumes finite positive ratios, masses, row ratio and states.
Mass normalization, equal marginal totals, distinct ratios and
nonzero velocity are unnecessary. The equal-state and constant-ratio
cases are included.

The current-weighted reciprocal products are exact: for `a=c` and
`a=c*k`, their ratio is `F(x,y)F(y,y)/F(x,x)^2`. Each product lies
between one and the same cap `(x+y)^2/(4xy)`. Their log difference
therefore pays one cap, followed by the existing exact log-cosh and
quadratic bounds. The scaled column ratios used in the moment theorem
lie between `x,y`; no independent reference direction is introduced.

`originalDefect K r c v` evaluates this signed output defect along the
deterministic actual `originalScalar` history from the frozen Lemma A
closure. Its next value is identified by that same scalar recurrence.
The original wrapper proves both bounds and the conditional statement
that vanishing actual scalar log velocities imply vanishing actual
output defects. It does not assert either decay unconditionally or
yet conclude convergence.

The final original wrapper is
[OriginalOutputGap.lean](../../../lean/2xn/threshold_jump_energy/OriginalOutputGap.lean).
The before-use arithmetic route is
[FORMAL_OUTPUT_ROUTE.md](FORMAL_OUTPUT_ROUTE.md), deriving the accepted
analytic proof's output comparison rather than substituting its input
comparison.

The [output manifest](../../../results/2xn/threshold_jump_energy/LEAN_OUTPUT_SOURCE_MANIFEST.json)
has SHA256
`4b2b0ce633104963628640374ada82c715d1444e4594a0104bd7b540a741d50c`:
23 Lean modules, 29 files, two fresh sources with 240 lines and eight
named tops. All 21 inherited source hashes match the pinned InputGap15
and LemmaA14 manifests. The canonical complete driver is
[check_output_lean.sh](../../../code/2xn/threshold_jump_energy/check_output_lean.sh).

Agent3's complete canonical empty-cache replay passed at
**2026-11-16 18:17:45.067073–18:20:05.313723 UTC**. All 29 main/copied
hashes, 23 ordered zero compiler exits and nonempty objects, 53
standard-three-only axiom reports and eight named tops were checked.
See [AGENT3_OUTPUT_REBUILD.json](../../../results/2xn/threshold_jump_energy/AGENT3_OUTPUT_REBUILD.json).

The coordinator independently compiled exactly the two new leaves at
**18:21:09.995006–18:21:23.137272 UTC**, using 21 byte-verified
dependency objects from its previous complete empty-cache InputGap15
and LemmaA14 rebuilds. All shared object hashes and all 29 frozen
source/copied hashes were checked. This was an added-module union
check; the canonical whole driver was not rerun by the coordinator.
See [ROOT_OUTPUT_REBUILD.json](../../../results/2xn/threshold_jump_energy/ROOT_OUTPUT_REBUILD.json).
Both complete source/route/hash peer gates are closed: Agent4 at
18:19:47 UTC and Agent2 at 18:23:05 UTC.

The inverse-free forced-energy client is a separate development.
This output component contains no energy inequality, summability,
unconditional velocity decay, global two-row convergence, topology
or solver result. All its 29 frozen files remain unchanged.
