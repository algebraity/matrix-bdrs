import PeriodicCycleProduct
import ProjectiveLift

namespace BDRS.AuxiliaryLogDrift
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.ProjectiveCycle
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def multiplierPrefix (lam : ℕ → ℝ) (n : ℕ) : ℝ := (Finset.range n).prod lam

lemma multiplierPrefix_pos {lam : ℕ → ℝ} (hlam : ∀ n, 0 < lam n) (n : ℕ) :
    0 < multiplierPrefix lam n := Finset.prod_pos (fun k _ => hlam k)

lemma multiplierPrefix_succ (lam : ℕ → ℝ) (n : ℕ) :
    multiplierPrefix lam (n+1) = multiplierPrefix lam n*lam n := Finset.prod_range_succ lam n

/-- The actual literal auxiliary scalar is the exact prefix product of the phase gauges. -/
theorem original_auxiliary_prefix {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j) :
    ∀ n j, ((bdrsStep r c)^[n+1] (seed K x)).2 j =
      multiplierPrefix lam (n+1)*x (n+2) j/x (n+1) j := by
  intro n
  induction n with
  | zero =>
    have hh := step_from_scalings hK hr (fun _ => by norm_num : ∀ _ : I, (0:ℝ)<1)
      (hx 1) (hx 0) (by norm_num : (0:ℝ)<1) (hrec 0)
    intro j
    simpa [bdrsStep,seed,multiplierPrefix,extrap] using hh.1 j
  | succ n ih =>
    let d : I → ℝ := fun i => lam n*r i/rowDen K (extrap x n) i
    have hd : ∀ i, 0 < d i := fun i =>
      div_pos (mul_pos (hlam n) (hr i)) (rowDen_pos hK (extrap_pos hx n) i)
    have hmat : ((bdrsStep r c)^[n+1] (seed K x)).1 =
        fun i j => d i*K i j*x (n+2) j := by
      funext i j
      rw [projective_original_entries hK hr hx hlam hrec]
      dsimp [d]
      ring
    have haux : ((bdrsStep r c)^[n+1] (seed K x)).2 =
        fun j => multiplierPrefix lam (n+1)*x (n+2) j/x (n+1) j := funext ih
    have hS : ∀ j, sinkhorn K r c (fun j => (x (n+2) j)^2/x (n+1) j) j =
        lam (n+1)*x (n+3) j := by simpa [extrap,Nat.add_assoc] using hrec (n+1)
    have hs := step_from_scalings hK hr hd (hx (n+2)) (hx (n+1))
      (multiplierPrefix_pos hlam (n+1)) hS
    intro j
    rw [show n+1+1 = n+2 by omega,show n+2 = (n+1)+1 by omega,
      Function.iterate_succ_apply']
    change colUpdate ((bdrsStep r c)^[n+1] (seed K x)).1 r c
      ((bdrsStep r c)^[n+1] (seed K x)).2 j = _
    rw [hmat,haux]
    rw [multiplierPrefix_succ lam (n+1)]
    simpa only [Nat.add_assoc,mul_assoc] using hs.1 j

lemma multiplierPrefix_period (lam : ℕ → ℝ) (p : ℕ)
    (hperiod : ∀ n, lam (n+p) = lam n) :
    ∀ n, multiplierPrefix lam (n+p) = multiplierPrefix lam p*multiplierPrefix lam n := by
  intro n
  induction n with
  | zero => simp [multiplierPrefix]
  | succ n ih =>
    rw [show n+1+p = (n+p)+1 by omega,multiplierPrefix_succ,ih,hperiod,
      multiplierPrefix_succ]
    ring

/-- Actual phase equations determine periodic gauges from a periodic positive profile. -/
lemma phase_gauges_periodic {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ} {p : ℕ}
    (hx : ∀ n j, 0 < x n j) (hperiod : ∀ n, x (n+p) = x n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j) :
    ∀ n, lam (n+p) = lam n := by
  obtain ⟨anchor⟩ := ‹Nonempty J›
  intro n
  have he : extrap x (n+p) = extrap x n := by
    funext j
    unfold extrap
    rw [show n+p+1 = (n+1)+p by omega,hperiod,hperiod]
  have h1 := hrec (n+p) anchor
  rw [he,show n+p+2 = (n+2)+p by omega,hperiod] at h1
  have h2 := hrec n anchor
  exact mul_right_cancel₀ (ne_of_gt (hx (n+2) anchor)) (h1.symm.trans h2)

/-- Every literal auxiliary coordinate is multiplied by the exact phase product after one cycle. -/
theorem original_auxiliary_cycle_multiplier {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ} {p : ℕ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j)
    (hperiod : ∀ n, x (n+p) = x n) :
    ∀ n j, ((bdrsStep r c)^[n+p+1] (seed K x)).2 j =
      multiplierPrefix lam p*((bdrsStep r c)^[n+1] (seed K x)).2 j := by
  have hlamper := phase_gauges_periodic hx hperiod hrec
  intro n j
  have hh := original_auxiliary_prefix hK hr hx hlam hrec (n+p) j
  rw [show n+p+1 = (n+1)+p by omega,multiplierPrefix_period lam p hlamper,
    show n+p+2 = (n+2)+p by omega,hperiod,hperiod] at hh
  rw [show n+p+1 = n+1+p by omega,hh,original_auxiliary_prefix hK hr hx hlam hrec]
  ring

/-- A phase product above one gives strict literal growth between same-phase visits. -/
theorem original_auxiliary_cycle_strict_growth {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ} {p : ℕ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j)
    (hperiod : ∀ n, x (n+p) = x n) (hgain : 1 < multiplierPrefix lam p) :
    ∀ n j, ((bdrsStep r c)^[n+1] (seed K x)).2 j <
      ((bdrsStep r c)^[n+p+1] (seed K x)).2 j := by
  intro n j
  have hp : 0 < ((bdrsStep r c)^[n+1] (seed K x)).2 j := by
    rw [original_auxiliary_prefix hK hr hx hlam hrec]
    exact div_pos (mul_pos (multiplierPrefix_pos hlam (n+1)) (hx (n+2) j)) (hx (n+1) j)
  rw [original_auxiliary_cycle_multiplier hK hr hx hlam hrec hperiod]
  simpa only [one_mul] using mul_lt_mul_of_pos_right hgain hp

/-- Exact geometric scalar growth along visits to each matrix-tail phase. -/
theorem original_auxiliary_cycle_powers {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ} {p : ℕ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j)
    (hperiod : ∀ n, x (n+p) = x n) (n k : ℕ) (j : J) :
    ((bdrsStep r c)^[n+k*p+1] (seed K x)).2 j =
      (multiplierPrefix lam p)^k*((bdrsStep r c)^[n+1] (seed K x)).2 j := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [show n+(k+1)*p+1 = (n+k*p)+p+1 by simp [Nat.add_mul,Nat.add_assoc],
      original_auxiliary_cycle_multiplier hK hr hx hlam hrec hperiod,ih,pow_succ]
    ring

#print axioms original_auxiliary_cycle_strict_growth
#print axioms original_auxiliary_cycle_powers

#print axioms original_auxiliary_prefix
#print axioms original_auxiliary_cycle_multiplier
end
end BDRS.AuxiliaryLogDrift
