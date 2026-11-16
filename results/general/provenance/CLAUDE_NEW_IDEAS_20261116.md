# New-ideas session (Claude Code), 2026-11-16

This file records one human prompt and what was done in response. It sits beside the
[main research ledger](RESEARCH_LOG.md) and the [prompt archive](USER_PROMPTS.md); neither of
those files was edited, because the four-agent team was writing to them during this session.
All times are UTC. Times marked "exact" come from a clock call or a file timestamp; times
marked "approx." were not recorded at the moment and are bracketed by the nearest exact ones.

**Status of everything below.** Nothing in this file is a certified result. The lemmas in
section 3 are paper arguments written in one sitting and not yet reviewed by Agents 2–4 or
formalized. Every computation is exploratory (floating point or uncertified mpmath). The 7×5
item in section 5 is a numerical candidate only.

## 1. Prompts

Received at session start; first clock reading **16:25:14** (exact, `date` call at 11:25:14−05:00).

> I need you to take a look at what has been done so far in this repository and what is being
> done and come up with some new ideas for (1) proving convergence for 2xn like we did for mx2
> or finding a counterexample, (2) inching the lower end (what we know converges) up, e.g. by
> proving 3x3 converge or mx3 etc., and (3) finding more counterexamples to bring the upper end
> down. Make a record of this prompt and what you do in response to it, including timestamps,
> in a file next to the existing timing/provenance record.

