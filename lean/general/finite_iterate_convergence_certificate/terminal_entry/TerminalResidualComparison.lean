import TerminalPositiveComparison
import TerminalBaseMonotonicity

namespace BDRS.CalibrationTerminal
open BDRS.Cycle Set
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 500000

def controlledBox (U delta : ℝ) : Set SignedState :=
  {p | p 0∈Icc (1/U) U ∧ p 1∈Icc (-delta) delta ∧
    p 2∈Icc (1/U) U ∧ p 3∈Icc (-delta) delta}
def residualBeta (delta : ℝ) : ℝ := (1+2*delta)/(1-2*delta)^2
def relativeChi (delta : ℝ) : ℝ := (1+delta)^2*(residualBeta delta)^2

lemma residualBeta_one {delta : ℝ} (h0 : 0≤delta) (hhalf : delta<(1:ℝ)/2) :
    1≤residualBeta delta := by
  unfold residualBeta
  apply (le_div_iff₀ (sq_pos_of_pos (by linarith : 0<1-2*delta))).2
  nlinarith [mul_nonneg h0 (show 0≤(1:ℝ)/2-delta by linarith)]

lemma residual_middle_bounds {x e delta : ℝ} (hx : (1:ℝ)/10≤x)
    (hd : 0≤delta) (he : e∈Icc (-delta) delta) :
    (1-2*delta)*((x+1)/2)≤middle x e ∧
      middle x e≤(1+2*delta)*((x+1)/2) := by
  unfold middle
  constructor <;> nlinarith [he.1,he.2,mul_nonneg hd (show 0≤x by linarith)]

lemma positive_square_relative {s s0 t t0 l h : ℝ}
    (hs : 0<s) (hs0 : 0<s0) (ht : 0<t) (ht0 : 0<t0)
    (hl : 0<l) (hh : 0<h) (hprod : h*l≤1)
    (hss : l*s0≤s ∧ s≤h*s0) (htt : l*t0≤t ∧ t≤h*t0) :
    t/s^2≤(h/l^2)*(t0/s0^2) ∧ t0/s0^2≤(h/l^2)*(t/s^2) := by
  have hslo : (l*s0)^2≤s^2 := by
    nlinarith [mul_nonneg (sub_nonneg.2 hss.1) (show 0≤s+l*s0 by positivity)]
  have hshi : s^2≤(h*s0)^2 := by
    nlinarith [mul_nonneg (sub_nonneg.2 hss.2) (show 0≤h*s0+s by positivity)]
  constructor
  · have hp := div_le_div₀ (by positivity : 0≤h*t0) htt.2
      (sq_pos_of_pos (mul_pos hl hs0)) hslo
    convert hp using 1 <;> field_simp <;> ring
  · have htlo : t0≤t/l := (le_div_iff₀ hl).2 (by nlinarith [htt.1])
    have hsdiv : s^2/h^2≤s0^2 := (div_le_iff₀ (sq_pos_of_pos hh)).2 (by nlinarith [hshi])
    have hp := div_le_div₀ (by positivity : 0≤t/l) htlo (by positivity : 0<s^2/h^2) hsdiv
    have hf : h^2/l≤h/l^2 := by
      apply (div_le_div_iff₀ hl (sq_pos_of_pos hl)).2
      nlinarith [mul_le_mul_of_nonneg_left hprod (mul_nonneg hh.le hl.le)]
    calc
      t0/s0^2≤(h^2/l)*(t/s^2) := by convert hp using 1 <;> field_simp <;> ring
      _ ≤(h/l^2)*(t/s^2) := mul_le_mul_of_nonneg_right hf (by positivity)

lemma controlledBox_source {U delta : ℝ} (hU : 1≤U) (hU10 : U≤10)
    {p : SignedState} (hp : p∈controlledBox U delta) : p∈sourceBox delta := by
  have hu : 0<U := by linarith
  have hlo : (1:ℝ)/10≤1/U := (div_le_div_iff₀ (by norm_num) hu).2 (by linarith)
  exact ⟨⟨hlo.trans hp.1.1,hp.1.2.trans hU10⟩,hp.2.1,
    ⟨hlo.trans hp.2.2.1.1,hp.2.2.1.2.trans hU10⟩,hp.2.2.2⟩

