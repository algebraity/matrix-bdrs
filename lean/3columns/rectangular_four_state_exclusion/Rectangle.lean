import MultiplicativeCycle

namespace BDRS.Rectangle
open BDRS.Cycle BDRS.MultiplicativeCycle
open scoped BigOperators
noncomputable section
abbrev C3 := Fin 3
abbrev C4 := Fin 4

def q (t : ℝ) : C4 → C3 → ℝ := ![![1,1,1],![t,1,1],![t,t,1],![1,t,1]]
def z (t : ℝ) (k : C4) (j : C3) : ℝ := (q t k j)^2/q t (k-1) j
def c (_ : C3) : ℝ := 1/3
def pick : C3 → C4 := ![1,2,3]
def triangleProduct (t : ℝ) : ℝ := ∏ k : C3,
  (∑ j : C3, c j*z t (pick (k+1)) j/q t (pick k+1) j)/
  (∑ j : C3, c j*z t (pick k) j/q t (pick k+1) j)

lemma q_pos {t : ℝ} (ht : 0 < t) (k : C4) (j : C3) : 0 < q t k j := by
  fin_cases k <;> fin_cases j <;> norm_num [q] <;> exact ht
lemma z_pos {t : ℝ} (ht : 0 < t) (k : C4) (j : C3) : 0 < z t k j :=
  div_pos (sq_pos_of_pos (q_pos ht k j)) (q_pos ht (k-1) j)

lemma triangle_formula {t : ℝ} (ht : 0 < t) :
    triangleProduct t = t*(t+2)*(t^2+2)/(t^2+t+1)^2 := by
  have hn := ne_of_gt ht
  have hD : t^2+t+1 ≠ 0 := ne_of_gt (by positivity)
  have hB : 2*t+1 ≠ 0 := ne_of_gt (by positivity)
  norm_num [triangleProduct,c,z,q,pick,Fin.prod_univ_succ,Fin.sum_univ_succ]
  field_simp [hn,hD,hB]
  <;> ring

lemma triangle_less_than_one {t : ℝ} (ht : 0 < t) (hne : t ≠ 1) : triangleProduct t < 1 := by
  rw [triangle_formula ht]
  have hD : 0 < (t^2+t+1)^2 := sq_pos_of_pos (by positivity)
  apply (div_lt_one hD).2
  have hid : (t^2+t+1)^2-t*(t+2)*(t^2+2) = (t-1)^2 := by ring
  have hp := sq_pos_of_ne_zero (sub_ne_zero.2 hne)
  linarith

/-- No positive matrix with any row count has this nonconstant rectangular four-state pattern. -/
theorem no_rectangular_cycle {I : Type*} [Fintype I] [Nonempty I]
    {K : I → C3 → ℝ} {r : I → ℝ} {lam : C4 → ℝ} {t : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k)
    (ht : 0 < t) (hne : t ≠ 1) :
    ¬ (∀ k j, sinkhorn K r c (z t k) j = lam k*q t (k+1) j) := by
  intro hS
  have h := orbit_data_permutation_constraint (fun k : C3 => z t (pick k))
    (fun k : C3 => q t (pick k+1)) (fun k : C3 => lam (pick k)) (Equiv.addRight (1:C3))
    hK hr (fun _ => by norm_num [c])
    (fun k j => z_pos ht (pick k) j) (fun k j => q_pos ht (pick k+1) j)
    (fun k => hlam (pick k)) (fun k j => hS (pick k) j)
  have hneeded : 1 ≤ triangleProduct t := h
  have hbad := triangle_less_than_one ht hne
  linarith

#print axioms no_rectangular_cycle
end
end BDRS.Rectangle
