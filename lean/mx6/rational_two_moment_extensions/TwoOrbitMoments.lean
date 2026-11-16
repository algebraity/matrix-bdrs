import OrbitBlocks

namespace BDRS.TwoMomentSix
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def twoDen (E O b : ℝ) : ℝ := (E+b*O)*(b*E+O)
def etaSeed (E O b : ℝ) : ℝ := E*O*(b-1)^2/twoDen E O b
def evenGradient (E O b : ℝ) : ℝ := (1/(E+b*O)+b/(b*E+O))/2
def oddGradient (E O b : ℝ) : ℝ := (b/(E+b*O)+1/(b*E+O))/2

lemma twoDen_pos {E O b : ℝ} (hE : 0 < E) (hO : 0 < O) (hb : 0 < b) :
    0 < twoDen E O b := mul_pos (add_pos hE (mul_pos hb hO)) (add_pos (mul_pos hb hE) hO)

lemma etaSeed_positive {E O b : ℝ} (hE : 0 < E) (hO : 0 < O) (hb : 1 < b) :
    0 < etaSeed E O b :=
  div_pos (mul_pos (mul_pos hE hO) (sq_pos_of_pos (sub_pos.mpr hb)))
    (twoDen_pos hE hO (by linarith))

lemma etaSeed_lt_one {E O b : ℝ} (hE : 0 < E) (hO : 0 < O) (hb : 0 < b) :
    etaSeed E O b < 1 := by
  have hd := twoDen_pos hE hO hb
  have hh : 0 < b*(E+O)^2 := mul_pos hb (sq_pos_of_pos (add_pos hE hO))
  unfold etaSeed
  apply (div_lt_iff₀ hd).2
  dsimp [twoDen] at *
  nlinarith

lemma etaSeed_lt_square {E O b : ℝ} (hE : 0 < E) (hO : 0 < O) (hb : 1 < b) :
    etaSeed E O b < (b-1)^2 := by
  have hb0 : 0 < b := by linarith
  have hd := twoDen_pos hE hO hb0
  have hs : 0 < (b-1)^2 := sq_pos_of_pos (sub_pos.mpr hb)
  have hEO : E*O < twoDen E O b := by
    dsimp [twoDen]
    have hEE : 0 < b*E^2 := mul_pos hb0 (sq_pos_of_pos hE)
    have hOO : 0 < b*O^2 := mul_pos hb0 (sq_pos_of_pos hO)
    have hBO : 0 < b^2*E*O := mul_pos (mul_pos (sq_pos_of_pos hb0) hE) hO
    nlinarith
  unfold etaSeed
  apply (div_lt_iff₀ hd).2
  nlinarith [mul_lt_mul_of_pos_right hEO hs]

/-- Entire period-two gradients depend affinely on one rational moment. -/
theorem even_gradient_affine {E O b : ℝ} (hE : 0 < E) (hO : 0 < O) (hb : 0 < b) :
    evenGradient E O b=1/(E+O)+etaSeed E O b*(1/(2*E)-1/(E+O)) := by
  have he := ne_of_gt hE
  have hs := ne_of_gt (add_pos hE hO)
  have h1 := ne_of_gt (add_pos hE (mul_pos hb hO))
  have h2 := ne_of_gt (add_pos (mul_pos hb hE) hO)
  unfold evenGradient etaSeed twoDen
  field_simp [he,hs,h1,h2]
  <;> ring

theorem odd_gradient_affine {E O b : ℝ} (hE : 0 < E) (hO : 0 < O) (hb : 0 < b) :
    oddGradient E O b=1/(E+O)+etaSeed E O b*(1/(2*O)-1/(E+O)) := by
  have ho := ne_of_gt hO
  have hs := ne_of_gt (add_pos hE hO)
  have h1 := ne_of_gt (add_pos hE (mul_pos hb hO))
  have h2 := ne_of_gt (add_pos (mul_pos hb hE) hO)
  unfold oddGradient etaSeed twoDen
  field_simp [ho,hs,h1,h2]
  <;> ring

/-- Total mass plus one eta moment preserve both parity-gradient coordinates. -/
theorem moment_mixture_identity {L : Type*} [Fintype L]
    {E O H C Hnew Cnew : ℝ} (b w : L → ℝ) {bHigh : ℝ}
    (hE : 0 < E) (hO : 0 < O) (hb : ∀ l, 0 < b l) (hhigh : 0 < bHigh)
    (hmass : Hnew+(∑ l, w l)+Cnew=H+C)
    (hmoment : Hnew*etaSeed E O bHigh+(∑ l, w l*etaSeed E O (b l))=H*etaSeed E O bHigh) :
    (Hnew*evenGradient E O bHigh+(∑ l, w l*evenGradient E O (b l))+Cnew/(E+O)=
      H*evenGradient E O bHigh+C/(E+O)) ∧
    (Hnew*oddGradient E O bHigh+(∑ l, w l*oddGradient E O (b l))+Cnew/(E+O)=
      H*oddGradient E O bHigh+C/(E+O)) := by
  constructor
  · simp_rw [even_gradient_affine hE hO hhigh]
    simp_rw [even_gradient_affine hE hO (hb _)]
    simp only [mul_add,Finset.sum_add_distrib,←Finset.sum_mul,mul_assoc]
    have hsum : (∑ l, w l*(etaSeed E O (b l)*(1/(2*E)-1/(E+O))))=
        (∑ l, w l*etaSeed E O (b l))*(1/(2*E)-1/(E+O)) := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro l _
      ring
    rw [hsum]
    linear_combination (1/(E+O))*hmass+(1/(2*E)-1/(E+O))*hmoment
  · simp_rw [odd_gradient_affine hE hO hhigh]
    simp_rw [odd_gradient_affine hE hO (hb _)]
    simp only [mul_add,Finset.sum_add_distrib,←Finset.sum_mul,mul_assoc]
    have hsum : (∑ l, w l*(etaSeed E O (b l)*(1/(2*O)-1/(E+O))))=
        (∑ l, w l*etaSeed E O (b l))*(1/(2*O)-1/(E+O)) := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro l _
      ring
    rw [hsum]
    linear_combination (1/(E+O))*hmass+(1/(2*O)-1/(E+O))*hmoment

#print axioms even_gradient_affine
#print axioms odd_gradient_affine
#print axioms moment_mixture_identity
end
end BDRS.TwoMomentSix
