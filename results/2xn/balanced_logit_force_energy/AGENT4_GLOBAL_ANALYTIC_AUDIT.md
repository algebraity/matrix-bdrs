# Agent4 full balanced two-row global convergence audit

**PASS** for all eight sections of `GLOBAL_CONVERGENCE.md` and the complete sharp physical/calculus reductions. The exact source hashes and audit time are recorded in `AGENT4_GLOBAL_SOURCE_CHECK.json`.

I independently derived the critical comparison point. With `R=exp(H)` and `x=1-alpha+alpha R`, the logistic constraint gives `y=R+alpha(R^2-1)/2` and `1+y=(1+R)(1+x)/2`. Thus `k0=A/z`. The displayed identity for `A/(R-z)` is exact with all divisors positive. The factorization `(1-tau)^2(1+tau)>0` gives the needed `log z>2tau^2`; together with `log(R/z)<R/z-1` it yields the strict negative derivative at `G0`.

The ordered-region derivative is strictly increasing, while its signs at `G0` and `H` bracket one root. The exterior signs establish its GLOBAL minimizing property without an assumed boundary minimum. At this smooth minimum I checked the envelope derivative and the positive probability-variance identity. They give `Mprime/2>Gstar>Jprime`. The explicit positive lower bound and `M(H)<=H^2` ensure continuous extension at zero; the mean value theorem then proves the all-displacement inequality. No unattained-infimum or zero-endpoint gap remains.

The physical force envelope and exact current response use the SAME positive finite column measure. Every nonfixed actual pair strictly loses the stated raw-log energy. The fixed compact absorbing square and continuous energy drop force convergence of the entire scalar history, including aperiodic histories. The constant-ratio branch is handled separately.

Finally I checked the actual original cumulative seeds and the scale-invariant matrix formula. The balanced equation gives `pstar=(xstar,1)` with the ORIGINAL total row/column masses, and the limiting entries have both prescribed marginals. All column gauges and arbitrary positive auxiliary starts are retained.

This is a complete **analytic** convergence proof for every positive finite `2-by-n` model with equal target row masses. Column targets, contrast and starts are arbitrary positive. Unequal row targets, unrestricted three-row/three-column convergence, specialized Lean binding and any README update are separate. No experiment, approximate logarithm, root solve, quadrature, solver or compiler was used for this audit.


Provenance-only dependency update: the sharp reduction now has SHA `a2b9a76c4c5d600f695f8ac738173996614fadd835f425ee1385db7213f3145c`. I read its entire diff against the preserved original: only the opening labels the old unequal-row E_G indication non-directed and uncertified and links the completed balanced proof. Its mathematical sections and GLOBAL proof `83a99e25` are unchanged. No certified unequal-row negative result is assumed. The supplemental `AGENT4_GLOBAL_DEPENDENCY_UPDATE.json` retains the initial audit and pins the corrected dependency.


Final exact checker/source gate is also closed: `71aa55c3`, independently replayed by Agent4 at 2026-11-16T20:59:55.233897+00:00–2026-11-16T20:59:56.225610+00:00 with all non-time receipt fields matching. See `AGENT4_CHECKER_SOURCE_AUDIT.md` and `AGENT4_REPLAY_SOURCE_CHECK.json`. The complete analytic theorem remains balanced-row only.
