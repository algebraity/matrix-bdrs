import InputGapBounds
import Oscillation

namespace BDRS.RowTransposeComparison
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- One common logarithmic interval, which pays the cap only once. -/
theorem rowMap_log_error_interval {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {a b : I → ℝ} {m M : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hm : 0 < m) (hbound : ∀ i, m ≤ a i/b i ∧ a i/b i ≤ M) (i : I) :
    -Real.log (BDRS.BoundedMoments.cap m M) ≤
      Real.log (rowMap K r c a b i)-
        Real.log (sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) i) ∧
      Real.log (rowMap K r c a b i)-
        Real.log (sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) i) ≤ 0 := by
  have hM : 0 < M := (div_pos (ha (Classical.arbitrary I)) (hb _)).trans_le (hbound _).2
  have hcap : 0 < BDRS.BoundedMoments.cap m M :=
    lt_of_lt_of_le zero_lt_one (BDRS.BoundedMoments.cap_ge_one hm hM)
  have hA := rowMap_pos hK hr hc ha hb i
  have hD := transposed_pos hK hr hc ha hb i
  have hh := rowMap_ratio_bounds hK hr hc ha hb hm hbound i
  have hlo := Real.log_le_log (div_pos zero_lt_one hcap) hh.1
  have hhi := Real.log_le_log (div_pos hA hD) hh.2
  rw [Real.log_div (ne_of_gt hA) (ne_of_gt hD)] at hlo hhi
  simpa only [one_div,Real.log_inv,Real.log_one] using And.intro hlo hhi

/-- Hilbert distance between the actual row map and the input-transposed map. -/
theorem rowMap_hilbert_error_le {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {a b : I → ℝ} {m M : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hm : 0 < m) (hbound : ∀ i, m ≤ a i/b i ∧ a i/b i ≤ M) :
    BDRS.Oscillation.osc (fun i => Real.log (rowMap K r c a b i)-
      Real.log (sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) i)) ≤
        Real.log (BDRS.BoundedMoments.cap m M) := by
  apply BDRS.Oscillation.osc_le
  intro i l
  have hi := rowMap_log_error_interval hK hr hc ha hb hm hbound i
  have hl := rowMap_log_error_interval hK hr hc ha hb hm hbound l
  linarith

/-- Every log direction has the same bound, including two-row normalized directions. -/
theorem rowMap_log_direction_error_le {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {a b : I → ℝ} {m M : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hm : 0 < m) (hbound : ∀ i, m ≤ a i/b i ∧ a i/b i ≤ M) (i l : I) :
    |Real.log (rowMap K r c a b i/rowMap K r c a b l)-
      Real.log (sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) i/
        sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) l)| ≤
      Real.log (BDRS.BoundedMoments.cap m M) := by
  have hi := rowMap_log_error_interval hK hr hc ha hb hm hbound i
  have hl := rowMap_log_error_interval hK hr hc ha hb hm hbound l
  rw [Real.log_div (ne_of_gt (rowMap_pos hK hr hc ha hb i))
      (ne_of_gt (rowMap_pos hK hr hc ha hb l)),
    Real.log_div (ne_of_gt (transposed_pos hK hr hc ha hb i))
      (ne_of_gt (transposed_pos hK hr hc ha hb l)),abs_le]
  constructor <;> linarith

/-- The exact cap for two positive row ratios x/y and one, with no strict spread premise. -/
lemma two_row_cap {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    BDRS.BoundedMoments.cap (min (x/y) 1) (max (x/y) 1) = (x+y)^2/(4*x*y) := by
  unfold BDRS.BoundedMoments.cap
  rw [min_add_max]
  have hp : 4*min (x/y) 1*max (x/y) 1 = 4*(x/y) := by
    calc
      _ = 4*(min (x/y) 1*max (x/y) 1) := by ring
      _ = _ := by rw [min_mul_max,mul_one]
  rw [hp]
  field_simp [ne_of_gt hx,ne_of_gt hy]
  <;> ring

theorem two_row_log_direction_error_le {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ}
    {c : J → ℝ} {x y : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hx : 0 < x) (hy : 0 < y) :
    |Real.log (rowMap K r c ![x,1] ![y,1] 0/rowMap K r c ![x,1] ![y,1] 1)-
      Real.log (sinkhorn (fun j i => K i j) c r (fun i => (![x,1] i)^2/![y,1] i) 0/
        sinkhorn (fun j i => K i j) c r (fun i => (![x,1] i)^2/![y,1] i) 1)| ≤
      Real.log ((x+y)^2/(4*x*y)) := by
  have ha : ∀ i : Fin 2, 0 < ![x,1] i := by intro i; fin_cases i <;> simpa using hx
  have hb : ∀ i : Fin 2, 0 < ![y,1] i := by intro i; fin_cases i <;> simpa using hy
  have hm : 0 < min (x/y) 1 := lt_min (div_pos hx hy) zero_lt_one
  have hbound : ∀ i : Fin 2, min (x/y) 1 ≤ ![x,1] i/![y,1] i ∧
      ![x,1] i/![y,1] i ≤ max (x/y) 1 := by
    intro i
    fin_cases i
    · exact ⟨min_le_left _ _,le_max_left _ _⟩
    · simpa using
        And.intro (min_le_right (x/y) 1) (le_max_right (x/y) 1)
  have hh := rowMap_log_direction_error_le hK hr hc ha hb hm hbound 0 1
  rwa [two_row_cap hx hy] at hh

#print axioms rowMap_log_error_interval
#print axioms rowMap_hilbert_error_le
#print axioms rowMap_log_direction_error_le
#print axioms two_row_log_direction_error_le
end
end BDRS.RowTransposeComparison
