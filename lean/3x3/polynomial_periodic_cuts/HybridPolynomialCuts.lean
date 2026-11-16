import HybridProfiles

namespace BDRS.HybridProfiles
open BDRS.HybridOverlap BDRS.SharpStochastic BDRS.PosteriorOverlap BDRS.ColumnOverlap
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.MarginalOverlap
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

/-- All four products are needed when each stochastic factor takes its own minimum. -/
theorem min_product_ge_iff {a u v k : ℝ} (ha : 0 ≤ a) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    k ≤ min a u * min a v ↔
      k ≤ a*a ∧ k ≤ a*u ∧ k ≤ a*v ∧ k ≤ u*v := by
  have hma : 0 ≤ min a u := le_min ha hu
  have hmb : 0 ≤ min a v := le_min ha hv
  constructor
  · intro h
    refine ⟨h.trans (mul_le_mul (min_le_left _ _) (min_le_left _ _) hmb ha), ?_,
      h.trans (mul_le_mul (min_le_left _ _) (min_le_right _ _) hmb ha),
      h.trans (mul_le_mul (min_le_right _ _) (min_le_right _ _) hmb hu)⟩
    have hh := h.trans (mul_le_mul (min_le_right a u) (min_le_left a v) hmb hu)
    simpa only [mul_comm u a] using hh
  · rintro ⟨haa,hau,hav,huv⟩
    rcases le_total a u with hau' | hua'
    · rcases le_total a v with hav' | hva'
      · simpa only [min_eq_left hau', min_eq_left hav'] using haa
      · simpa only [min_eq_left hau', min_eq_right hva'] using hav
    · rcases le_total a v with hav' | hva'
      · simpa only [min_eq_right hua', min_eq_left hav', mul_comm u a] using hau
      · simpa only [min_eq_right hua', min_eq_right hva'] using huv

/-- Positive denominators give exactly the four nonstrict polynomial clauses. -/
theorem min_sharp_product_ge_third_iff {g u v : ℝ}
    (hg : 1 ≤ g) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    (1:ℝ)/3 ≤ min (sharpRate g) u * min (sharpRate g) v ↔
      (g+1)^2 ≤ 3*(g-1)^2 ∧ g+1 ≤ 3*(g-1)*u ∧
      g+1 ≤ 3*(g-1)*v ∧ 1 ≤ 3*u*v := by
  have hd : 0 < g+1 := by linarith
  rw [min_product_ge_iff (sharpRate_nonneg hg) hu hv]
  have h1 : (1:ℝ)/3 ≤ sharpRate g*sharpRate g ↔ (g+1)^2 ≤ 3*(g-1)^2 := by
    rw [← pow_two, sharpRate, div_pow, le_div_iff₀ (sq_pos_of_pos hd)]
    constructor <;> intro h <;> nlinarith
  have h2 : (1:ℝ)/3 ≤ sharpRate g*u ↔ g+1 ≤ 3*(g-1)*u := by
    rw [sharpRate, div_mul_eq_mul_div, le_div_iff₀ hd]
    constructor <;> intro h <;> nlinarith
  have h3 : (1:ℝ)/3 ≤ sharpRate g*v ↔ g+1 ≤ 3*(g-1)*v := by
    rw [sharpRate, div_mul_eq_mul_div, le_div_iff₀ hd]
    constructor <;> intro h <;> nlinarith
  have h4 : (1:ℝ)/3 ≤ u*v ↔ 1 ≤ 3*u*v := by
    constructor <;> intro h <;> nlinarith
  rw [h1,h2,h3,h4]

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- The finite overlap certificate converts to four necessary polynomial inequalities. -/
theorem hybrid_rate_ge_third_polynomial {r : I → ℝ} {c : J → ℝ}
    {spread : I → I → ℝ} {lower upper : J → J → ℝ} {g : ℝ}
    (hg : 1 ≤ g)
    (hrow : (∑ i, overlapWeight r spread i) ≤ 1)
    (hcol : (∑ j, columnWeight c lower upper j) ≤ 1)
    (hge : (1:ℝ)/3 ≤ hybridRate r c spread lower upper g) :
    (g+1)^2 ≤ 3*(g-1)^2 ∧
      g+1 ≤ 3*(g-1)*(1-∑ i, overlapWeight r spread i) ∧
      g+1 ≤ 3*(g-1)*(1-∑ j, columnWeight c lower upper j) ∧
      1 ≤ 3*(1-∑ i, overlapWeight r spread i)*(1-∑ j, columnWeight c lower upper j) := by
  exact (min_sharp_product_ge_third_iff hg (sub_nonneg.2 hrow)
    (sub_nonneg.2 hcol)).mp hge

/-- Every nonconstant positive periodic profile obeys all four nonstrict polynomial cuts. -/
theorem periodic_profile_polynomial_cuts {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {spread : I → I → ℝ} {lower upper : J → J → ℝ} {g : ℝ}
    {x : ℕ → J → ℝ} {lam : ℕ → ℝ} {p : ℕ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j)
    (hx : ∀ n j, 0 < x n j) (hlam : ∀ n, 0 < lam n)
    (hrec : ∀ n j, sinkhorn K r c (extrap x n) j = lam n*x (n+2) j)
    (hp : 0 < p) (hperiod : ∀ n, normalize j0 (x (n+p)) = normalize j0 (x n))
    (hnonconstant : ∃ n m, normalize j0 (x n) ≠ normalize j0 (x m))
    (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h)
    (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hlo : ∀ i j h, lower j h*K i h ≤ K i j)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h)
    (hg : 1 ≤ g) (hglobal : ∀ i l j h, K i j*K l h ≤ g^2*K l j*K i h) :
    (g+1)^2 ≤ 3*(g-1)^2 ∧
      g+1 ≤ 3*(g-1)*(1-∑ i, overlapWeight r spread i) ∧
      g+1 ≤ 3*(g-1)*(1-∑ j, columnWeight c lower upper j) ∧
      1 ≤ 3*(1-∑ i, overlapWeight r spread i)*(1-∑ j, columnWeight c lower upper j) := by
  have hge := periodic_profile_rate_ge_third j0 hK hr hc hmass hx hlam hrec hp hperiod
    hnonconstant hs hcross hlopos hhipos hlo hhi hg hglobal
  exact hybrid_rate_ge_third_polynomial hg (overlap_sum_le_one hK hr hs hcross)
    (columnWeight_sum_le_one hc hlopos (lower_le_upper hK hlo hhi)) hge

#print axioms periodic_profile_polynomial_cuts
#print axioms min_product_ge_iff
#print axioms min_sharp_product_ge_third_iff
#print axioms hybrid_rate_ge_third_polynomial
end
end BDRS.HybridProfiles
