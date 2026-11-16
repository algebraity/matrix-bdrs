import PositiveStateOrbit
import ProjectivePeriod

namespace BDRS.ProjectiveCycle
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

lemma state_nonfixed_profile_nonconstant {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hcur : ∀ j, 0 < s.1 j) (hprev : ∀ j, 0 < s.2 j)
    (hcur0 : s.1 j0 = 1) (hprev0 : s.2 j0 = 1)
    (hnonfixed : positiveStateStep K r c j0 s ≠ s) :
    ∃ n m, normalize j0 (stateProfile K r c j0 s n) ≠
      normalize j0 (stateProfile K r c j0 s m) := by
  classical
  by_contra hh
  push Not at hh
  have h10 := hh 1 0
  have h21 := hh 2 1
  rw [stateProfile_normalize j0 hK hr hc hcur hprev hcur0 hprev0,
    stateProfile_normalize j0 hK hr hc hcur hprev hcur0 hprev0] at h10 h21
  apply hnonfixed
  apply Prod.ext
  · simpa only [stateProfile_two, stateProfile_one] using h21
  · simpa only [stateProfile_one, stateProfile_zero, positiveStateStep] using h10

/-- A nonfixed positive normalized periodic point is reached from an explicit original start. -/
theorem normalized_state_root_realization {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} {p : ℕ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hcur : ∀ j, 0 < s.1 j) (hprev : ∀ j, 0 < s.2 j)
    (hcur0 : s.1 j0 = 1) (hprev0 : s.2 j0 = 1) (hp : 0 < p)
    (hreturn : (positiveStateStep K r c j0)^[p] s = s)
    (hnonfixed : positiveStateStep K r c j0 s ≠ s) :
    let M : I → J → ℝ := fun i j => K i j*s.1 j
    let v : J → ℝ := fun j => s.1 j/s.2 j
    (∀ i j, 0 < M i j) ∧ (∀ j, 0 < v j) ∧
      (∀ n, ((bdrsStep r c)^[n+p+1] (M,v)).1 = ((bdrsStep r c)^[n+1] (M,v)).1) ∧
      ¬ ∃ L : I → J → ℝ,
        Tendsto (fun n => ((bdrsStep r c)^[n] (M,v)).1) atTop (𝓝 L) := by
  let x := stateProfile K r c j0 s
  have hx := stateProfile_pos j0 hK hr hc hcur hprev
  have hnorm := stateProfile_normalize j0 hK hr hc hcur hprev hcur0 hprev0
  obtain ⟨lam, hlam, hrec⟩ := stateProfile_projective_recurrence j0 hK hr hc hcur hprev
  have hperiod : ∀ n, normalize j0 (x (n+p)) = normalize j0 (x n) := by
    intro n
    change normalize j0 (stateProfile K r c j0 s (n+p)) =
      normalize j0 (stateProfile K r c j0 s n)
    rw [hnorm, hnorm, stateProfile_periodic j0 hreturn]
  have hnonconstant := state_nonfixed_profile_nonconstant j0 hK hr hc hcur hprev
    hcur0 hprev0 hnonfixed
  have h := projective_periodic_realization j0 hK hr hx hlam hrec hp hperiod hnonconstant
  simpa only [matrixTail, x, stateProfile_seed] using h

