# Ideas for two-row convergence with unequal row targets (Claude Code), 2026-11-16

This file records one human prompt and what was done in response. It sits beside the
[research ledger](RESEARCH_LOG.md) and the [two-row route map](../../2xn/global_proof_route_map/REPORT.md),
neither of which was edited. All times are UTC from clock calls.

**Superseded (noted 2026-11-17 01:02 UTC).** While this exploration was running, the four-agent
team closed the question by a different route: the
[chord-energy theorem](../../2xn/global_arc_reflection/CHORD_GLOBAL_REPORT.md) proves
convergence for every positive two-row matrix and all positive equal-total targets (analytic
closure logged 22:39, Lean rebuilds passed 23:03, extension to every matrix of rank at most two
logged 23:43). Its energy is built from chords in the arc coordinate and is not in the
quadratic log-coordinate family studied below, which is consistent with the finding in section
5 that no universal energy exists in that family. This file is kept as a record; nothing in it
is needed for the two-row theorem.

**Status.** Nothing here is a proof or a certified result. Sections 2 and 3 are algebraic
identities checked numerically at 40 digits. Section 4 onward is exploratory numerics (float64
searches with 50-digit re-checks of every reported violation) and proposals. The counts say
where searches found or did not find violations; they exclude nothing.

## 1. Prompt

Seen at **22:12:09**.

> I want you to think of ideas that could prove the unequal row target, since this could be
> enough to move the results significantly again.

## 2. The map in drag form

