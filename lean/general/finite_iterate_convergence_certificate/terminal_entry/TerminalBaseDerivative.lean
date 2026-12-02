import TerminalBasePolynomial

namespace BDRS.CalibrationTerminal
open Set Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 500000

def baseR (a b : ℝ) : ℝ := 444*a^2+726*a*b+363*b^2+564*a+726*b+444
def baseSlope (a b : ℝ) : ℝ := 324*baseR a b/(baseDenominator a b)^2

lemma baseR_pos {a b : ℝ} (ha : 0≤a) (hb : 0≤b) : 0<baseR a b := by
  unfold baseR
  positivity
lemma baseSlope_pos {a b : ℝ} (ha : 0≤a) (hb : 0≤b) : 0<baseSlope a b :=
  div_pos (mul_pos (by norm_num) (baseR_pos ha hb)) (sq_pos_of_pos (baseDenominator_pos ha hb))
lemma base_partial_a_identity (a b : ℝ) :
    (240*a+564*b+888)*baseDenominator a b-
      baseNumerator a b*(888*a+888*b+888)=-324*(b+2)*baseR a b := by
  unfold baseDenominator baseNumerator baseR
  ring
lemma base_partial_b_identity (a b : ℝ) :
    (564*a+726*b+888)*baseDenominator a b-
      baseNumerator a b*(888*a+726*b+564)=324*(a-1)*baseR a b := by
  unfold baseDenominator baseNumerator baseR
  ring

lemma baseRatio_path_hasDerivAt {a b : ℝ → ℝ} {t av bv : ℝ}
    (ha : HasDerivAt a av t) (hb : HasDerivAt b bv t)
    (hat : 0<a t) (hbt : 0<b t) :
    HasDerivAt (fun s => baseRatio (a s) (b s))
      (baseSlope (a t) (b t)*(-(b t+2)*av+(a t-1)*bv)) t := by
  have hn : HasDerivAt (fun s => baseNumerator (a s) (b s))
      ((240*a t+564*b t+888)*av+(564*a t+726*b t+888)*bv) t := by
    convert ((((((ha.pow 2).const_mul 120).add ((ha.mul hb).const_mul 564)).add
      (ha.const_mul 888)).add ((hb.pow 2).const_mul 363)).add (hb.const_mul 888)).add_const 444
      using 1 <;> dsimp [baseNumerator] <;> ring
  have hd : HasDerivAt (fun s => baseDenominator (a s) (b s))
      ((888*a t+888*b t+888)*av+(888*a t+726*b t+564)*bv) t := by
    convert ((((((ha.pow 2).const_mul 444).add ((ha.mul hb).const_mul 888)).add
      (ha.const_mul 888)).add ((hb.pow 2).const_mul 363)).add (hb.const_mul 564)).add_const 120
      using 1 <;> dsimp [baseDenominator] <;> ring
  have hD := baseDenominator_pos hat.le hbt.le
  have hp := hn.div hd (ne_of_gt hD)
  have he : (fun s => baseRatio (a s) (b s)) =ᶠ[𝓝 t]
      (fun s => baseNumerator (a s) (b s)/baseDenominator (a s) (b s)) := by
    have hae := ha.continuousAt.eventually (Ioi_mem_nhds hat)
    have hbe := hb.continuousAt.eventually (Ioi_mem_nhds hbt)
    filter_upwards [hae,hbe] with s hs ht
    exact base_ratio_polynomial hs ht
  apply HasDerivAt.congr_of_eventuallyEq ?_ he
  convert hp using 1
  unfold baseSlope
  rw [div_mul_eq_mul_div]
  apply congrArg (fun z : ℝ => z/(baseDenominator (a t) (b t))^2)
  unfold baseR baseNumerator baseDenominator
  ring

lemma baseScalar_current_hasDerivAt {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    HasDerivAt (fun z => baseScalar z y)
      (baseSlope (y/x^2) (2*(y+1)/(x+1)^2)*
        ((y/x^2)*(2*(y+1)/(x+1)^2)*(2/x-1/((x+1)/2))+
          4*(y/x^2)/x+(2*(y+1)/(x+1)^2)/((x+1)/2))) x := by
  have hxp : x+1≠0 := ne_of_gt (by linarith : 0<x+1)
  have ha : HasDerivAt (fun z : ℝ => y/z^2) (-2*(y/x^2)/x) x := by
    convert (hasDerivAt_const x y).div ((hasDerivAt_id x).pow 2) (ne_of_gt (sq_pos_of_pos hx))
      using 1
    · rfl
    · dsimp
      field_simp
      <;> ring
  have hb : HasDerivAt (fun z : ℝ => 2*(y+1)/(z+1)^2)
      (-(2*(y+1)/(x+1)^2)/((x+1)/2)) x := by
    convert (hasDerivAt_const x (2*(y+1))).div (((hasDerivAt_id x).add_const 1).pow 2)
      (pow_ne_zero 2 hxp) using 1
    · rfl
    · dsimp
      field_simp
      <;> ring
  have hp := baseRatio_path_hasDerivAt ha hb (by positivity) (by positivity)
  convert hp using 1
  · rfl
  · ring

lemma baseScalar_previous_hasDerivAt {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    HasDerivAt (baseScalar x)
      (-baseSlope (y/x^2) (2*(y+1)/(x+1)^2)*
        (1/(2*((x+1)/2)^2*x^2)+2/x^2+1/(2*((x+1)/2)^2))) y := by
  have hxp : x+1≠0 := ne_of_gt (by linarith : 0<x+1)
  have ha : HasDerivAt (fun z : ℝ => z/x^2) (1/x^2) y := (hasDerivAt_id y).div_const _
  have hb : HasDerivAt (fun z : ℝ => 2*(z+1)/(x+1)^2) (1/(2*((x+1)/2)^2)) y := by
    convert (((hasDerivAt_id y).add_const 1).const_mul 2).div_const ((x+1)^2)
      using 1
    · rfl
    · field_simp
      <;> ring
  have hp := baseRatio_path_hasDerivAt ha hb (by positivity) (by positivity)
  convert hp using 1
  · rfl
  · field_simp
    <;> ring

#print axioms baseRatio_path_hasDerivAt
#print axioms baseScalar_current_hasDerivAt
#print axioms baseScalar_previous_hasDerivAt
end
end BDRS.CalibrationTerminal