/-- Equality of all matrix-tail periods and all normalized-pair return times. -/
theorem normalized_state_period_iff {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} {p : ℕ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hcur : ∀ j, 0 < s.1 j) (hprev : ∀ j, 0 < s.2 j)
    (hcur0 : s.1 j0 = 1) (hprev0 : s.2 j0 = 1) (hp : 0 < p)
    (hreturn : (positiveStateStep K r c j0)^[p] s = s) (d : ℕ) :
    (∀ n, ((bdrsStep r c)^[n+d+1]
        (fun i j => K i j*s.1 j, fun j => s.1 j/s.2 j)).1 =
      ((bdrsStep r c)^[n+1]
        (fun i j => K i j*s.1 j, fun j => s.1 j/s.2 j)).1) ↔
      (positiveStateStep K r c j0)^[d] s = s := by
  let x := stateProfile K r c j0 s
  have hx := stateProfile_pos j0 hK hr hc hcur hprev
  have hnorm := stateProfile_normalize j0 hK hr hc hcur hprev hcur0 hprev0
  obtain ⟨lam, hlam, hrec⟩ := stateProfile_projective_recurrence j0 hK hr hc hcur hprev
  have hperiod : ∀ n, normalize j0 (x (n+p)) = normalize j0 (x n) := by
    intro n
    change normalize j0 (stateProfile K r c j0 s (n+p)) =
      normalize j0 (stateProfile K r c j0 s n)
    rw [hnorm, hnorm, stateProfile_periodic j0 hreturn]
  have hiff := original_tail_period_iff j0 hK hr hx hlam hrec hp hperiod d
  have hseed := stateProfile_seed K r c j0 s
  change (∀ n, matrixTail K r c x (n+d) = matrixTail K r c x n) ↔ _ at hiff
  have hiff' : (∀ n, ((bdrsStep r c)^[n+d+1]
        (fun i j => K i j*s.1 j, fun j => s.1 j/s.2 j)).1 =
      ((bdrsStep r c)^[n+1]
        (fun i j => K i j*s.1 j, fun j => s.1 j/s.2 j)).1) ↔
      (∀ n, normalize j0 (x (n+d)) = normalize j0 (x n)) := by
    simpa only [matrixTail, x, hseed] using hiff
  rw [hiff']
  constructor
  · intro hdir
    have h0 := hdir 0
    have h1 := hdir 1
    change normalize j0 (stateProfile K r c j0 s (0+d)) =
      normalize j0 (stateProfile K r c j0 s 0) at h0
    change normalize j0 (stateProfile K r c j0 s (1+d)) =
      normalize j0 (stateProfile K r c j0 s 1) at h1
    rw [hnorm, hnorm] at h0 h1
    apply Prod.ext
    · change stateCurrent K r c j0 s d = s.1
      simpa only [show 1+d = d+1 by omega, stateProfile_succ, stateProfile_one,
        stateCurrent, Function.iterate_zero_apply] using h1
    · simpa only [Nat.zero_add, stateProfile_zero, stateProfile,
        Function.iterate_zero_apply] using h0
  · intro hd n
    change normalize j0 (stateProfile K r c j0 s (n+d)) =
      normalize j0 (stateProfile K r c j0 s n)
    rw [hnorm, hnorm, stateProfile_periodic j0 hd]

/-- Interval-separated current directions give distinct actual original matrix phases. -/
theorem normalized_state_phase_injective {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} {p : ℕ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hcur : ∀ j, 0 < s.1 j) (hprev : ∀ j, 0 < s.2 j)
    (hcur0 : s.1 j0 = 1) (hprev0 : s.2 j0 = 1) (hp : 0 < p)
    (hreturn : (positiveStateStep K r c j0)^[p] s = s)
    (hinj : Function.Injective (fun k : Fin p => stateCurrent K r c j0 s k.val)) :
    Function.Injective (fun k : Fin p => ((bdrsStep r c)^[k.val+1]
      (fun i j => K i j*s.1 j, fun j => s.1 j/s.2 j)).1) := by
  let x := stateProfile K r c j0 s
  have hx := stateProfile_pos j0 hK hr hc hcur hprev
  have hnorm := stateProfile_normalize j0 hK hr hc hcur hprev hcur0 hprev0
  obtain ⟨lam, hlam, hrec⟩ := stateProfile_projective_recurrence j0 hK hr hc hcur hprev
  intro a b he
  have hmat : matrixTail K r c x a.val = matrixTail K r c x b.val := by
    simpa only [matrixTail, x, stateProfile_seed] using he
  have hh := matrix_phase_identifies_next j0 hK hr hx hlam hrec a.val b.val hmat
  change normalize j0 (stateProfile K r c j0 s (a.val+2)) =
    normalize j0 (stateProfile K r c j0 s (b.val+2)) at hh
  rw [hnorm, hnorm] at hh
  have hcurEq : stateCurrent K r c j0 s (a.val+1) =
      stateCurrent K r c j0 s (b.val+1) := by
    simpa only [show a.val+2 = (a.val+1)+1 by omega,
      show b.val+2 = (b.val+1)+1 by omega, stateProfile_succ] using hh
  exact periodic_shift_injective (f := stateCurrent K r c j0 s) hp
    (stateCurrent_periodic j0 hreturn) hinj 1 hcurEq

lemma injective_phases_least_period {A : Type*} {f : ℕ → A} {p d : ℕ}
    (hp : 0 < p) (hinj : Function.Injective (fun k : Fin p => f k.val))
    (hd : 0 < d) (hperiod : ∀ n, f (n+d) = f n) : p ≤ d := by
  by_contra hh
  have hdp : d < p := Nat.lt_of_not_ge hh
  let a : Fin p := ⟨d, hdp⟩
  let b : Fin p := ⟨0, hp⟩
  have he : a = b := hinj (by simpa only [a, b, Nat.zero_add] using hperiod 0)
  have hv := congrArg Fin.val he
  dsimp only [a, b] at hv
  omega

/-- Complete distinct-phase realization for the current-first positive periodic-state checker. -/
theorem distinct_normalized_state_root_realization
    {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : (J → ℝ) × (J → ℝ)} {p : ℕ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hcur : ∀ j, 0 < s.1 j) (hprev : ∀ j, 0 < s.2 j)
    (hcur0 : s.1 j0 = 1) (hprev0 : s.2 j0 = 1) (hp : 2 ≤ p)
    (hreturn : (positiveStateStep K r c j0)^[p] s = s)
    (hinj : Function.Injective (fun k : Fin p => stateCurrent K r c j0 s k.val)) :
    let M : I → J → ℝ := fun i j => K i j*s.1 j
    let v : J → ℝ := fun j => s.1 j/s.2 j
    (∀ i j, 0 < M i j) ∧ (∀ j, 0 < v j) ∧
      (∀ n, ((bdrsStep r c)^[n+p+1] (M,v)).1 = ((bdrsStep r c)^[n+1] (M,v)).1) ∧
      Function.Injective (fun k : Fin p => ((bdrsStep r c)^[k.val+1] (M,v)).1) ∧
      (∀ d, 0 < d →
        (∀ n, ((bdrsStep r c)^[n+d+1] (M,v)).1 = ((bdrsStep r c)^[n+1] (M,v)).1) → p ≤ d) ∧
      ¬ ∃ L : I → J → ℝ,
        Tendsto (fun n => ((bdrsStep r c)^[n] (M,v)).1) atTop (𝓝 L) := by
  have hp0 : 0 < p := by omega
  have hnonfixed : positiveStateStep K r c j0 s ≠ s := by
    intro he
    let a : Fin p := ⟨0, hp0⟩
    let b : Fin p := ⟨1, by omega⟩
    have hab : a = b := hinj (by
      change s.1 = (positiveStateStep K r c j0 s).1
      rw [he])
    have hv := congrArg Fin.val hab
    dsimp only [a, b] at hv
    omega
  have h := normalized_state_root_realization j0 hK hr hc hcur hprev hcur0 hprev0
    hp0 hreturn hnonfixed
  have hphase := normalized_state_phase_injective j0 hK hr hc hcur hprev hcur0 hprev0
    hp0 hreturn hinj
  dsimp only at h ⊢
  refine ⟨h.1, h.2.1, h.2.2.1, hphase, ?_, h.2.2.2⟩
  intro d hd hper
  exact injective_phases_least_period
    (f := fun n => ((bdrsStep r c)^[n+1]
      (fun i j => K i j*s.1 j, fun j => s.1 j/s.2 j)).1) hp0 hphase hd hper

#print axioms normalized_state_root_realization
#print axioms normalized_state_period_iff
#print axioms normalized_state_phase_injective
#print axioms distinct_normalized_state_root_realization
end
end BDRS.ProjectiveCycle
