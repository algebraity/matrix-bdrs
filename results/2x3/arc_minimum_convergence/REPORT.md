# All-start convergence for an unbounded three-class family

Coordinator and Agents2–4, **2026-11-16 UTC**. The complete
[seven-section analytic proof](../../../proofs/2x3/arc_minimum_convergence/PROOF.md)
proves convergence of every positive original start in the balanced
reciprocal **2×3** family

`k=(1/M,1,M), c=(1,eta,1)/(2+eta), r=(1/2,1/2)`,

for **every real M>1 and eta>0**. Positive column gauges and any number
of copies within the three ratio classes are included through the exact
original scalar reduction. The largest cross-ratio is M², so the theorem
has no contrast cap. The limit has positive row and column scaling
factors and BOTH prescribed marginals. General unequal-row2×3 and
unrestricted unequal-row2×n convergence remain open. The later
[balanced all-n analytic theorem](../../2xn/balanced_logit_force_energy/REPORT.md)
covers every positive two-row matrix with equal target row masses.

The proof establishes a larger criterion for positive two-row matrices
with exactly three proportional column classes. With class ratios
l<k_middle<b and normalized class masses A,B,C, put
`s=(k_middle-l)/(b-l)`. If the balanced scalar x_star satisfies

`(1+b*x_star)/(1+l*x_star) = C*(1-s)/(A*s)`,

then every positive original auxiliary start converges. This says the
fixed point is the unique minimum of the column-arc speed. It permits
asymmetric masses and positive row marginals. The reciprocal family
above satisfies the condition exactly at original scalar x_star=1.

The global reflected-input theorem gives the actual arc recurrence
`q_next=D(q+theta*(q-q_previous))`, with `0<theta<=1`. For three classes,
the squared arc speed in endpoint Hilbert coordinates is
`AC+AB P²+BC(1-P)²`, a quadratic with a unique minimum. When that
minimum is the fixed point, the ordinary diagonal moves toward it
without increasing arc speed. An elementary SAME-kernel calculation
bounds the diagonal in the arc by a global kappa<1. Its implicit
potential is therefore strongly convex, and the exact damped-energy
identity proves geometric decay. For the reciprocal family a valid
scalar energy factor is **kappa=1-1/M²**. No vanishing-velocity,
forcing-decay, summability, period bound or generic oscillator-convergence
premise is left unproved.

The final proof SHA256 is
`4545e70c8fc84603e6cc1a442480b81dce0915e581126144a5470e59f5a01775`.
It was written **20:08 UTC** and its normalized-kernel notation was
clarified **20:09:57 UTC**, before specialized implementation. The
[Agent2](AGENT2_ANALYTIC_AUDIT.md),
[Agent3](AGENT3_ANALYTIC_AUDIT.json) and
[Agent4](AGENT4_ANALYTIC_AUDIT.md) full mathematical reviews pass.
The [exact checker](../../../code/2x3/arc_minimum_convergence/check.py)
passed **20:11:42.594765–20:11:43.551230 UTC**; its
[receipt](exact_check.json) records fourteen universal algebraic
identities, 27 exact models including M=2^80 and three asymmetric
aligned models, 189 entire-chart speed/slope controls, 108 literal
positive original updates and 54 actual scalar-prefix comparisons.
[Agent2's independent replay](AGENT2_EXACT_REPLAY.json) passed
**20:13:39.130–20:13:40.114 UTC**. The
[Agent4 checker-source gate](AGENT4_SOURCE_CHECK.json) also passes.
Arithmetic is exact Sympy1.14.0 and unbounded Fractions, with no
quadrature, numerical root, floating arithmetic or solver call. The
universal theorem rests on the full analytic argument, rather than
finite controls.

The [source manifest](SOURCE_MANIFEST.json) freezes this analytic core.
The specialized Lean proof is now **complete**, with44modules and50
frozen files in its [formal manifest](LEAN_SOURCE_MANIFEST.json).
[Agent3's independent empty-project-cache build](AGENT3_REBUILD.json)
passed **21:10:33.669315–21:13:28.016942 UTC**. The independent
[root build](ROOT_REBUILD.json) passed
**21:12:08.763071–21:14:59.484351 UTC**. Both compile the entire
ordered closure. All12 named top theorems use only propext,
Classical.choice and Quot.sound. Full actual-source semantic reviews
by [root](ROOT_LEAN_AUDIT.json), [Agent2](AGENT2_LEAN_AUDIT.md)
and [Agent4](AGENT4_LEAN_AUDIT.md) pass.

The [formal verification explanation](../../../proofs/2x3/arc_minimum_convergence/VERIFICATION.md)
binds the actual finite model, global mean and arc inverses, covariance
reflection, diagonal contraction and damped energy to the SAME original
matrix/start. The original client proves positive limit scaling factors
and both prescribed marginals, with no assumed scalar convergence or
vanishing forcing. Repeated ratios within the three nonempty classes
are included by the general client; the fully discharged reciprocal
leaf uses Fin3, with arbitrary permutations and positive column gauges.
The formal argument only needs0<=theta<=1. Its general factor is
kappa_alt, and the reciprocal factor is1-1/M². This does not assert a
separate matrix-norm geometric rate. Original-column formulas retain
the prescribed, unnormalized c_j.

Full formal verification and independent [literal query binding](ANTI_EIGHT_BINDING_CHECK.json)
now cover the physical anti-period-eight query. Its owning execution
was interrupted with actual tool exit130 after these gates closed;
see the [supersession record](ANTI_EIGHT_SUPERSESSION.md). This is a
whole-family convergence proof, not a solver UNSAT verdict. The broader
balanced all-n theorem has a separate pending Lean implementation.
The README remains unchanged under the user's restriction to an
eventual full unrestricted2×n convergence entry.