Follow-up, seen with the tool result that completed at **17:07:06** (exact for the tool result;
the message's own send time is not available):

> Did you get 2xn?

Answer given: no. Universal 2×n convergence is neither proved nor refuted by this session.

## 2. Timeline

| UTC | Action |
| --- | --- |
| 16:25:14 exact | Session start. Read README, PROBLEM.md, PROCESS.md, the research-status report, the tail of RESEARCH_LOG.md, USER_PROMPTS.md. |
| 16:25–16:35 approx. | Read the two-row request report, the 3×3 SMT campaign report, and the proofs for the row-ratio reduction, Bernoulli momentum form and variational reduction. Checked host load (about 39 of 80 cores busy with the team's searches). |
| 16:35–16:40 approx. | Keyword scan of `proofs`, `results`, `references` to see which techniques are absent. No mention found of: tropical / max-plus limits, fixed-point index or Lefschetz counting, area-contraction (Bendixson-type) arguments, cell-mapping or Conley–Morse computation. Twist-map and cyclic-feedback sources had abstract-level scope checks only. |
| 16:40–16:48 approx. | Experiment A (tropical replay of the certified 7×6 cycle) and experiment B (random forward tropical simulation). Scripts were in a session scratch directory that was later removed; they are not preserved. |
| 16:48 approx. | Experiment C (floating-point probe of the planar two-row map). |
| 16:49 approx. | Experiment D (abstract Jacobian products, flip-saddle check). |
| 16:50:10 exact | Experiment E: dominance patterns of four certified cycles, LP for a strict tropical cycle with the same pattern, Newton lift (`tropical_lift.py`). |
| 16:51:14–16:56:15 exact | Experiment F: six from-scratch MILP searches for tropical cycles, 300 s each. All timed out. |
| 16:56:33 exact | Lifts of the 9×5 and 8×6 tropical cycles finished. |
| 16:58:21–17:02 exact | Experiment G: row-merge LP search on the 8×5 pattern. One feasible merge gives a tropical 7×5 six-cycle. |
| 17:02:32 exact | First lift attempt of the 7×5 tropical cycle from the LP centre converged to the fixed point (failure). |
| 17:03–17:07:06 exact end | Experiment H: damped multi-start Newton from random points of the LP cell. Real 7×5 six-cycle candidates found. |
| 17:07:23 exact | Independent 60-digit replay of two 7×5 candidates. |
| after 17:07 | This file written. |

Preserved scripts and outputs: `.work/claude-ideas-20261116/` (git-ignored, per PROCESS.md).
Only seven short-lived single-thread processes were run at once at most.

## 3. Two rows (question 1)

Notation as in the [row-ratio reduction](../../../proofs/2xn/row_ratio_reduction/PROOF.md) and
[Bernoulli form](../../../proofs/2xn/bernoulli_momentum/PROOF.md): t = log x, the planar map
G(t,u) = (f(t,u), t), fixed point z\* = (t\*,t\*), p(t) = Σ c_j L(t+log k_j), a = ρ/(1+ρ),
w_k = t_k − t_{k−1}. Assume at least two distinct k_j.

### 3.1 Three structural lemmas (paper arguments, need audit)

**Lemma A (one-sided orbits converge).** Put m_k = L(logit a − w_k). The Bernoulli identity
gives m_{k+1} = (1−μ_k) p_k + μ_k L(logit p_k − w_k). If t_k > t\* then p_k > a, hence
m_{k+1} − a > μ_k (m_k − a). So once the orbit moves down while above t\*, it keeps moving
down while it stays above t\*; a monotone bounded orbit converges to a fixed point, which is t\*.
If it never moves down it is increasing and bounded, so it converges to t\* from above while
increasing, which is impossible. The case t_k < t\* is symmetric. Consequence: **every
nonconvergent orbit crosses t\* infinitely often**, and since f_t > 0 > f_u its planar points
pass through the four quadrants around z\* in a fixed cyclic order forever.
(This may overlap with the six-cycle ordering work; it is stated here for all orbits.)

**Lemma B (no invariant set encloses the fixed point).** G is injective (f is strictly
decreasing in u), C¹, with 0 < det DG = −f_u < 1 everywhere. Let Ω be compact with G(Ω) = Ω
and z\* ∉ Ω. If z\* lay in a bounded component B of the complement of Ω, then G(B) is open
(invariance of domain), bounded, disjoint from Ω (injectivity), with boundary G(∂B) ⊂ Ω, so
G(B) is a whole bounded component; it contains z\*, so G(B) = B. Then
area(B) = ∫_B det DG < area(B), a contradiction. Consequences: no invariant closed curve
exists, so failure by an invariant circle or quasi-periodic motion is impossible for two rows;
the global attractor has zero area; the limit set of a nonconvergent orbit winds around z\*
(Lemma A) yet cannot enclose it.

**Lemma C (index count).** G maps the closed square D = Ī×Ī into itself, where I is the
open interval (log ρ − log k_max, log ρ − log k_min). For every p the fixed-point indices of
G^p on D sum to 1, and z\* contributes +1. So the nonconstant period-p points have total
index 0. Because det DG^p ∈ (0,1) there are no sources: a hyperbolic periodic point is a sink
(+1), a direct saddle (−1), or a flip saddle (+1). Consequences, assuming hyperbolicity:
* any cycle forces a direct-saddle cycle **and** a sink or flip-saddle cycle of period dividing p;
* "there is a cycle" is equivalent to "there is a periodic point with det(I − DG^p) ≤ 0", that
  is, a closed orbit with a real Floquet multiplier ≥ 1. This is a sound extra polynomial cut
  for the period-p solver queries, and it is also a proof target: show no closed orbit has a
  real multiplier ≥ 1;
* if flip saddles could be excluded, any two-row failure would come with an attracting cycle,
  which ordinary forward simulation detects. Experiment D shows flips cannot be excluded from
  the sign pattern of DG alone, so this needs the actual structure of f.

### 3.2 Proposed work

1. **Audit and formalize Lemmas A–C**, then add the cut det(I − DG^p) ≤ 0 to the strict
   Hermite and Stieltjes period-p queries.
2. **Replace 85-variable NRA queries by two-unknown interval searches.** For fixed n the state
   is planar. An interval Krawczyk cover of D for G^p − id proves "no period-p point" on a whole
   parameter box (n = 3 has five parameters). Lemma C gives a consistency check: indices found
   must sum to 1.
3. **Rigorous cell mapping (Conley–Morse graphs) on the planar map.** Outer-approximate G on a
   grid of D with interval arithmetic; if the only recurrent component lies inside the
   [explicit local basin](../explicit_local_basin/REPORT.md), convergence from every start is
   proved for that parameter box. This excludes non-periodic failure too, which fixed-period
   queries cannot. Target: every 2×3 matrix with contrast up to an explicit bound well above
   7+4√3, with box boundaries handled by the existing perturbation theorems.
4. **Threshold-jump accounting.** The original update and the transposed update (the proved
   m×2 scheme) differ only by the column weight factor 1 + 2P_j(1−P_j)(cosh w − 1) from the
   [transposition comparison](../../2xn/transposition_comparison/REPORT.md). That factor is
   near 1 unless the step w jumps across a column threshold t ≈ −log k_j. A proof could use the
   m×2 energy between jumps and bound the energy injected per jump; a counterexample must be
   built from large jumps, which is the regime of section 5. The two-row tropical map is a
   planar piecewise-linear map and may be classifiable by hand.

## 4. Raising the lower end (question 2)

1. **Certified computation for small shapes.** The cell-mapping method of 3.2(3) also applies
   to a single m×3 matrix (state dimension 4). It would give interval-certified convergence
   theorems for individual 3×3 matrices and small boxes far outside every current criterion.
2. **Break the "three times the contraction" barrier.** Ma's bound (3χ² < 1) and both overlap
   criteria (2/3 and 1/3 thresholds) are the same worst case: a linear part acting as −θ on
   the quotient gives λ² + 2θλ − θ = 0, unstable exactly when 3θ ≥ 1. The Sinkhorn Jacobian
   cannot do that in a fixed metric: DΣ(ξ) = D(ξ)⁻¹ W^T diag(1/r) W with D = diag of the
   column sums of the row-feasible matrix W, so it is positive semidefinite in the D(ξ) inner
   product. With D and W frozen, the m×2 implicit energy works in every dimension
   (H = ½‖Δ‖²_D + ½⟨e,(T⁻¹−I)e⟩_D decreases). A criterion of the form "spectral bound plus an
   explicit bound on how much D(ξ) varies over the absorbing set" should therefore pass 1/3.
3. **Tropical exclusions as linear certificates.** For a fixed dominance pattern, existence of
   a strict tropical cycle is a linear program (section 5). Infeasibility has a Farkas
   certificate, which is easy to check in Lean. Exhausting patterns for 2×n, 3×3 or m×3 at
   small periods would give rigorous statements about the extreme-contrast regime, which is
   the regime where every known failure lives.
4. **A possible shape lower bound.** Experiments E and H suggest real cycles sit where the
   tropical period map has neutral directions balanced by near-ties, one tie per neutral
   direction. Counting neutral directions against available ties may bound the number of rows
   or columns from below.

## 5. More counterexamples (question 3): the tropical pipeline

**Tropical BDRS.** Replace sums by maxima in log coordinates:
U = ρ − max_j(X + V), V′ = γ − max_i(X + U), X′ = X + U + V′.
Inside a fixed dominance pattern (which column dominates each row sum, which row dominates
each column sum, at each phase) every quantity is linear in (X⁰, ρ, γ, V). A strict tropical
p-cycle with a given pattern is therefore the solution set of a linear program, and a strict
tropical cycle is the limit of real BDRS on M = exp(s·X), r = exp(s·ρ), c = exp(s·γ) as s → ∞.

### 5.1 What was observed (exploratory)

* **A.** On the certified 7×6 data, tropical BDRS tracks the real cycle for one lap (step
  sizes 70, 69, 70, 81, 77, 71 nats against 69, 69, 68, 78, 73, 70) and then departs, as
  expected for a saddle. Of the 78 dominance choices per lap, 49 have gaps above 10 nats and
  12 have gaps below 1 nat.
* **E.** LP with the pattern read off each certified cycle (variables in [−1,1], maximize the
  smallest strict gap):

  | Source cycle | Max strict margin, free c | Uniform c | Outcome |
  | --- | --- | --- | --- |
  | 7×6 | 0 | 0 | No strict tropical cycle with this pattern; ties are essential |
  | 8×5 | 0.0257 | 0.0138 | Strict tropical six-cycle exists |
  | 9×5 | 0.0616 | 0.0246 | Strict tropical six-cycle exists |
  | 8×6 | 0.0339 | 0.0195 | Strict tropical six-cycle exists |

  Newton lifts from the tropical solution to a real six-cycle succeeded for 8×5 (s = 1000),
  9×5 (s = 1500, one Newton step, shift 1.7e−13 nats) and 8×6 (s = 1500), with return errors
  below 1e−44 and six phases hundreds of nats apart. The 8×5 Jacobian was numerically singular
  at s = 2000 from the LP centre: that pattern has neutral directions.
* **G, H. A 7×5 candidate.** Merging rows 1 and 4 of the 8×5 pattern (0-indexed; they never
  dominate a column in the same phase) leaves the LP feasible with margin 0.00398: a strict
  tropical 7×5 six-cycle. Newton from the LP centre fell to the fixed point. Damped Newton
  from random points of the LP cell at s = 6000 found real six-cycles (5 of 6 hits; none in
  three runs at s = 2500). An independent 60-digit replay from the stored 40-digit data
  returned after six steps to within 1.6e−35 for twelve consecutive steps, with the six phases
  at least 959 nats apart, all seven row directions distinct, and L1 row-marginal error
  reaching 1.98. Its contrast is enormous (largest cross-ratio about 2^32861, row marginals
  down to 1e−380, non-uniform c).
  **This is not a result.** The smallest certified five-column failure remains 8×5. The
  candidate needs a directed-interval Krawczyk certificate, the valid-start binding, and the
  usual independent replays before any claim.

### 5.2 Negative findings

* **B.** Random forward simulation of tropical BDRS (39,000 integer instances, thirteen shapes
  from 2×3 to 12×6) always converged, apart from 8 timeouts with fully tied marginals. Forward
  simulation finds only attracting cycles, so this says nothing about saddles.
* **F.** A naive big-M MILP over all patterns timed out at 300 s for 2×4, 3×3 (periods 4 and
  6), 4×4, 6×6, and for the 8×5 control where a solution is known to exist. It is not a usable
  search engine as written, and the timeouts exclude nothing.
* Row merges (0,1), (0,2), (0,6), (2,4) of the 8×5 pattern: no feasible strict pattern among
  15,689 tried each. Merge (1,2) did not finish.
* **C.** For the two-row map, f_t + f_u reaches about 2, so DG does not have spectral radius
  below 1 everywhere; 12,000 float forward runs showed no attracting cycle (24 slow,
  near-decomposable cases had not met the tolerance after 4,000 steps).
* **D.** Products of matrices [[a,−b],[1,0]] with a > 0, 0 < b < 1 can have an eigenvalue
  below −1 for length ≥ 3, so flip saddles are not excluded by signs alone.

### 5.3 Proposed work

1. **Certify or kill the 7×5 candidate** with the existing Krawczyk and Lean pipeline.
2. **Reduce its contrast by continuation in s**, and by choosing the point of the LP cell that
   minimizes the largest cross-ratio exponent subject to a fixed margin (itself an LP). The
   same LP applied to the 24×6 pattern is a principled attack on the 2^64 bound.
3. **Iterate merges**: 7×5 → 6×5, 8×6 → 7×6 → 6×6, and column merges toward four columns.
   Each pattern test is a millisecond LP, against hours for a nonlinear continuation.
4. **Pattern search by SAT/SMT over linear arithmetic** (the CDCL(T) setting PROBLEM.md first
   described), with symmetry breaking, instead of big-M MILP. Start with 3×3, 2×n and m×4.
5. **Handle ties explicitly.** For patterns like the 7×6 one, keep the tied terms as a small
   real subsystem on top of the linear skeleton; this is probably what the team's ten-unknown
   "compact state" models are.
6. **Look for an attracting cycle.** A phase in which every column's dominant row has the same
   dominant column erases the projective state; two such phases in a row make the tropical
   period map constant. A feasible pattern of that kind would lift to an attracting real
   cycle. That condition is checkable by the same LP.

## 6. Files

* This record: `results/general/provenance/CLAUDE_NEW_IDEAS_20261116.md`.
* Exploratory scripts and outputs: `.work/claude-ideas-20261116/`
  (`tropical_lift.py`, `tropical_milp.py`, `merge_search.py`, `lift_from_json.py`,
  `lift_multistart.py`; tropical solutions `tropical_*.json`, `merged_8x5_1_4.json`;
  real candidates `realcand_7x5_seed*.json`, `realcand_8x5_seed11_*.json`; logs).
* No file of the four-agent team was modified. No git operation was performed.
