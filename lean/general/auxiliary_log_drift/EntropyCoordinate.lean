import AuxiliaryLogGain

namespace BDRS.AuxiliaryLogDrift
open BDRS.NoPeriodThree
open scoped BigOperators
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

/-- One rare coordinate gives a rigorous entropy lower bound; other terms may be negative. -/
lemma relativeEntropy_coordinate_lower {a b : J → ℝ}
    (ha : ∀ j, 0 < a j) (hb : ∀ j, 0 < b j)
    (hmass : ∑ j, a j = ∑ j, b j) (j : J) :
    a j*Real.log (a j/b j)+b j-a j ≤ relativeEntropy a b := by
  let gap : J → ℝ := fun k => a k*Real.log (a k/b k)+b k-a k
  have hgap (k : J) : 0 ≤ gap k := by
    have h := mul_le_mul_of_nonneg_left (log_tangent (ha k) (hb k)) (ha k).le
    have hid : a k*((b k-a k)/a k) = b k-a k := by field_simp [ne_of_gt (ha k)]
    rw [hid] at h
    dsimp [gap]
    rw [Real.log_div (ne_of_gt (ha k)) (ne_of_gt (hb k))]
    nlinarith
  have hs : (∑ k, gap k) = relativeEntropy a b := by
    dsimp [gap,relativeEntropy]
    rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,hmass]
    ring
  have hh := Finset.single_le_sum (fun k (_ : k ∈ (Finset.univ : Finset J)) => hgap k)
    (Finset.mem_univ j)
  rw [hs] at hh
  exact hh

/-- A majority posterior from a very small target row forces a large entropy gain. -/
lemma rare_coordinate_entropy_lower {a b : J → ℝ} {rho w : ℝ}
    (ha : ∀ j, 0 < a j) (hb : ∀ j, 0 < b j)
    (hmass : ∑ j, a j = ∑ j, b j) (j : J) (e : ℕ)
    (haj : a j = 1/6) (hweighted : b j*w ≤ rho) (hw : 1/2 < w)
    (hrho : rho*(2:ℝ)^e < 1) :
    (((e:ℝ)-4)*Real.log 2-1)/6 < relativeEntropy a b := by
  have hp : (0:ℝ) < (2:ℝ)^e := by positivity
  have hhalf : b j/2 < rho := lt_of_lt_of_le (by nlinarith [hb j]) hweighted
  have hmul := mul_lt_mul_of_pos_right hhalf hp
  have hsmall : b j*(2:ℝ)^e < 2 := by nlinarith
  have hratio : (2:ℝ)^e/16 < a j/b j := by
    apply (lt_div_iff₀ (hb j)).2
    rw [haj]
    nlinarith
  have hlog := Real.log_lt_log (by positivity : (0:ℝ) < (2:ℝ)^e/16) hratio
  have h16 : Real.log (16:ℝ) = 4*Real.log 2 := by
    have h := Real.log_pow (2:ℝ) 4
    norm_num at h
    exact h
  rw [Real.log_div (ne_of_gt hp) (by norm_num : (16:ℝ) ≠ 0),Real.log_pow,h16] at hlog
  rw [haj] at hlog
  have hlower := relativeEntropy_coordinate_lower ha hb hmass j
  rw [haj] at hlower
  nlinarith [hb j]

lemma half_le_log_two : (1:ℝ)/2 ≤ Real.log 2 := by
  have h := Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 1/2)
  rw [Real.log_div (by norm_num : (1:ℝ) ≠ 0) (by norm_num : (2:ℝ) ≠ 0),Real.log_one] at h
  norm_num at h
  linarith

#print axioms rare_coordinate_entropy_lower
#print axioms half_le_log_two
end
end BDRS.AuxiliaryLogDrift
