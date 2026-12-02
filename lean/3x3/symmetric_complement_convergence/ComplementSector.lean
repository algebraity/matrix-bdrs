import ComplementResponseBounds
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

namespace BDRS.SymmetricComplement
open Set
noncomputable section
set_option maxHeartbeats 700000
set_option maxRecDepth 8192
set_option exponentiation.threshold 2048

def phi (t : ℝ) : ℝ := t+Real.log (Real.exp t+2)-Real.log (2*Real.exp t+1)
def phiPrime (t : ℝ) : ℝ :=
  1+Real.exp t/(Real.exp t+2)-2*Real.exp t/(2*Real.exp t+1)
def phiSecond (t : ℝ) : ℝ :=
  2*Real.exp t/(Real.exp t+2)^2-2*Real.exp t/(2*Real.exp t+1)^2
def sectorWidth : ℝ := Real.log ((5:ℝ)/2)

lemma phi_eq_log_envelope (t : ℝ) : phi t=Real.log (envelope (Real.exp t)) := by
  have hn : Real.exp t+2≠0 := by positivity
  have hd : 2*Real.exp t+1≠0 := by positivity
  unfold phi envelope
  rw [Real.log_div (mul_ne_zero (ne_of_gt (Real.exp_pos t)) hn) hd,
    Real.log_mul (ne_of_gt (Real.exp_pos t)) hn,Real.log_exp]

lemma phi_hasDerivAt (t : ℝ) : HasDerivAt phi (phiPrime t) t := by
  have he := Real.hasDerivAt_exp t
  have hn : Real.exp t+2≠0 := by positivity
  have hd : 2*Real.exp t+1≠0 := by positivity
  convert ((hasDerivAt_id t).add ((he.add_const 2).log hn)).sub
    (((he.const_mul 2).add_const 1).log hd) using 1 <;> rfl

lemma phiPrime_hasDerivAt (t : ℝ) : HasDerivAt phiPrime (phiSecond t) t := by
  have he := Real.hasDerivAt_exp t
  have hn : Real.exp t+2≠0 := by positivity
  have hd : 2*Real.exp t+1≠0 := by positivity
  convert ((hasDerivAt_const t (1:ℝ)).add (he.div (he.add_const 2) hn)).sub
    ((he.const_mul 2).div ((he.const_mul 2).add_const 1) hd) using 1 <;> try rfl
  dsimp [phiSecond]
  field_simp
  <;> ring

lemma phiSecond_nonneg {t : ℝ} (ht : 0≤t) : 0≤phiSecond t := by
  have hR : 1≤Real.exp t := by simpa using Real.exp_le_exp.mpr ht
  have hn : 0<Real.exp t+2 := by positivity
  have hd : (Real.exp t+2)^2≤(2*Real.exp t+1)^2 := by nlinarith
  have hh := div_le_div_of_nonneg_left (show 0≤2*Real.exp t by positivity)
    (sq_pos_of_pos hn) hd
  exact sub_nonneg.2 hh

lemma phi_convex_nonneg : ConvexOn ℝ (Ici 0) phi := by
  have hd : deriv phi=phiPrime := funext (fun t => (phi_hasDerivAt t).deriv)
  apply convexOn_of_deriv2_nonneg (convex_Ici 0)
  · exact (continuous_iff_continuousAt.2 (fun t => (phi_hasDerivAt t).continuousAt)).continuousOn
  · intro t _
    exact (phi_hasDerivAt t).differentiableAt.differentiableWithinAt
  · rw [hd]
    intro t _
    exact (phiPrime_hasDerivAt t).differentiableAt.differentiableWithinAt
  · intro t ht
    change 0≤deriv (deriv phi) t
    rw [hd,(phiPrime_hasDerivAt t).deriv]
    exact phiSecond_nonneg (interior_subset ht)

lemma phi_zero : phi 0=0 := by norm_num [phi]
lemma lowGap_pos : 0<lowGap := Real.log_pos (by norm_num)
lemma sectorWidth_pos : 0<sectorWidth := Real.log_pos (by norm_num)

lemma sector_endpoint : phi sectorWidth<(11:ℝ)/16*sectorWidth := by
  have hp : (3:ℝ)^16*5^5<2^37 := by norm_num
  have hl := Real.log_lt_log (by positivity : (0:ℝ)<3^16*5^5) hp
  rw [Real.log_mul (by positivity) (by positivity),Real.log_pow,Real.log_pow,
    Real.log_pow] at hl
  norm_num at hl
  have h15 : Real.log ((15:ℝ)/8)=Real.log 3+Real.log 5-3*Real.log 2 := by
    rw [show (15:ℝ)/8=(3*5)/(2^3) by norm_num]
    rw [Real.log_div (by norm_num) (by norm_num),Real.log_mul (by norm_num) (by norm_num),
      Real.log_pow]
    norm_num
  have hL : phi sectorWidth=Real.log ((15:ℝ)/8) := by
    rw [phi_eq_log_envelope]
    unfold sectorWidth
    rw [Real.exp_log (by norm_num : (0:ℝ)<5/2)]
    norm_num [envelope]
  rw [hL,h15]
  unfold sectorWidth
  rw [Real.log_div (by norm_num) (by norm_num)]
  linarith

lemma phi_sector {t : ℝ} (ht : 0≤t) (htL : t≤sectorWidth) :
    phi t≤(11:ℝ)/16*t := by
  have hL := sectorWidth_pos
  have hweight : 0≤1-t/sectorWidth := by
    have hh := (div_le_one hL).2 htL
    linarith
  have hh := phi_convex_nonneg.2 (show (0:ℝ)∈Ici 0 by simp)
    (show sectorWidth∈Ici 0 from hL.le) hweight (div_nonneg ht hL.le)
    (show 1-t/sectorWidth+t/sectorWidth=1 by ring)
  have harg : t/sectorWidth*sectorWidth=t := by
    field_simp [ne_of_gt hL]
  simp only [smul_eq_mul,phi_zero,mul_zero,zero_add] at hh
  rw [harg] at hh
  have hb := mul_le_mul_of_nonneg_left (sector_endpoint.le) (div_nonneg ht hL.le)
  have hfactor : t/sectorWidth*((11:ℝ)/16*sectorWidth)=(11:ℝ)/16*t := by
    field_simp
    <;> ring
  rw [hfactor] at hb
  exact hh.trans hb

lemma bootstrap_log_margin : (396:ℝ)/125*lowGap<sectorWidth := by
  have hnat : (2:ℕ)^917<3^396*5^125 := by decide
  have hp : (2:ℝ)^917<3^396*5^125 := by exact_mod_cast hnat
  have hl := Real.log_lt_log (by positivity : (0:ℝ)<2^917) hp
  rw [Real.log_mul (by positivity) (by positivity),Real.log_pow,Real.log_pow,
    Real.log_pow] at hl
  norm_num at hl
  have h4 : Real.log (4:ℝ)=2*Real.log 2 := by
    calc
      Real.log (4:ℝ)=Real.log ((2:ℝ)^2) := by congr 1; norm_num
      _ =2*Real.log 2 := by rw [Real.log_pow]; norm_num
  unfold lowGap sectorWidth
  rw [Real.log_div (by norm_num) (by norm_num),Real.log_div (by norm_num) (by norm_num),h4]
  linarith

#print axioms phi_sector
#print axioms bootstrap_log_margin
end
end BDRS.SymmetricComplement
