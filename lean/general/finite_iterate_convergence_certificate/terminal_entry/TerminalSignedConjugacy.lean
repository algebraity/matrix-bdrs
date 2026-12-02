import TerminalProfileBasin

namespace BDRS.CalibrationTerminal
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.RankTwoNeighborhood BDRS.MarginalOverlap Set Filter Function
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 300000

lemma inverse_exp_inertial (x y : ℝ) :
    Real.exp (-y)/(Real.exp (-x))^2=Real.exp (2*x-y) := by
  rw [Real.exp_neg,Real.exp_neg,Real.exp_sub,show 2*x=x+x by ring,Real.exp_add]
  field_simp [ne_of_gt (Real.exp_pos x),ne_of_gt (Real.exp_pos y)]

lemma bare_encode_exp (p : LogPair) :
    bareInput (encode p)=fun h => Real.exp ((extrapolateCLM (2:Col) p) h) := by
  funext h
  fin_cases h
  · change Real.exp (-(p.2:Col → ℝ) 0)/(Real.exp (-(p.1:Col → ℝ) 0))^2=
      Real.exp (2*(p.1:Col → ℝ) 0-(p.2:Col → ℝ) 0)
    exact inverse_exp_inertial _ _
  · change middle (encode p 2) (encode p 3)/(middle (encode p 0) (encode p 1))^2=
      Real.exp (2*(p.1:Col → ℝ) 1-(p.2:Col → ℝ) 1)
    rw [middle_encode_current,middle_encode_previous]
    exact inverse_exp_inertial _ _
  · change 1=Real.exp (2*(p.1:Col → ℝ) 2-(p.2:Col → ℝ) 2)
    rw [p.1.property,p.2.property]
    norm_num

lemma inverse_encoded_output {d : Col → ℝ} (hd : ∀ i,0≤d i)
    (p : LogPair) (j : Fin 2) :
    Real.exp (-((topUpdate d p : anchorSpace (2:Col)):Col → ℝ) j.castSucc)=
      signedDen d (encode p) j.castSucc/signedDen d (encode p) 2 := by
  have hK := kernel_pos hd
  have h1 : ∀ i : Col,0<(1:ℝ) := fun _ => by norm_num
  have hS : ∀ k,0<sinkhorn (kernel d) (fun _ => 1) (fun _ => 1)
      (bareInput (encode p)) k := fun k =>
    div_pos (by norm_num) (colDen_pos hK h1 (bareInput_pos (encode_domain p)) k)
  change Real.exp (-(logMap (kernel d) (fun _ => 1) (fun _ => 1) (extrapolateCLM 2 p) j.castSucc-
    logMap (kernel d) (fun _ => 1) (fun _ => 1) (extrapolateCLM 2 p) 2))=_
  rw [logMap_eq_log_sinkhorn hK h1 h1,logMap_eq_log_sinkhorn hK h1 h1,
    ←bare_encode_exp,neg_sub,Real.exp_sub,Real.exp_log (hS 2),Real.exp_log (hS j.castSucc)]
  change (1/colDen (kernel d) (fun _ => 1) (bareInput (encode p)) 2)/
    (1/colDen (kernel d) (fun _ => 1) (bareInput (encode p)) j.castSucc)=_
  rw [←signedDen_eq_actual,←signedDen_eq_actual]
  field_simp [ne_of_gt (signedDen_pos hd (encode_domain p) 2),
    ne_of_gt (signedDen_pos hd (encode_domain p) j.castSucc)]

/-- The SMALL-eta rational signed graph is exactly the SAME actual physical
map on all positive states, with its OLD-current bottom retained. -/
theorem signedStep_encode {d : Col → ℝ} (hd : ∀ i,0≤d i) (p : LogPair) :
    signedStep d (encode p)=encode (dynamics d p) := by
  funext h
  fin_cases h
  · exact (inverse_encoded_output hd p 0).symm
  · change smallNumerator d (encode p)/signedDen d (encode p) 2=
      Real.exp (-((topUpdate d p : anchorSpace (2:Col)):Col → ℝ) 1)-
        (Real.exp (-((topUpdate d p : anchorSpace (2:Col)):Col → ℝ) 0)+1)/2
    have h0 : Real.exp (-((topUpdate d p : anchorSpace (2:Col)):Col → ℝ) 0)=
        signedDen d (encode p) 0/signedDen d (encode p) 2 := inverse_encoded_output hd p 0
    have h1 : Real.exp (-((topUpdate d p : anchorSpace (2:Col)):Col → ℝ) 1)=
        signedDen d (encode p) 1/signedDen d (encode p) 2 := inverse_encoded_output hd p 1
    rw [h0,h1,smallNumerator_identity]
    field_simp [ne_of_gt (signedDen_pos hd (encode_domain p) 2)]
  · rfl
  · rfl

lemma signedStep_of_domain {d : Col → ℝ} (hd : ∀ i,0≤d i)
    {p : SignedState} (hp : signedDomain p) :
    signedStep d p=encode (dynamics d (decode p)) := by
  have hh := signedStep_encode hd (decode p)
  rw [encode_decode hp] at hh
  exact hh

lemma signedStep_domain {d : Col → ℝ} (hd : ∀ i,0≤d i)
    {p : SignedState} (hp : signedDomain p) : signedDomain (signedStep d p) := by
  rw [signedStep_of_domain hd hp]
  exact encode_domain _

lemma signedStep_iterate_encode {d : Col → ℝ} (hd : ∀ i,0≤d i) (p : LogPair) :
    ∀ n,(signedStep d)^[n] (encode p)=encode ((dynamics d)^[n] p) := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih,signedStep_encode hd,Function.iterate_succ_apply']

#print axioms signedStep_encode
#print axioms signedStep_iterate_encode
end
end BDRS.CalibrationTerminal
