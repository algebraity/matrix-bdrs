import FeasibleLogistic

namespace BDRS.BalancedForce
noncomputable section
set_option maxHeartbeats 0

def inverseGSlope (a H G : ℝ) : ℝ := inverseSlope a H G*
  ((1-2*logistic G)+inverseSlope a H G*(1-2*logistic (secondLogit a H G)))
def stationaryGSlope (a H G : ℝ) : ℝ :=
  (1+inverseSlope a H G)^2-separation a H G*inverseGSlope a H G
def stationaryHSlope (a H G : ℝ) : ℝ :=
  1-secondHSlope a H G*(1+inverseSlope a H G)+
    separation a H G*inverseSlope a H G*(1-2*logistic (secondLogit a H G))*secondHSlope a H G

lemma separation_G_derivative {a H G : ℝ} (ha1 : a<1) (hf : Feasible a H G) :
    HasDerivAt (separation a H) (-inverseSlope a H G-1) G := by
  exact (second_G_derivative ha1 hf).sub (hasDerivAt_id G)

lemma separation_H_derivative {a H G : ℝ} (ha1 : a<1) (hf : Feasible a H G) :
    HasDerivAt (fun h=>separation a h G) (secondHSlope a H G) H := by
  exact (second_H_derivative ha1 hf).sub_const G

lemma stationary_G_derivative {a H G : ℝ} (ha1 : a<1) (hf : Feasible a H G) :
    HasDerivAt (stationary a H) (stationaryGSlope a H G) G := by
  have hh:=(hasDerivAt_const G H).sub
    ((separation_G_derivative ha1 hf).mul ((inverseSlope_G_derivative ha1 hf).const_add 1))
  convert hh using 1
  · rfl
  · unfold stationaryGSlope inverseGSlope
    ring

lemma stationary_H_derivative {a H G : ℝ} (ha1 : a<1) (hf : Feasible a H G) :
    HasDerivAt (fun h=>stationary a h G) (stationaryHSlope a H G) H := by
  have hh:=(hasDerivAt_id H).sub
    ((separation_H_derivative ha1 hf).mul ((inverseSlope_H_derivative ha1 hf).const_add 1))
  convert hh using 1
  · rfl
  · unfold stationaryHSlope
    ring

lemma budget_G_derivative {a H G : ℝ} (ha1 : a<1) (hf : Feasible a H G) :
    HasDerivAt (budget a H) (2*stationary a H G) G := by
  have hh:=(((separation_G_derivative ha1 hf).pow 2).add
    (((hasDerivAt_id G).const_mul 2).mul_const H)).sub_const (H^2)
  convert hh using 1
  · rfl
  · unfold stationary
    ring

lemma budget_H_derivative {a H G : ℝ} (ha1 : a<1) (hf : Feasible a H G) :
    HasDerivAt (fun h=>budget a h G)
      (2*separation a H G*secondHSlope a H G+2*G-2*H) H := by
  have hh:=(((separation_H_derivative ha1 hf).pow 2).add
    ((hasDerivAt_id H).const_mul (2*G))).sub ((hasDerivAt_id H).pow 2)
  convert hh using 1
  · rfl
  · simp only [id_eq]
    ring

lemma inverseGSlope_neg {a H G : ℝ} (ha : 0<a) (ha1 : a<1)
    (hG : 0<G) (hY : 0<secondLogit a H G) : inverseGSlope a H G<0 := by
  have hk:=inverseSlope_pos ha ha1 H G
  have hg:=logistic_strictMono hG
  have hy:=logistic_strictMono hY
  rw [logistic_half] at hg hy
  unfold inverseGSlope
  apply mul_neg_of_pos_of_neg hk
  have h1 : 1-2*logistic G<0 := by linarith
  have h2 : 1-2*logistic (secondLogit a H G)<0 := by linarith
  exact add_neg h1 (mul_neg_of_pos_of_neg hk h2)

lemma stationaryGSlope_pos {a H G : ℝ} (ha : 0<a) (ha1 : a<1)
    (hf : Feasible a H G) (hG : 0<G) (hGH : G<H) : 0<stationaryGSlope a H G := by
  have hy:=second_gt_H ha ha1 hf hGH
  have hk:=inverseSlope_pos ha ha1 H G
  have hd : 0<separation a H G := by unfold separation;linarith
  have hkg:=inverseGSlope_neg ha ha1 hG (by linarith)
  have hmul:=mul_neg_of_pos_of_neg hd hkg
  unfold stationaryGSlope
  nlinarith [sq_pos_of_pos (show 0<1+inverseSlope a H G by linarith)]

lemma stationary_self {a : ℝ} (ha1 : a<1) (H : ℝ) : stationary a H H=H := by
  unfold stationary separation
  rw [second_self ha1]
  ring

lemma budget_self {a : ℝ} (ha1 : a<1) (H : ℝ) : budget a H H=H^2 := by
  unfold budget separation
  rw [second_self ha1]
  ring

lemma stationary_exterior_left {a H G : ℝ} (ha : 0<a) (ha1 : a<1)
    (hH : 0<H) (hf : Feasible a H G) (hG : G≤0) : stationary a H G<0 := by
  have hy:=second_gt_H ha ha1 hf (by linarith)
  have hk:=inverseSlope_pos ha ha1 H G
  have hd : H<separation a H G := by unfold separation;linarith
  have hpos:=mul_pos (lt_trans hH hd) hk
  unfold stationary
  nlinarith

lemma stationary_exterior_right {a H G : ℝ} (ha : 0<a) (ha1 : a<1)
    (hH : 0<H) (hf : Feasible a H G) (hG : H≤G) : 0<stationary a H G := by
  have hy:=second_le_H ha ha1 hf hG
  have hk:=inverseSlope_pos ha ha1 H G
  have hd : separation a H G≤0 := by unfold separation;linarith
  have hmul:=mul_nonpos_of_nonpos_of_nonneg hd
    (show 0≤1+inverseSlope a H G by linarith)
  unfold stationary
  linarith

lemma stationary_strict {a H x y : ℝ} (ha : 0<a) (ha1 : a<1)
    (hx : Feasible a H x) (hy : Feasible a H y)
    (h0 : 0<x) (h1 : y<H) (hxy : x<y) : stationary a H x<stationary a H y := by
  have hf : ∀ z∈Set.Icc x y,Feasible a H z :=
    fun z hz=>feasible_between ha ha1 hx hy hz.1 hz.2
  have hm : StrictMonoOn (stationary a H) (Set.Icc x y) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc x y)
    · intro z hz
      exact (stationary_G_derivative ha1 (hf z hz)).continuousAt.continuousWithinAt
    · intro z hz
      have hz' : z∈Set.Ioo x y := by simpa using hz
      have hzc : z∈Set.Icc x y := ⟨hz'.1.le,hz'.2.le⟩
      rw [(stationary_G_derivative ha1 (hf z hzc)).deriv]
      exact stationaryGSlope_pos ha ha1 (hf z hzc)
        (by linarith [hz'.1]) (by linarith [hz'.2])
  exact hm ⟨le_rfl,hxy.le⟩ ⟨hxy.le,le_rfl⟩ hxy

#print axioms stationary_G_derivative
#print axioms stationary_H_derivative
#print axioms budget_G_derivative
#print axioms budget_H_derivative
#print axioms stationaryGSlope_pos
#print axioms stationary_strict
end
end BDRS.BalancedForce
