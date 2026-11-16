import OverlapPrimitives

namespace BDRS.SharpStochastic
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty J]

def sharpRate (g : ℝ) : ℝ := (g-1)/(g+1)

lemma sharpRate_nonneg {g : ℝ} (hg : 1 ≤ g) : 0 ≤ sharpRate g := by
  unfold sharpRate
  exact div_nonneg (by linarith) (by linarith)

/-- The positive mass of a difference of two probabilities has the sharp square-root bound. -/
lemma positive_gap_bound {p q : J → ℝ} {g : ℝ}
    (hp : ∀ j, 0 ≤ p j) (hq : ∀ j, 0 ≤ q j)
    (hps : ∑ j, p j = 1) (hqs : ∑ j, q j = 1) (hg : 1 ≤ g)
    (hcross : ∀ j l, p j*q l ≤ g^2*q j*p l) :
    (∑ j ∈ Finset.univ.filter (fun j => q j < p j), (p j-q j)) ≤ sharpRate g := by
  classical
  let s : Finset J := Finset.univ.filter (fun j => q j < p j)
  let x : ℝ := ∑ j ∈ s, q j
  let y : ℝ := ∑ j ∈ s, p j
  let d : ℝ := y-x
  have hx : 0 ≤ x := Finset.sum_nonneg (fun j _ => hq j)
  have hxs : (∑ j ∈ sᶜ, q j) = 1-x := by
    have hh := Finset.sum_add_sum_compl s q
    rw [hqs] at hh
    dsimp [x]
    linarith
  have hys : (∑ j ∈ sᶜ, p j) = 1-y := by
    have hh := Finset.sum_add_sum_compl s p
    rw [hps] at hh
    dsimp [y]
    linarith
  have hc : y*(1-x) ≤ g^2*x*(1-y) := by
    calc
      y*(1-x) = ∑ j ∈ s, ∑ l ∈ sᶜ, p j*q l := by
        rw [←hxs]
        dsimp [y]
        rw [Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro j _
        rw [Finset.mul_sum]
      _ ≤ ∑ j ∈ s, ∑ l ∈ sᶜ, g^2*q j*p l :=
        Finset.sum_le_sum (fun j _ => Finset.sum_le_sum (fun l _ => hcross j l))
      _ = g^2*x*(1-y) := by
        rw [←hys]
        dsimp [x]
        simp only [Finset.mul_sum,Finset.sum_mul,mul_assoc]
        rw [Finset.sum_comm]
  have hgg : 0 ≤ g^2-1 := by nlinarith
  have hden : 0 < 1+(g^2-1)*x := by nlinarith [mul_nonneg hgg hx]
  have hbase : d*(1+(g^2-1)*x) ≤ (g^2-1)*x*(1-x) := by
    dsimp [d]
    nlinarith [hc]
  have hid : sharpRate g*(1+(g^2-1)*x)-(g^2-1)*x*(1-x) =
      sharpRate g*(1-(g+1)*x)^2 := by
    unfold sharpRate
    field_simp [show g+1 ≠ 0 by linarith]
    <;> ring
  have hcap : (g^2-1)*x*(1-x) ≤ sharpRate g*(1+(g^2-1)*x) := by
    have hh := mul_nonneg (sharpRate_nonneg hg) (sq_nonneg (1-(g+1)*x))
    rw [←hid] at hh
    linarith
  have hd : d ≤ sharpRate g := le_of_mul_le_mul_right (hbase.trans hcap) hden
  simpa only [s,d,x,y,Finset.sum_sub_distrib] using hd

/-- Coordinate-difference contraction for a stochastic pair with bounded cross-ratios. -/
theorem probability_difference_bound {p q v : J → ℝ} {g lo hi : ℝ}
    (hp : ∀ j, 0 ≤ p j) (hq : ∀ j, 0 ≤ q j)
    (hps : ∑ j, p j = 1) (hqs : ∑ j, q j = 1) (hg : 1 ≤ g)
    (hcross : ∀ j l, p j*q l ≤ g^2*q j*p l)
    (hv : ∀ j, lo ≤ v j ∧ v j ≤ hi) :
    (∑ j, p j*v j)-(∑ j, q j*v j) ≤ sharpRate g*(hi-lo) := by
  classical
  let s : Finset J := Finset.univ.filter (fun j => q j < p j)
  let d : ℝ := ∑ j ∈ s, (p j-q j)
  have hd : d ≤ sharpRate g := positive_gap_bound hp hq hps hqs hg hcross
  have hwidth : 0 ≤ hi-lo := by
    have hh := hv (Classical.arbitrary J)
    linarith
  have hpos : (∑ j ∈ s, (p j-q j)*(v j-lo)) ≤ d*(hi-lo) := by
    calc
      _ ≤ ∑ j ∈ s, (p j-q j)*(hi-lo) := by
        apply Finset.sum_le_sum
        intro j hj
        have hj' : q j < p j := (Finset.mem_filter.1 hj).2
        exact mul_le_mul_of_nonneg_left (by linarith [(hv j).2]) (by linarith)
      _ = _ := by rw [←Finset.sum_mul]
  have hneg : (∑ j ∈ sᶜ, (p j-q j)*(v j-lo)) ≤ 0 := by
    apply Finset.sum_nonpos
    intro j hj
    have hj' : p j ≤ q j := by
      have hh := Finset.mem_compl.1 hj
      simp only [s,Finset.mem_filter,Finset.mem_univ,true_and,not_lt] at hh
      exact hh
    exact mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.2 hj') (sub_nonneg.2 (hv j).1)
  have hid : (∑ j, (p j-q j)*(v j-lo)) = (∑ j, p j*v j)-(∑ j, q j*v j) := by
    calc
      _ = ∑ j, (p j*v j-q j*v j-(p j-q j)*lo) := by
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ = _ := by
        simp only [Finset.sum_sub_distrib,←Finset.sum_mul,hps,hqs]
        ring
  have hsplit := Finset.sum_add_sum_compl s (fun j => (p j-q j)*(v j-lo))
  rw [hid] at hsplit
  have hscale := mul_le_mul_of_nonneg_right hd hwidth
  linarith

theorem stochastic_difference_bound {A : I → J → ℝ} {v : J → ℝ} {g lo hi : ℝ}
    (hA : ∀ i j, 0 ≤ A i j) (hrow : ∀ i, ∑ j, A i j = 1) (hg : 1 ≤ g)
    (hcross : ∀ i l j h, A i j*A l h ≤ g^2*A l j*A i h)
    (hv : ∀ j, lo ≤ v j ∧ v j ≤ hi) (i l : I) :
    (∑ j, A i j*v j)-(∑ j, A l j*v j) ≤ sharpRate g*(hi-lo) :=
  probability_difference_bound (hA i) (hA l) (hrow i) (hrow l) hg
    (fun j h => hcross i l j h) hv

#print axioms positive_gap_bound
#print axioms stochastic_difference_bound
end
end BDRS.SharpStochastic