Notation of the route map: c normalized, P_j(t) = k_j e^t/(1+k_j e^t), p = Σ c_j P_j, q = 1−p,
a(t) = Σ c_j P_j(1−P_j)/(pq) (the route map's α; μ = 1−a), g = logit p, so g′ = a ∈ (0,1].
Here ρ = r₁/r₂, g* = log ρ, and h(t) = g(t) − g* is the force W_G′. With w = t_k − t_{k−1}:

```text
w'  = −h(t) + m(t,w),        t' = t + w',
m(t,w) = w + log[1 − p a (1 − e^{−w})] − log[1 + q a (e^{w} − 1)].            (D)
```

Facts (each checked on 300 random instances at 40 digits, `identity check` in section 8):

1. **The momentum term is a pure drag:** 0 < m/w < 1 for w ≠ 0, with m ≈ (1−a)w for small w.
   Each step is drag (w → m), kick (m → m − h(t)), drift (t → t + w').
2. **Möbius form.** With y = e^{−w}: e^{−m} = [qa + (1−qa)y]/[(1−pa) + pa·y]. This is the
   projective action of the row-stochastic matrix S_t = (1−a)·I + a·𝟙πᵀ, π = (p, q): a lazy
   two-state Markov chain with stationary law (p, q). So e^{−w'} = e^{h(t)}·S_t(e^{−w}).
   For m rows the same computation gives e^{−δ'} = (ρ(α)/r) ∘ T(α) e^{−δ}, where δ is the
   log row-scaling increment and T = D_ρ⁻¹ Π C Πᵀ is the reversible row-to-column-to-row chain
   of the current coupling.
3. **ρ enters in exactly two places:** the zero of h, and p = σ(h + g*) inside m. For fixed
   (a, w), m is increasing in p.

## 3. Two structural lemmas

**Lemma 1 (balanced companion).** For ρ > 1, the function σ(logit p(t) − log ρ) is again a
logistic mixture with n components and positive weights summing to one. (In x = e^t,
S₀ = 1−p is a Stieltjes function and ρS₀/(1+(ρ−1)S₀) = ρ/(1/S₀ + ρ − 1) is the reciprocal of a
complete Bernstein function.) For ρ < 1 swap the rows. Checked numerically on 2000 random
instances by partial fractions: real negative poles and positive residues every time.

Consequence: **every unequal instance has the same force h and stiffness a as a balanced
instance** (its companion). The unequal map is the companion's map plus a one-signed shift:
w' = w'_bal + δ(t,w), δ = m(σ(h+g*), a, w) − m(σ(h), a, w) ≥ 0 for ρ > 1, with δ = O(w²).
This is the precise sense in which only steps in the direction of sign(log ρ) can hurt, as the
route map already records for E_G.

**Lemma 2 (one-step energy identity).** For θ ∈ ℝ put
E_θ(t,w) = W_G(t) + w·m/2 + θ·w(w−m)/2. Then E₁ is the team's E_G, and with m′ = m(t′,w′),

```text
ΔE_θ = − h(t)²/2 − m(w−m)/2 − θ·w(w−m)/2 − (1−θ)·w'(w'−m')/2 + D_W(t',t),          (E)
D_W(t',t) = W_G(t') − W_G(t) − h(t)(t'−t) = ∫_t^{t'} (t'−s) a(s) ds ∈ [0, w'²/2].
```

Every term except the last is a loss. **The whole problem is to pay for the single Bregman
term D_W(t_{k+1}, t_k) of the potential.** θ decides whether the drag loss is booked at the
departure point with the old velocity (θ = 1, E_G) or at the arrival point with the new
velocity (θ = 0).

## 4. Idea 1: book the drag at the arrival point (E₀ = W_G + w·m/2)

D_W(t′,t) is a property of the step t → t′, and the drag w′(w′−m′) is evaluated on the same
step, at its far end with its own velocity. In the one-column case they are equal:
D_W = w′²/2 = w′(w′−m′)/2. The kinetic term w·m/2 ≈ (1−a)w²/2 is also the classical heavy-ball
choice (β/2)·w².

Adversarial test on reachable states (after one literal update), unequal targets, 2 to 6
columns, log-contrast up to about 100, |log ρ| up to 40; Nelder–Mead from the best of 40–60
random starts per instance; every reported increase re-checked at 50 digits:

| Energy | Instances | Instances with a confirmed increase |
| :-- | --: | --: |
| E_G = W_G + w²/2 | 1680 | 144 |
| E₀ = W_G + w·m/2 | 1680 | 5 |
| E₀, balanced instances | 540 | 0 |
| E_G, balanced instances | 540 | 0 |

(Two earlier batches agree: 101 against 5 of 1200, and 149 against 10 of 2000.)

The dependence on θ is monotone. On 2400 further unequal instances, the number with a
confirmed increase was 202 (θ = 1), 87 (θ = 0.75), 40 (θ = 0.5), 9 (θ = 0.25), 7 (θ = 0.1) and
8 (θ = 0); on 300 balanced instances it was 0 for every θ in [0, 1].

So E₀ is not a one-step Lyapunov function either, but it fails about twenty to thirty times
less often than E_G on unequal targets and never failed on balanced ones. In the four
violations inspected, the step is an accelerating inward step across a threshold onto a
plateau (the kick uses h at the start of a step along which the force weakens), and E₀ falls
below its earlier value within one to five further steps.

Variants that are **worse** (all with confirmed increases in most instances): θ < 0; potential
averaged or taken at the midpoint of the two states with any of w²/2, w·m/2, ∫m, m²/2;
W_G(t) + w·w′/2; subtracting D_W(t,u) or half of it; the KL potential V₀ with any of these
kinetic terms. W_G + ∫₀ʷ m ds behaves like E₀ (10 of 2000 against 10).

## 5. Idea 2: counterexample-guided synthesis of the correction

Because (E) reduces everything to one inequality, the missing correction can be searched for
mechanically. `cegis.py` fits

```text
E(u,t) = W_G(t) + Σ λ_i f_i,   f ∈ { w²/2, w·m/2, m²/2, w·h(t), m·h(t), h(t)²/2,
                                      W_G(t)−W_G(u), w·h(u), h(u)²/2, h(u)h(t), m·h(u) }
```

by a linear program (all sampled transitions non-increasing, maximal average dissipation),
attacks the result on fresh instances, adds the violating transitions, and repeats.

What happened (section 8 has the final counts):

* **Short runs (14 rounds, weak attack: 60 instances per round).** The linear program stayed
  feasible and three of four runs reported no violation in their last rounds. Under the
  heavier attack those energies had confirmed increases in 16 to 37 of 1680 instances, more
  than E₀. The apparent convergence was an artefact of the attack strength.
* **Long runs (30 rounds, 120 instances per round, about 39,000 transitions each, eight
  seeds).** In six of eight runs the linear program became infeasible, with margins of 0.7%
  to 3.5%. **This was an artefact and is retracted.** A re-run that kept the instance data
  (`farkas.py`, 23:15–23:22) showed that the twelve transitions carrying each infeasibility
  included several that start essentially at the fixed point (all entries below 1e-28) and one
  instance with a column weight that had underflowed to zero. Each row is normalised by its
  own size, so float64 noise in those rows has arbitrary sign, and that noise, not the map,
  made the program infeasible. The loop also admitted adversarial rows on float64 evidence
  alone.
* The two long runs that stayed feasible ended at energies with confirmed increases in 2 and
  4 of 1600 unequal instances (E₀: 7, E_G: 133 on the same instances). Their coefficients are
  close to E₀ plus small cross terms; they are slightly better than E₀ and still fail.
* **Corrected loop** (`farkas2.py`, from 23:23): transitions with absolute size below 1e-4 or
  a vanishing column weight are excluded, every adversarial transition is confirmed at 50
  digits before it is added, and the fit minimises the worst normalised increase. Its outcome
  is recorded in section 8.

**Result of the corrected loop (23:23–23:35, twelve seeds, up to 40 rounds).** Six runs ended
infeasible, five were still feasible after 40 rounds, one was unfinished. For each infeasible
run the twelve carrying transitions (all of absolute size at least 0.7, each from its own
instance with 2 to 6 columns and log ρ between −19 and 38) were recomputed at 40 and at 70
digits, and the obstruction was verified **without any bound on the coefficients**: there are
positive weights y_i with

```text
Σ_i y_i · Δf(transition i)/s_i = 0   in all eleven features (residual below 1e-72),
Σ_i y_i · ΔW_G(transition i)/s_i > 0  (6.4e-5, 7.3e-5, 1.0e-4, 6.5e-5, 2.3e-5, 9.6e-6),
```

where s_i is the size of transition i. Hence for every choice of λ at least one of the twelve
reachable transitions has ΔE > 0. The 40- and 70-digit values agree to eight figures. This is
multi-precision, not interval, arithmetic, and has not been reviewed.

**What this does and does not exclude.** It excludes a one-step energy
W_G(t) + (quadratic form in w, m, h(t), h(u)) + λ(W_G(t) − W_G(u)) with **the same constants
for every instance**; that family contains E_G, E₀, E_θ and every averaged-potential variant.
It does not exclude coefficients that depend on the instance (on ρ, or on a(t), p(t)), other
kinetic terms, or energies that are monotone only over several steps. The twelve transitions
come from twelve different matrices, so by themselves they say nothing about a single fixed
matrix; a single-instance version of the loop is recorded in section 8.

**Single matrices behave differently (23:40–23:58, `farkas3.py`).** The same corrected loop
was run on one fixed matrix at a time, for eight of the instances on which E₀ has its largest
confirmed increases (3 to 6 columns, log ρ from −24 to 17). In the seven runs that finished
all 40 rounds the program stayed feasible with a strictly negative margin (worst normalised
change between −0.013 and −3.3 over about 46,000 transitions each), and the attack step found
confirmed violations only in the first round of two runs (5 and 4) and none in the remaining
39 rounds, that is none in about 4,700 further attacks per matrix. The eighth run was at round
27 when the batch was collected, with no violation after round 9.

So, numerically, **each hard matrix admits its own one-step energy in the 11-term family,
while no choice of constants serves all matrices.** A per-matrix energy of this kind, if
verified over the whole reachable set, proves convergence for that matrix: every sampled
transition loses a fixed fraction of its size. The fitted coefficients are not unique (several
sit at the bound 50) and no pattern has been extracted from them yet.

**Coefficients affine in log ρ are not enough (23:58–00:12, `farkas15.py`).** Adding the four
features g*·w, g*·m, g*·h(t), g*·h(u) (fifteen in all) and repeating the corrected loop on
twelve seeds: four runs ended infeasible, seven were still feasible after 40 rounds, one was
unfinished. For the four infeasible runs the sixteen carrying transitions were recomputed at
60 digits and the obstruction verified without coefficient bounds (all weights positive,
weighted potential change 1.1e-3, 3.7e-5, 1.1e-4 and 5.8e-6). In the runs that stayed
feasible the four new coefficients came out as (x, −x, −x, x) with small x, so the fit makes
almost no use of them.

**Reading.** Three statements, all numerical and unreviewed:

1. No one-step energy W_G(t) + (quadratic form in w, m, h(t), h(u)) + λ(W_G(t) − W_G(u)) with
   universal constants exists, nor one whose constants are affine in log ρ (multi-precision
   certificates of twelve and sixteen reachable transitions).
2. Every hard matrix tried has its own energy in the 11-term family that thousands of attacks
   did not break.
3. Among universal candidates, E₀ = W_G + w·m/2 is the best found.

So the obstruction to a universal one-step energy is how the constants must vary with the
matrix. Whether they vary with ρ alone, in a non-affine way, or also with the column data is
not known. Two concrete next experiments: fit per-matrix energies on a family that varies only
ρ at fixed columns and read off the dependence; and replace the constant coefficients by
functions of the state through 2p(t) − 1 = tanh((h(t)+g*)/2), the coefficient of the
one-signed quadratic drift of section 2.

## 6. Idea 3: use the companion, not a new energy

Lemma 1 says the unequal problem is the balanced problem for the same (h, a) with the drag
evaluated at p = σ(h+g*) instead of σ(h). Two ways to use it:

1. **One theorem with a parameter.** The balanced proof establishes (E) ≤ 0 for θ = 1 when
   p = σ(h). Its ingredients that never use p = σ(h) transfer verbatim; the ones that do are
   the exact list of places where g* must be carried. Since m is monotone in p and the
   admissible g* form an interval containing 0, the target becomes monotonicity or convexity of
   the left side of (E) in g*, at θ = 0 rather than θ = 1.
2. **Comparison along excursions.** On steps against sign(log ρ) the unequal step is shorter
   than the companion's and E_G falls by at least the companion's amount. Only same-sign runs
   need new work, and on those the shift δ is at most
   m(1, a, w) − m(σ(h), a, w), a quantity that does not involve ρ.

## 7. Other directions considered

* **Monotone enclosure (m–M theorem for maps increasing in the current state and decreasing in
  the lag).** The map has exactly these signs (f_t ≥ 0 ≥ f_u ≥ −1; 60,000 finite-difference
  checks). On 600 random instances the enclosure collapses to the fixed point in 404; it never
  failed below log-contrast 3.34 (cross-ratio 28), which matches the team's existing 676/25
  class, and fails above that even for balanced instances. It is a sufficient criterion of the
  strength already known, not a route to the full theorem.
* **Staggered (leapfrog) energies.** Motivated by the fact that on a plateau the kick–drift
  scheme conserves W_G(t) + w·w′/2 exactly. They fail badly once drag is present (section 4).
* **Prime-end and Brouwer arguments for planar maps.** The references directory already scopes
  Ortega–Ruiz-Herrera and Ortega–Yu; nothing to add beyond the note that area contraction and
  a spiral sink rule out invariant curves but not, by themselves, saddle cycles.
* **Absolute-stability multipliers (Lur'e form).** In (D) the system is an integrator with two
  slope-restricted nonlinearities, h with slope in (0,1] and m with slope in (0,1). PROCESS.md
  lists this literature for Agent 4, and no file in `proofs`, `results` or `references`
  mentions Lur'e, Popov, Zames–Falb or integral quadratic constraints. A generic multiplier
  cannot succeed, because the class without the coupling a = h′ contains cycling examples; a
  multiplier that encodes "momentum coefficient = 1 − stiffness at the same point" might.

## 8. Numerical record

Scratch directory: `.work/claude-2xn-ideas-20261116/` (git-ignored).

| UTC | Script | What |
| --- | --- | --- |
| 22:17 | `mM.py`, `mono.py` | m–M enclosure on 600 instances; monotonicity signs |
| 22:19 | `lyap.py` | first screen of twelve energies, 300 balanced and 300 unequal instances, random states only |
| 22:21–22:28 | `adv.py`, `recheck.py`, `adv2.py` | adversarial search with 60-digit and 50-digit re-checks; two apparent violations of E₀ were float artefacts, later ones were real |
| 22:29–22:42 | `adv3.py` | staggered energies, 1200 unequal and 240 balanced instances |
| 22:53–23:00 | `fam.py` | the family E_θ and four variants |
| 22:55–22:58 | `cegis.py` | synthesis loop, four unequal seeds and one balanced, 14 rounds |
| 22:56 | inline | Lemma 1 on 2000 instances |
| 22:58–23:00 | `val.py` | heavy validation of the four synthesized energies against E_G and E₀ |
| 23:00 | inline | identity (E), drag bounds and the literal recurrence at 40 digits, 300 instances |
| 23:00–23:10 | `cegisL.py` | longer synthesis loop, eight seeds; its infeasibility verdicts were noise and are retracted (section 5) |
| 23:15–23:22 | `farkas.py` | same loop keeping instance data; exposed the degenerate rows |
| 23:23–23:35 | `farkas2.py` | corrected loop (non-degenerate rows, 50-digit confirmation of every added violation, min–max fit), twelve seeds: 6 infeasible, 5 feasible after 40 rounds, 1 unfinished |
| 23:36 | inline | bound-free verification of the six obstructions at 40 and 70 digits |
| 23:40–23:58 | `farkas3.py` | corrected loop on eight single hard matrices (`hard_instances.json`): 7 feasible after 40 rounds with no late violations, 1 unfinished |
| 23:58–00:12 | `farkas15.py`, `val15.py` | fifteen-feature family (affine in log ρ), twelve seeds: 4 infeasible (verified at 60 digits), 7 feasible after 40 rounds, 1 unfinished |

The supports of the verified obstructions (instances and start pairs) are stored in the last
JSON line of `farkas2_{11,17,32,33,35,36}.txt` and `farkas15_{11,17,32,36}.txt`.
