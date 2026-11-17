import PhysicalEnvelope
import PhysicalMixture
import TwoRowDiagonal

namespace BDRS.BalancedForce
open BDRS.TwoRow BDRS.TwoRow.Bernoulli
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [Nonempty I]

def pairEnergy (k c : I → ℝ) (star t u : ℝ) : ℝ := potential k c star t+(t-u)^2/2

lemma potential_nonneg {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) {star : ℝ} (hstar : force k c star=0) (t : ℝ) :
    0≤potential k c star t := by
  have hm:=(force_strictMono hk hc hcs).monotone
  rcases le_total star t with ht|ht
  · apply intervalIntegral.integral_nonneg ht
    intro r hr
    have hh:=hm hr.1
    rw [hstar] at hh
    exact hh
  · have hi : 0≤∫ r in t..star,-force k c r := by
      apply intervalIntegral.integral_nonneg ht
      intro r hr
      have hh:=hm hr.2
      rw [hstar] at hh
      linarith
    rw [intervalIntegral.integral_neg] at hi
    unfold potential
    rw [intervalIntegral.integral_symm]
    exact hi

lemma pairEnergy_nonneg {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) {star : ℝ} (hstar : force k c star=0) (t u : ℝ) :
    0≤pairEnergy k c star t u := by
  unfold pairEnergy
  nlinarith [potential_nonneg hk hc hcs hstar t,sq_nonneg (t-u)]

lemma logOutput_diagonal {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (t : ℝ) : logOutput k c t t=t-force k c t := by
  simpa only [logOutput,diagonalLog,force,Real.log_one,add_zero] using
    (diagonalLog_identity (t:=t) hk hc hcs (by norm_num : (0:ℝ)<1))

lemma exists_force_zero {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) :
    ∃ star,force k c star=0 := by
  obtain ⟨s,hs,hfix,_,_⟩:=scalarMap_diagonal_squeeze hk hc (by norm_num : (0:ℝ)<1)
  have hh:=diagonalLog_identity (t:=Real.log s) hk hc hcs (by norm_num : (0:ℝ)<1)
  have he : diagonalLog k c 1 (Real.log s)=Real.log s :=by
    unfold diagonalLog
    rw [Real.exp_log hs,hfix]
  rw [he,Real.log_one,add_zero] at hh
  refine ⟨Real.log s,?_⟩
  unfold force
  linarith

theorem pairEnergy_strict {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hne : ∃ i j,k i≠k j) {star : ℝ}
    (hstar : force k c star=0) {t u : ℝ} (hpair : (t,u)≠(star,star)) :
    pairEnergy k c star (logOutput k c t u) t<pairEnergy k c star t u := by
  let d:=displacement k c t u
  by_cases hd : d=0
  · have hout : logOutput k c t u=t :=by dsimp [d,displacement] at hd;linarith
    have hv : t-u≠0 := by
      intro he
      have htu : u=t :=by linarith
      have hdiag:=logOutput_diagonal hk hc hcs t
      rw [htu] at hout
      rw [hout] at hdiag
      have hf : force k c t=0 :=by linarith
      have ht : t=star :=(force_strictMono hk hc hcs).injective (hf.trans hstar.symm)
      apply hpair
      simp [htu,ht]
    unfold pairEnergy
    rw [hout]
    nlinarith [sq_pos_of_ne_zero hv]
  · have henvelope:=potential_increment_bound hk hc hcs hne star t d
    have hbudget:=actual_displacement_budget_strict hk hc hcs hne t u hd
    have htd : t+d=logOutput k c t u :=by dsimp [d,displacement];ring
    rw [htd] at henvelope
    change force k c t*d+J (forceSlope k c t) |d|+(d^2-(t-u)^2)/2<0 at hbudget
    unfold pairEnergy
    have hdiff : logOutput k c t u-t=d :=rfl
    rw [hdiff]
    linarith

theorem pairEnergy_nonincrease {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hne : ∃ i j,k i≠k j) {star : ℝ}
    (hstar : force k c star=0) (t u : ℝ) :
    pairEnergy k c star (logOutput k c t u) t≤pairEnergy k c star t u := by
  by_cases hp : (t,u)=(star,star)
  · have ht : t=star :=congrArg Prod.fst hp
    have hu : u=star :=congrArg Prod.snd hp
    rw [ht,hu,logOutput_diagonal hk hc hcs star,hstar,sub_zero]
  · exact (pairEnergy_strict hk hc hcs hne hstar hp).le

#print axioms potential_nonneg
#print axioms pairEnergy_strict
#print axioms pairEnergy_nonincrease
end
end BDRS.BalancedForce
