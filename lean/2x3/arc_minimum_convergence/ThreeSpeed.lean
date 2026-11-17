import ThreeMasses

namespace BDRS.ArcMinimum
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace ThreeSupport
variable {P : GlobalArc.Model J} (T : ThreeSupport P)

lemma middleCell_derivative (w : ℝ) :
    HasDerivAt T.middleCell
      (T.middle*(1-T.middle)*Real.exp w/(T.middleDen w)^2) w := by
  have hn:=(Real.hasDerivAt_exp w).const_mul T.middle
  have hd:=(((Real.hasDerivAt_exp w).sub_const 1).const_mul T.middle).const_add 1
  convert hn.div hd (ne_of_gt (T.middleDen_pos w)) using 1
  · rfl
  · dsimp [middleDen]
    ring

lemma middleCell_strictMono : StrictMono T.middleCell := by
  apply strictMono_of_hasDerivAt_pos T.middleCell_derivative
  intro w
  exact div_pos (mul_pos (mul_pos T.middle_pos (sub_pos.2 T.middle_lt_one)) (Real.exp_pos w))
    (sq_pos_of_pos (T.middleDen_pos w))

lemma middleCell_anchor : T.middleCell T.anchorW=T.mass 2/(T.mass 0+T.mass 2) := by
  have harg : 0<T.mass 2*(1-T.middle)/(T.mass 0*T.middle) :=
    div_pos (mul_pos (T.mass_pos 2) (sub_pos.2 T.middle_lt_one))
      (mul_pos (T.mass_pos 0) T.middle_pos)
  have hn : T.middle*(T.mass 2*(1-T.middle)/(T.mass 0*T.middle))=
      T.mass 2*(1-T.middle)/T.mass 0 := by
    field_simp [ne_of_gt (T.mass_pos 0),ne_of_gt T.middle_pos]
    <;>ring
  have hd : 1+T.middle*(T.mass 2*(1-T.middle)/(T.mass 0*T.middle)-1)=
      (1-T.middle)*(T.mass 0+T.mass 2)/T.mass 0 := by
    field_simp [ne_of_gt (T.mass_pos 0),ne_of_gt T.middle_pos]
    <;>ring
  unfold middleCell middleDen anchorW
  rw [Real.exp_log harg]
  rw [hn,hd]
  field_simp [ne_of_gt (T.mass_pos 0),ne_of_gt (sub_pos.2 T.middle_lt_one),
    ne_of_gt (add_pos (T.mass_pos 0) (T.mass_pos 2))]
  <;>ring

end ThreeSupport

/-- An increasing map with slope at most one and a fixed point does not cross it. -/
theorem map_toward_fixed {S dS : ℝ → ℝ} {z : ℝ}
    (hd : ∀ w,HasDerivAt S (dS w) w)
    (h0 : ∀ w,0≤dS w) (h1 : ∀ w,dS w≤1) (hfix : S z=z) (w : ℝ) :
    (w≤z → w≤S w ∧ S w≤z) ∧ (z≤w → z≤S w ∧ S w≤w) := by
  have hm:=monotone_of_hasDerivAt_nonneg hd h0
  have hTD : ∀ w,HasDerivAt (fun w=>S w-w) (dS w-1) w := by
    intro w
    exact (hd w).sub (hasDerivAt_id w)
  have ha:=antitone_of_hasDerivAt_nonpos hTD (fun w=>sub_nonpos.2 (h1 w))
  constructor
  · intro hw
    have hleft:=ha hw
    have hright:=hm hw
    simp only [hfix] at hleft hright
    exact ⟨by linarith,hright⟩
  · intro hw
    have hleft:=hm hw
    have hright:=ha hw
    simp only [hfix] at hleft hright
    exact ⟨hleft,by linarith⟩

namespace ThreeSupport
variable {P : GlobalArc.Model J} (T : ThreeSupport P)

theorem actual_variance_transport {S dS : ℝ → ℝ}
    (hd : ∀ w,HasDerivAt S (dS w) w)
    (h0 : ∀ w,0≤dS w) (h1 : ∀ w,dS w≤1)
    (hfix : S T.anchorW=T.anchorW) (w : ℝ) :
    P.varianceW (S w)≤P.varianceW w := by
  let p0:=T.mass 2/(T.mass 0+T.mass 2)
  have hbetween:=map_toward_fixed hd h0 h1 hfix w
  have hp0 : T.middleCell T.anchorW=p0 := T.middleCell_anchor
  have hm:=T.middleCell_strictMono.monotone
  have hsq : (T.middleCell (S w)-p0)^2≤(T.middleCell w-p0)^2 := by
    rcases le_total w T.anchorW with hw | hw
    · have hpos:=hbetween.1 hw
      have hleft:=hm hpos.1
      have hright:=hm hpos.2
      rw [hp0] at hright
      have hprod:=mul_nonneg (sub_nonneg.2 hleft)
        (show 0≤2*p0-T.middleCell (S w)-T.middleCell w by linarith)
      nlinarith
    · have hpos:=hbetween.2 hw
      have hleft:=hm hpos.1
      have hright:=hm hpos.2
      rw [hp0] at hleft
      have hprod:=mul_nonneg (sub_nonneg.2 hright)
        (show 0≤T.middleCell w+T.middleCell (S w)-2*p0 by linarith)
      nlinarith
  rw [T.actual_centered_variance (S w),T.actual_centered_variance w]
  have hh:=mul_le_mul_of_nonneg_left hsq
    (mul_nonneg (T.mass_pos 1).le (add_nonneg (T.mass_pos 0).le (T.mass_pos 2).le))
  dsimp [p0] at hh
  linarith

theorem actual_speed_transport {S dS : ℝ → ℝ}
    (hd : ∀ w,HasDerivAt S (dS w) w)
    (h0 : ∀ w,0≤dS w) (h1 : ∀ w,dS w≤1)
    (hfix : S T.anchorW=T.anchorW) (w : ℝ) :
    P.speed (S w)≤P.speed w :=
  Real.sqrt_le_sqrt (T.actual_variance_transport hd h0 h1 hfix w)

#print axioms middleCell_anchor
#print axioms actual_variance_transport
#print axioms actual_speed_transport
end ThreeSupport
end
end BDRS.ArcMinimum
