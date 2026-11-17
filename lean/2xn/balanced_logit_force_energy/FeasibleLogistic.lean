import LogisticBasics

namespace BDRS.BalancedForce
noncomputable section
set_option maxHeartbeats 0

def secondProbability (a H G : ℝ) : ℝ :=
  (logistic H-a*logistic G)/(1-a)
def Feasible (a H G : ℝ) : Prop :=
  0<secondProbability a H G ∧ secondProbability a H G<1
def secondLogit (a H G : ℝ) : ℝ := logit (secondProbability a H G)
def separation (a H G : ℝ) : ℝ := secondLogit a H G-G
def inverseSlope (a H G : ℝ) : ℝ :=
  a*logisticSlope G/((1-a)*logisticSlope (secondLogit a H G))
def secondHSlope (a H G : ℝ) : ℝ :=
  logisticSlope H/((1-a)*logisticSlope (secondLogit a H G))
def budget (a H G : ℝ) : ℝ := (separation a H G)^2+2*G*H-H^2
def stationary (a H G : ℝ) : ℝ := H-separation a H G*(1+inverseSlope a H G)

lemma second_logistic {a H G : ℝ} (hf : Feasible a H G) :
    logistic (secondLogit a H G)=secondProbability a H G :=
  logistic_logit hf.1 hf.2

lemma second_slope {a H G : ℝ} (hf : Feasible a H G) :
    logisticSlope (secondLogit a H G)=
      secondProbability a H G*(1-secondProbability a H G) := by
  unfold logisticSlope
  rw [second_logistic hf]

lemma mixture_identity {a H G : ℝ} (ha1 : a<1) (hf : Feasible a H G) :
    a*logistic G+(1-a)*logistic (secondLogit a H G)=logistic H := by
  rw [second_logistic hf]
  unfold secondProbability
  field_simp [ne_of_gt (sub_pos.2 ha1)]
  <;>ring

lemma feasible_self {a : ℝ} (ha1 : a<1) (H : ℝ) : Feasible a H H := by
  have he : secondProbability a H H=logistic H := by
    unfold secondProbability
    field_simp [ne_of_gt (sub_pos.2 ha1)]
    <;>ring
  unfold Feasible
  rw [he]
  exact logistic_bounds H

lemma second_self {a : ℝ} (ha1 : a<1) (H : ℝ) : secondLogit a H H=H := by
  have he : secondProbability a H H=logistic H := by
    unfold secondProbability
    field_simp [ne_of_gt (sub_pos.2 ha1)]
    <;>ring
  unfold secondLogit
  rw [he,logit_logistic]

lemma secondProbability_antitone {a : ℝ} (ha : 0<a) (ha1 : a<1) (H : ℝ) :
    Antitone (secondProbability a H) := by
  intro x y hxy
  have hh:=logistic_strictMono.monotone hxy
  unfold secondProbability
  apply (div_le_div_iff_of_pos_right (sub_pos.2 ha1)).2
  nlinarith

lemma feasible_between {a H x y z : ℝ} (ha : 0<a) (ha1 : a<1)
    (hx : Feasible a H x) (hz : Feasible a H z) (hxy : x≤y) (hyz : y≤z) :
    Feasible a H y := by
  have hlo:=secondProbability_antitone ha ha1 H hyz
  have hhi:=secondProbability_antitone ha ha1 H hxy
  exact ⟨lt_of_lt_of_le hz.1 hlo,lt_of_le_of_lt hhi hx.2⟩

lemma second_gt_H {a H G : ℝ} (ha : 0<a) (ha1 : a<1)
    (hf : Feasible a H G) (hGH : G<H) : H<secondLogit a H G := by
  have hm:=mixture_identity ha1 hf
  have hh:=logistic_strictMono hGH
  have he : logistic H<logistic (secondLogit a H G) := by nlinarith
  exact logistic_strictMono.lt_iff_lt.mp he

