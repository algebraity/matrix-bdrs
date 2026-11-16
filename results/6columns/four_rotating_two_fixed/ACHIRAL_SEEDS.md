# Necessary seed asymmetry for the embedded rotating four-cycle search

Recorded **2026-11-16 04:52 UTC**. A positive four-entry seed has a
reflection-even orbit product if and only if one of these holds:

- a0=a2;
- a1=a3;
- a0=a1 and a2=a3;
- a0=a3 and a1=a2.

Equivalently, its reversed seed is a cyclic rotation. The
[full proof](../../../proofs/6columns/four_rotating_two_fixed/ACHIRAL_SEEDS.md)
includes the exact covariance row involution. Every seed using at most
two distinct moving values satisfies this condition. For exactly three
values, an opposite repeated pair is reflection-even; an adjacent
repeated pair is asymmetric. Four distinct values are asymmetric.

If all full four-row blocks are reflection-even, proper one/two-row
blocks cannot break reflection covariance. The existing D4 exclusion
therefore rules out a rotating four-cycle with the two fixed direction
coordinates equal to one. Any successful kernel must contain at least
one asymmetric full block. This is a necessary pool condition; it does
not justify dropping every symmetric block from mixed pools, nor does
it prove all asymmetric pools feasible or infeasible.

The exact symbolic checker passed
**2026-11-16 04:50:56.778678–04:50:56.823010 UTC**, checking16 binary
patterns and12 three-valued patterns. Four opposite repetitions are
reflection-even and eight adjacent repetitions are not. Matrix columns6,
moving columns4, target period4; formal seed/input parameters, solver
none, variables/assertions0/0, exact integer coefficients, interval
precision not used. Full general classification and its conditional
D4 exclusion are analytic; full new Lean binding is pending.

Reproduce with

```sh
python code/6columns/four_rotating_two_fixed/check_achiral_seeds.py
```
