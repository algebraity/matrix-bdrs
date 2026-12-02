import TerminalOriginalBasin

namespace BDRS.CalibrationTerminal
open BDRS.Cycle Set Filter Function
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 350000

def baseNumerator (a b : ℝ) : ℝ :=
  120*a^2+564*a*b+888*a+363*b^2+888*b+444
def baseDenominator (a b : ℝ) : ℝ :=
  444*a^2+888*a*b+888*a+363*b^2+564*b+120
def baseRatio (a b : ℝ) : ℝ :=
  (1/(a+(11:ℝ)/2*b+10)+1/(a+b+1)+10/(10*a+(11:ℝ)/2*b+1))/
    (10/(a+(11:ℝ)/2*b+10)+1/(a+b+1)+1/(10*a+(11:ℝ)/2*b+1))
def referenceState (x y : ℝ) : SignedState := ![x,0,y,0]
def baseScalar (x y : ℝ) : ℝ := baseRatio (y/x^2) (2*(y+1)/(x+1)^2)

lemma baseNumerator_pos {a b : ℝ} (ha : 0≤a) (hb : 0≤b) : 0<baseNumerator a b := by
  unfold baseNumerator
  positivity
lemma baseDenominator_pos {a b : ℝ} (ha : 0≤a) (hb : 0≤b) : 0<baseDenominator a b := by
  unfold baseDenominator
  positivity
lemma base_numerator_difference (a b : ℝ) :
    baseNumerator a b-baseDenominator a b=324*(1-a)*(1+a+b) := by
  unfold baseNumerator baseDenominator
  ring
lemma kernel_zero : kernel (fun _ => 0)=base := by
  funext i j
  simp [kernel]

lemma base_ratio_polynomial {a b : ℝ} (ha : 0<a) (hb : 0<b) :
    baseRatio a b=baseNumerator a b/baseDenominator a b := by
  have h0 : 0<a+(11:ℝ)/2*b+10 := by positivity
  have h1 : 0<a+b+1 := by positivity
  have h2 : 0<10*a+(11:ℝ)/2*b+1 := by positivity
  have hsum : 0<10/(a+(11:ℝ)/2*b+10)+1/(a+b+1)+1/(10*a+(11:ℝ)/2*b+1) := by positivity
  unfold baseRatio
  apply (div_eq_div_iff (ne_of_gt hsum) (ne_of_gt (baseDenominator_pos ha.le hb.le))).2
  unfold baseNumerator baseDenominator
  field_simp [ne_of_gt h0,ne_of_gt h1,ne_of_gt h2]
  <;> ring

lemma base_actual_quotient {a b : ℝ} (ha : 0<a) (hb : 0<b) :
    colDen base (fun _ : Col => 1) ![a,b,1] 0/
      colDen base (fun _ : Col => 1) ![a,b,1] 2=baseRatio a b := by
  have h0 : a+(11:ℝ)/2*b+10≠0 := ne_of_gt (by positivity : 0<a+(11:ℝ)/2*b+10)
  have h1 : a+b+1≠0 := ne_of_gt (by positivity : 0<a+b+1)
  have h2 : 10*a+(11:ℝ)/2*b+1≠0 := ne_of_gt (by positivity : 0<10*a+(11:ℝ)/2*b+1)
  have hm : (11:ℝ)/2*a+((11:ℝ)/2*b+11/2)=(11:ℝ)/2*(a+b+1) := by ring
  norm_num [colDen,rowDen,base,Fin.sum_univ_succ]
  rw [hm]
  have hc : (11:ℝ)/2*((11:ℝ)/2*(a+b+1))⁻¹=(a+b+1)⁻¹ := by field_simp
  rw [hc]
  simp only [baseRatio,div_eq_mul_inv,one_mul,add_assoc]

lemma reference_domain {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    signedDomain (referenceState x y) := by
  refine ⟨hx,?_,hy,?_⟩ <;> dsimp [referenceState,middle] <;> positivity
lemma reference_bare {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    bareInput (referenceState x y)=![y/x^2,2*(y+1)/(x+1)^2,1] := by
  have hxp : x+1≠0 := ne_of_gt (by linarith : 0<x+1)
  funext j
  fin_cases j
  · rfl
  · dsimp [bareInput,referenceState,middle]
    field_simp
    <;> ring
  · rfl

/-- Literal signed base response, derived from the SAME finite physical graph. -/
lemma actual_base_scalar {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    (signedStep (fun _ => 0) (referenceState x y)) 0=baseScalar x y := by
  have ha : 0<y/x^2 := div_pos hy (sq_pos_of_pos hx)
  have hb : 0<2*(y+1)/(x+1)^2 := by positivity
  change signedDen (fun _ => 0) (referenceState x y) 0/
    signedDen (fun _ => 0) (referenceState x y) 2=_
  simp_rw [signedDen_eq_actual,kernel_zero,reference_bare hx hy]
  exact base_actual_quotient ha hb

lemma numerator_reciprocal {a b : ℝ} (ha : 0<a) :
    a^2*baseNumerator (1/a) (b/a)=baseDenominator a b := by
  unfold baseNumerator baseDenominator
  field_simp
  <;> ring
lemma denominator_reciprocal {a b : ℝ} (ha : 0<a) :
    a^2*baseDenominator (1/a) (b/a)=baseNumerator a b := by
  unfold baseNumerator baseDenominator
  field_simp
  <;> ring

#print axioms base_ratio_polynomial
#print axioms actual_base_scalar
end
end BDRS.CalibrationTerminal