lemma second_le_H {a H G : ℝ} (ha : 0<a) (ha1 : a<1)
    (hf : Feasible a H G) (hHG : H≤G) : secondLogit a H G≤H := by
  have hm:=mixture_identity ha1 hf
  have hh:=logistic_strictMono.monotone hHG
  have he : logistic (secondLogit a H G)≤logistic H := by nlinarith
  exact logistic_strictMono.le_iff_le.mp he

lemma inverseSlope_pos {a : ℝ} (ha : 0<a) (ha1 : a<1) (H G : ℝ) :
    0 < inverseSlope a H G :=
  div_pos (mul_pos ha (logisticSlope_pos G))
    (mul_pos (sub_pos.2 ha1) (logisticSlope_pos _))

lemma second_G_derivative {a H G : ℝ} (ha1 : a<1) (hf : Feasible a H G) :
    HasDerivAt (secondLogit a H) (-inverseSlope a H G) G := by
  have hp:=(((hasDerivAt_const G (logistic H)).sub
    ((logistic_derivative G).const_mul a)).div_const (1-a))
  have hh:=(logit_derivative hf.1 hf.2).comp G hp
  convert hh using 1
  · rfl
  · unfold inverseSlope
    rw [second_slope hf]
    field_simp [ne_of_gt (sub_pos.2 ha1),ne_of_gt hf.1,
      ne_of_gt (sub_pos.2 hf.2)]
    <;>ring

lemma second_H_derivative {a H G : ℝ} (ha1 : a<1) (hf : Feasible a H G) :
    HasDerivAt (fun h=>secondLogit a h G) (secondHSlope a H G) H := by
  have hp:=((logistic_derivative H).sub_const (a*logistic G)).div_const (1-a)
  have hh:=(logit_derivative hf.1 hf.2).comp H hp
  convert hh using 1
  · rfl
  · unfold secondHSlope
    rw [second_slope hf]
    field_simp [ne_of_gt (sub_pos.2 ha1),ne_of_gt hf.1,
      ne_of_gt (sub_pos.2 hf.2)]
    <;>ring

lemma inverseSlope_G_derivative {a H G : ℝ} (ha1 : a<1) (hf : Feasible a H G) :
    HasDerivAt (inverseSlope a H)
      (inverseSlope a H G*((1-2*logistic G)+
        inverseSlope a H G*(1-2*logistic (secondLogit a H G)))) G := by
  have hd:=(logisticSlope_derivative (secondLogit a H G)).comp G
    (second_G_derivative ha1 hf)
  have hh:=((logisticSlope_derivative G).const_mul a).div
    (hd.const_mul (1-a))
      (mul_ne_zero (ne_of_gt (sub_pos.2 ha1)) (ne_of_gt (logisticSlope_pos _)))
  convert hh using 1
  · rfl
  · simp only [Function.comp_apply]
    unfold inverseSlope
    field_simp [ne_of_gt (sub_pos.2 ha1),ne_of_gt (logisticSlope_pos (secondLogit a H G))]
    <;>ring

lemma inverseSlope_H_derivative {a H G : ℝ} (ha1 : a<1) (hf : Feasible a H G) :
    HasDerivAt (fun h=>inverseSlope a h G)
      (-inverseSlope a H G*(1-2*logistic (secondLogit a H G))*secondHSlope a H G) H := by
  have hd:=(logisticSlope_derivative (secondLogit a H G)).comp H
    (second_H_derivative ha1 hf)
  have hh:=(hasDerivAt_const H (a*logisticSlope G)).div
    (hd.const_mul (1-a))
      (mul_ne_zero (ne_of_gt (sub_pos.2 ha1)) (ne_of_gt (logisticSlope_pos _)))
  convert hh using 1
  · rfl
  · simp only [Function.comp_apply]
    unfold inverseSlope
    field_simp [ne_of_gt (sub_pos.2 ha1),ne_of_gt (logisticSlope_pos (secondLogit a H G))]
    <;>ring

#print axioms mixture_identity
#print axioms feasible_between
#print axioms second_G_derivative
#print axioms second_H_derivative
#print axioms inverseSlope_G_derivative
#print axioms inverseSlope_H_derivative
end
end BDRS.BalancedForce