lemma bare_residual_relative {U delta : ℝ} (hU : 1≤U) (hU10 : U≤10)
    (h0 : 0≤delta) (hhalf : delta<(1:ℝ)/2)
    {p : SignedState} (hp : p∈controlledBox U delta) :
    ∀ j,bareInput p j≤residualBeta delta*bareInput (referenceState (p 0) (p 2)) j ∧
      bareInput (referenceState (p 0) (p 2)) j≤residualBeta delta*bareInput p j := by
  have hsource := controlledBox_source hU hU10 hp
  have hdomain := sourceBox_domain hhalf.le hsource
  have hs0 : 0<(p 0+1)/2 := by linarith [hsource.1.1]
  have ht0 : 0<(p 2+1)/2 := by linarith [hsource.2.2.1.1]
  have hbeta := residualBeta_one h0 hhalf
  have hmiddle := positive_square_relative hdomain.2.1 hs0 hdomain.2.2.2 ht0
    (by linarith : 0<1-2*delta) (by linarith : 0<1+2*delta)
    (by nlinarith [sq_nonneg delta])
    (residual_middle_bounds hsource.1.1 h0 hp.2.1)
    (residual_middle_bounds hsource.2.2.1.1 h0 hp.2.2.2)
  intro j
  fin_cases j
  · change p 2/(p 0)^2≤residualBeta delta*(p 2/(p 0)^2) ∧
      p 2/(p 0)^2≤residualBeta delta*(p 2/(p 0)^2)
    have hnonneg := (div_pos hdomain.2.2.1 (sq_pos_of_pos hdomain.1)).le
    exact ⟨le_mul_of_one_le_left hnonneg hbeta,le_mul_of_one_le_left hnonneg hbeta⟩
  · simpa [bareInput,referenceState,middle,residualBeta] using hmiddle
  · change (1:ℝ)≤residualBeta delta*1 ∧ (1:ℝ)≤residualBeta delta*1
    simpa only [mul_one] using And.intro hbeta hbeta

lemma kernel_ordered_relative {d : Col → ℝ} {delta : ℝ} (h0 : 0≤delta)
    (hd : ∀ i,0≤d i ∧ d i≤delta) (i j : Col) :
    base i j≤kernel d i j ∧ kernel d i j≤(1+delta)*base i j := by
  have hb := base_ge_one i j
  unfold kernel
  split_ifs
  · constructor
    · linarith [(hd i).1]
    · nlinarith [(hd i).2,mul_nonneg h0 (sub_nonneg.2 hb)]
  · constructor
    · simp
    · nlinarith [mul_nonneg h0 (base_pos i j).le]

/-- All residual and independent diagonal uncertainty is paid at the SAME input. -/
lemma actual_reference_relative {d : Col → ℝ} {U delta : ℝ}
    (hU : 1≤U) (hU10 : U≤10) (h0 : 0≤delta) (hhalf : delta<(1:ℝ)/2)
    (hd : ∀ i,0≤d i ∧ d i≤delta) {p : SignedState} (hp : p∈controlledBox U delta) :
    baseScalar (p 0) (p 2)/relativeChi delta≤signedStep d p 0 ∧
      signedStep d p 0≤relativeChi delta*baseScalar (p 0) (p 2) := by
  have hdomain := sourceBox_domain hhalf.le (controlledBox_source hU hU10 hp)
  have hbare := bareInput_pos hdomain
  have href := reference_domain hdomain.1 hdomain.2.2.1
  have hbare0 := bareInput_pos href
  have hb := residualBeta_one h0 hhalf
  have hbp : 0<residualBeta delta := by linarith
  have hk : 0<1+delta := by linarith
  have hK := quotient_kernel_relative (kernel_pos (fun i => (hd i).1)) base_pos hbare hk
    (kernel_ordered_relative h0 hd)
  have hB := quotient_input_relative base_pos hbare hbare0 hbp (bare_residual_relative hU hU10 h0 hhalf hp)
  have heq : colDen base (fun _ => 1) (bareInput (referenceState (p 0) (p 2))) 0/
      colDen base (fun _ => 1) (bareInput (referenceState (p 0) (p 2))) 2=baseScalar (p 0) (p 2) := by
    have hh := actual_base_scalar hdomain.1 hdomain.2.2.1
    change signedDen (fun _ => 0) (referenceState (p 0) (p 2)) 0/
      signedDen (fun _ => 0) (referenceState (p 0) (p 2)) 2=_ at hh
    simpa only [signedDen_eq_actual,kernel_zero] using hh
  rw [heq] at hB
  change _≤signedDen d p 0/signedDen d p 2 ∧ signedDen d p 0/signedDen d p 2≤_
  simp only [signedDen_eq_actual]
  constructor
  · calc
      baseScalar (p 0) (p 2)/relativeChi delta=
          (baseScalar (p 0) (p 2)/(residualBeta delta)^2)/(1+delta)^2 := by
        unfold relativeChi
        field_simp
        <;> ring
      _ ≤(colDen base (fun _ => 1) (bareInput p) 0/colDen base (fun _ => 1) (bareInput p) 2)/(1+delta)^2 :=
        div_le_div_of_nonneg_right hB.1 (sq_nonneg _)
      _ ≤_ := hK.1
  · calc
      _ ≤(1+delta)^2*(colDen base (fun _ => 1) (bareInput p) 0/colDen base (fun _ => 1) (bareInput p) 2) := hK.2
      _ ≤(1+delta)^2*((residualBeta delta)^2*baseScalar (p 0) (p 2)) :=
        mul_le_mul_of_nonneg_left hB.2 (sq_nonneg _)
      _ = _ := by unfold relativeChi; ring

#print axioms actual_reference_relative
end
end BDRS.CalibrationTerminal
