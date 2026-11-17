import ArcCoordinates
import ArcPhysicalCovariance

namespace BDRS.GlobalArc
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

lemma tiltNormalizer_self {x : ℝ} (hx : -1<x) : P.tiltNormalizer x x x=1 := by
  rw [P.tiltNormalizer_matched hx hx hx (P.rawMean_self hx).symm,
    P.N_affine,←P.H_eq_A_add_tB hx]
  exact div_self (ne_of_gt (P.H_pos hx))

lemma matched_covariance_bound {x y : ℝ} (hx : -1<x) (hy : -1<y) :
    P.G x/(P.tiltNormalizer x y (P.matched x y))^2≤
      Real.sqrt (P.G (P.matched x y))*Real.sqrt (P.G y) := by
  by_cases he : y=x
  · subst y
    rw [P.matched_self hx,P.tiltNormalizer_self hx]
    simp only [one_pow,div_one]
    rw [Real.mul_self_sqrt (P.G_pos hx).le]
  · exact P.actual_covariance_bound hx hy (P.matched_domain x y) (P.matched_match hx hy) he

/-- The globally derived derivative bound of the actual matched arc reflection. -/
theorem reflection_lag_bounds (q r : ℝ) :
    -1≤deriv (P.reflection q) r ∧ deriv (P.reflection q) r<0 := by
  rw [(P.reflection_lag_derivative q r).deriv]
  let x:=P.arcPoint q
  let y:=P.arcPoint r
  let R:=P.matched x y
  let D:=P.tiltNormalizer x y R
  have hx : -1<x :=P.arcPoint_domain q
  have hy : -1<y :=P.arcPoint_domain r
  have hR : -1<R :=P.matched_domain x y
  have hD : 0<D :=P.tiltNormalizer_pos hx hy hR
  have hxG:=P.G_pos hx
  have hsR:=Real.sqrt_pos.2 (P.G_pos hR)
  have hsy:=Real.sqrt_pos.2 (P.G_pos hy)
  have hden : 0<D^2*Real.sqrt (P.G R)*Real.sqrt (P.G y) :=
    mul_pos (mul_pos (sq_pos_of_pos hD) hsR) hsy
  have hb:=P.matched_covariance_bound hx hy
  have hmul : P.G x≤D^2*Real.sqrt (P.G R)*Real.sqrt (P.G y) := by
    have hh:=(div_le_iff₀ (sq_pos_of_pos hD)).1 hb
    nlinarith
  change -1≤-P.G x/(D^2*Real.sqrt (P.G R)*Real.sqrt (P.G y)) ∧
    -P.G x/(D^2*Real.sqrt (P.G R)*Real.sqrt (P.G y))<0
  constructor
  · exact (le_div_iff₀ hden).2 (by nlinarith)
  · exact div_neg_of_neg_of_pos (neg_neg_of_pos hxG) hden

lemma reflection_strictAnti (q : ℝ) : StrictAnti (P.reflection q) :=
  strictAnti_of_deriv_neg (fun r=>(P.reflection_lag_bounds q r).2)

lemma reflection_plus_lag_monotone (q : ℝ) :
    Monotone (fun r=>P.reflection q r+r) := by
  have hd : ∀ r,HasDerivAt (fun r=>P.reflection q r+r)
      (deriv (P.reflection q) r+1) r := by
    intro r
    convert (P.reflection_lag_derivative q r).add (hasDerivAt_id r) using 1
    · rfl
    · rw [(P.reflection_lag_derivative q r).deriv]
  exact monotone_of_hasDerivAt_nonneg hd
    (fun r=>show 0≤deriv (P.reflection q) r+1 from
      by linarith [(P.reflection_lag_bounds q r).1])

/-- Full real-line finite-velocity damping, with no independent map hypothesis. -/
theorem reflection_damped (q r : ℝ) :
    ∃ theta : ℝ,0≤theta ∧ theta≤1 ∧ P.reflection q r=q+theta*(q-r) := by
  by_cases he : r=q
  · subst r
    exact ⟨1,by norm_num,by norm_num,by simp⟩
  let theta:=(P.reflection q r-q)/(q-r)
  have hfactor : P.reflection q r=q+theta*(q-r) := by
    dsimp [theta]
    field_simp [sub_ne_zero.2 (Ne.symm he)]
    <;>ring
  rcases lt_or_gt_of_ne he with hr | hr
  · have hd : 0<q-r :=sub_pos.2 hr
    have hleft : q≤P.reflection q r := by
      have hh:=(P.reflection_strictAnti q).antitone hr.le
      simpa only [P.reflection_self] using hh
    have hright : P.reflection q r+r≤2*q := by
      have hh:=P.reflection_plus_lag_monotone q hr.le
      simpa only [P.reflection_self,two_mul] using hh
    refine ⟨theta,div_nonneg (sub_nonneg.2 hleft) hd.le,?_,hfactor⟩
    exact (div_le_one hd).2 (by linarith)
  · have hd : q-r<0 :=sub_neg.2 hr
    have hleft : P.reflection q r≤q := by
      have hh:=(P.reflection_strictAnti q).antitone hr.le
      simpa only [P.reflection_self] using hh
    have hright : 2*q≤P.reflection q r+r := by
      have hh:=P.reflection_plus_lag_monotone q hr.le
      simpa only [P.reflection_self,two_mul] using hh
    refine ⟨theta,div_nonneg_of_nonpos (sub_nonpos.2 hleft) hd.le,?_,hfactor⟩
    exact (div_le_iff_of_neg hd).2 (by linarith)

#print axioms reflection_lag_bounds
#print axioms reflection_damped
end Model
end
end BDRS.GlobalArc
