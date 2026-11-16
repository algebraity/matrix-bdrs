# Exact actual two-row output-error bound

Coordinator and Agent3, 2026-11-16 UTC. This component now has a
complete formal proof for the SAME positive finite two-row scalar
map F and its own diagonal `T(x)=F(x,x)`:

`|log F(x,y)-2log T(x)+log T(y)|`
`<=2log cosh((log x-log y)/2)<= (log x-log y)^2/4`.

The bound includes `x=y` and constant column ratios. A deterministic
original-history wrapper proves this exact bound along the SAME
original input and positive auxiliary start. It also proves that
vanishing actual scalar log velocities imply vanishing actual
output defects. It does not assert that either sequence vanishes
or prove convergence.

The [formal semantic verification](../../../proofs/2xn/threshold_jump_energy/OUTPUT_VERIFICATION.md)
and [Lean audit](LEAN_OUTPUT_AUDIT.md) explain the exact reciprocal
moment products and original time indices. The
[frozen output manifest](LEAN_OUTPUT_SOURCE_MANIFEST.json), SHA256
`4b2b0ce633104963628640374ada82c715d1444e4594a0104bd7b540a741d50c`,
binds 23 Lean modules and 29 files, including two new source bodies.
The [canonical driver](../../../code/2xn/threshold_jump_energy/check_output_lean.sh)
was rebuilt from an empty cache by Agent3 from
**18:17:45.067073 to 18:20:05.313723 UTC**, with all 23 ordered
compiler exits and objects, all hashes and eight designated
standard three-axiom theorem reports passing; see
[its receipt](AGENT3_OUTPUT_REBUILD.json).

Root's [independent dependency-and-leaf check](ROOT_OUTPUT_REBUILD.json)
ran **18:21:09.995006–18:21:23.137272 UTC**. It reused 21
byte-verified objects from two earlier independent complete cold
rebuilds and compiled the two new modules. All seven shared cached
objects matched byte-for-byte, all 29 original/copied hashes and
all 23 objects passed, and all eight new theorem axiom lists were
exactly the standard three. This was an explicit dependency reuse
check, not another complete cold run of the 23-module driver.
Agent2 and Agent4 read every new source body and checked all frozen
hashes independently.

The [inverse-free output energy route](../../../proofs/2xn/threshold_jump_energy/FORMAL_OUTPUT_ENERGY_ROUTE.md)
proves analytically that vanishing actual output forcing would imply
convergence of the same original matrix, and gives an explicit local
energy basin. Its full new Lean binding remains separate. Controlling
the forcing along every recurrent crossing orbit remains open.
