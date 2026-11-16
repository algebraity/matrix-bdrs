import ProjectiveLift
import Mathlib.Data.Nat.Periodic
import Mathlib.Data.Nat.ModEq

namespace BDRS.ProjectiveCycle
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- The positive-time matrix tail, with time zero equal to the first original update. -/
def matrixTail (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ)
    (x : ℕ → J → ℝ) (n : ℕ) : I → J → ℝ :=
  ((bdrsStep r c)^[n+1] (seed K x)).1

lemma output_projectively_periodic {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {p : ℕ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hx : ∀ n j, 0 < x n j)
    (hperiod : ∀ n, normalize j0 (x (n+p)) = normalize j0 (x n)) (n : ℕ) :
    scaledOutput K r c (extrap x (n+p)) = scaledOutput K r c (extrap x n) := by
  rw [← output_normalize j0 hK hr hx (n+p), ← output_normalize j0 hK hr hx n]
  have he : extrap (fun n => normalize j0 (x n)) (n+p) =
      extrap (fun n => normalize j0 (x n)) n := by
    funext j
    simp only [extrap]
    have hh : n+p+1 = (n+1)+p := by omega
    rw [hh, hperiod, hperiod]
  rw [he]

theorem original_tail_periodic {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ} {p : ℕ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j)
    (hperiod : ∀ n, normalize j0 (x (n+p)) = normalize j0 (x n)) :
    ∀ n, matrixTail K r c x (n+p) = matrixTail K r c x n := by
  intro n
  unfold matrixTail
  rw [projective_original_matrix hK hr hx hlam hrec,
    projective_original_matrix hK hr hx hlam hrec]
  exact output_projectively_periodic j0 hK hr hx hperiod n

/-- Equality of actual matrix phases identifies their next projective directions. -/
theorem matrix_phase_identifies_next {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j)
    (n m : ℕ) (he : matrixTail K r c x n = matrixTail K r c x m) :
    normalize j0 (x (n+2)) = normalize j0 (x (m+2)) := by
  let u : I → ℝ := fun i => lam n*r i/rowDen K (extrap x n) i
  let v : I → ℝ := fun i => lam m*r i/rowDen K (extrap x m) i
  have hu : ∀ i, 0 < u i := fun i =>
    div_pos (mul_pos (hlam n) (hr i)) (rowDen_pos hK (extrap_pos hx n) i)
  apply normalized_factor_unique (p := u) (p' := v) j0 hK hu (hx (n+2)) (hx (m+2))
  intro i j
  have hij := congrFun (congrFun he i) j
  change ((bdrsStep r c)^[n+1] (seed K x)).1 i j =
    ((bdrsStep r c)^[m+1] (seed K x)).1 i j at hij
  rw [projective_original_entries hK hr hx hlam hrec,
    projective_original_entries hK hr hx hlam hrec] at hij
  dsimp only [u, v]
  calc
    _ = lam n*r i*K i j*x (n+2) j/rowDen K (extrap x n) i := by ring
    _ = lam m*r i*K i j*x (m+2) j/rowDen K (extrap x m) i := hij
    _ = _ := by ring

/-- Every positive period of the matrix tail is exactly a projective-profile period.
The supplied period p only lets us remove the two initial profile terms. -/
theorem original_tail_period_iff {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ} {p : ℕ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j)
    (hp : 0 < p) (hperiod : ∀ n, normalize j0 (x (n+p)) = normalize j0 (x n))
    (d : ℕ) :
    (∀ n, matrixTail K r c x (n+d) = matrixTail K r c x n) ↔
      (∀ n, normalize j0 (x (n+d)) = normalize j0 (x n)) := by
  constructor
  · intro hmat n
    let k := n+p+p-2
    have hk : k+2 = n+p+p := by dsimp [k]; omega
    have hkd : (k+d)+2 = (n+d)+p+p := by omega
    have hh := matrix_phase_identifies_next j0 hK hr hx hlam hrec (k+d) k (hmat k)
    rw [hkd, hk, hperiod, hperiod, hperiod, hperiod] at hh
    exact hh
  · exact original_tail_periodic j0 hK hr hx hlam hrec

/-- Nonconstant projectively periodic representatives give a valid original failure. -/
theorem projective_periodic_realization {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ} {p : ℕ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j)
    (hp : 0 < p) (hperiod : ∀ n, normalize j0 (x (n+p)) = normalize j0 (x n))
    (hnonconstant : ∃ n m, normalize j0 (x n) ≠ normalize j0 (x m)) :
    (∀ i j, 0 < (seed K x).1 i j) ∧ (∀ j, 0 < (seed K x).2 j) ∧
      (∀ n, matrixTail K r c x (n+p) = matrixTail K r c x n) ∧
      ¬ ∃ L : I → J → ℝ,
        Tendsto (fun n => ((bdrsStep r c)^[n] (seed K x)).1) atTop (𝓝 L) := by
  refine ⟨fun i j => mul_pos (hK i j) (hx 1 j),
    fun j => div_pos (hx 1 j) (hx 0 j),
    original_tail_periodic j0 hK hr hx hlam hrec hperiod, ?_⟩
  let Q := recurrence K r c (x 0) (x 1)
  have hQ := recurrence_ray_positive hK hr hx hlam hrec
  have hQrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j :=
    recurrence_relation K r c _ _
  have hnorm := recurrence_ray_normalize j0 hK hr hx hlam hrec
  have hQperiod : ∀ n, normalize j0 (Q (n+p)) = normalize j0 (Q n) := by
    intro n
    change normalize j0 (recurrence K r c (x 0) (x 1) (n+p)) =
      normalize j0 (recurrence K r c (x 0) (x 1) n)
    rw [hnorm, hnorm, hperiod]
  have hQnonconstant : ∃ n m, normalize j0 (Q n) ≠ normalize j0 (Q m) := by
    obtain ⟨n, m, hnm⟩ := hnonconstant
    refine ⟨n, m, ?_⟩
    change normalize j0 (recurrence K r c (x 0) (x 1) n) ≠
      normalize j0 (recurrence K r c (x 0) (x 1) m)
    simpa only [hnorm] using hnm
  have hf := R2_original j0 hK hr hQ hQrec hp hQperiod hQnonconstant
  simpa only [seed, Q, recurrence_one, recurrence_zero] using hf

lemma periodic_shift_injective {A : Type*} {f : ℕ → A} {p : ℕ} (hp : 0 < p)
    (hperiod : ∀ n, f (n+p) = f n)
    (hinj : Function.Injective (fun k : Fin p => f k.val)) (s : ℕ) :
    Function.Injective (fun k : Fin p => f (k.val+s)) := by
  intro a b he
  have hmod : Function.Periodic f p := hperiod
  let aa : Fin p := ⟨(a.val+s)%p, Nat.mod_lt _ hp⟩
  let bb : Fin p := ⟨(b.val+s)%p, Nat.mod_lt _ hp⟩
  have hab : aa = bb := hinj (by
    change f ((a.val+s)%p) = f ((b.val+s)%p)
    rw [hmod.map_mod_nat, hmod.map_mod_nat]
    exact he)
  have hh : a.val+s ≡ b.val+s [MOD p] := congrArg Fin.val hab
  have hv := Nat.ModEq.add_right_cancel' s hh
  apply Fin.ext
  simpa only [Nat.ModEq, Nat.mod_eq_of_lt a.isLt, Nat.mod_eq_of_lt b.isLt] using hv

/-- Pairwise distinct projective phase values force pairwise distinct actual matrix phases. -/
theorem original_phase_injective {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ} {p : ℕ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j)
    (hp : 0 < p) (hperiod : ∀ n, normalize j0 (x (n+p)) = normalize j0 (x n))
    (hinj : Function.Injective (fun k : Fin p => normalize j0 (x k.val))) :
    Function.Injective (fun k : Fin p => matrixTail K r c x k.val) := by
  intro a b he
  exact periodic_shift_injective (f := fun n => normalize j0 (x n)) hp hperiod hinj 2
    (matrix_phase_identifies_next j0 hK hr hx hlam hrec a.val b.val he)

#print axioms original_tail_period_iff
#print axioms projective_periodic_realization
#print axioms original_phase_injective
end
end BDRS.ProjectiveCycle
