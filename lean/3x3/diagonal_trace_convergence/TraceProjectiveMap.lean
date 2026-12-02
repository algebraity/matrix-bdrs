import TraceSoftmax

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 400000

def actualForce (K : Index → Index → ℝ) (z : Vec) : Vec := centeredLog (mass K (profile z))
def actualOutput (K : Index → Index → ℝ) (z : Vec) : Vec := z-actualForce K z
def actualPairMap (K : Index → Index → ℝ) (p : Vec × Vec) : Vec × Vec :=
  (actualOutput K ((2:ℝ) • p.1-p.2),p.1)

lemma meanZero_sub {x y : Vec} (hx : MeanZero x) (hy : MeanZero y) : MeanZero (x-y) := by
  change (∑ j,(x j-y j))=0
  rw [Finset.sum_sub_distrib,hx,hy]
  ring
lemma meanZero_smul (a : ℝ) {x : Vec} (hx : MeanZero x) : MeanZero (a • x) := by
  change (∑ j,a*x j)=0
  rw [←Finset.mul_sum,hx,mul_zero]
lemma actualForce_mean_zero (K : Index → Index → ℝ) (z : Vec) : MeanZero (actualForce K z) :=
  centeredLog_mean_zero _
lemma actualOutput_mean_zero (K : Index → Index → ℝ) {z : Vec} (hz : MeanZero z) :
    MeanZero (actualOutput K z) := meanZero_sub hz (actualForce_mean_zero K z)
lemma actualPairMap_mean_zero (K : Index → Index → ℝ) {p : Vec × Vec}
    (hx : MeanZero p.1) (hy : MeanZero p.2) :
    MeanZero (actualPairMap K p).1 ∧ MeanZero (actualPairMap K p).2 :=
  ⟨actualOutput_mean_zero K (meanZero_sub (meanZero_smul 2 hx) hy),hx⟩

lemma profile_centeredLog {q : Index → ℝ} (hq : ∀ j,0<q j) (j : Index) :
    profile (centeredLog q) j=Real.exp (-mean (rawLog q))*q j := by
  change Real.exp (Real.log (q j)-mean (rawLog q))=_
  rw [Real.exp_sub,Real.exp_log (hq j),Real.exp_neg]
  ring
lemma rowDen_scaled_input (K : Index → Index → ℝ) (q : Index → ℝ) (s : ℝ) (i : Index) :
    rowDen K (fun j => s*q j) i=s*rowDen K q i := by
  unfold rowDen
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring
lemma rowProb_scaled_input {K : Index → Index → ℝ} {q : Index → ℝ} {s : ℝ}
    (hK : ∀ i j,0<K i j) (hq : ∀ j,0<q j) (hs : 0<s) (i j : Index) :
    rowProb K (fun j => s*q j) i j=rowProb K q i j := by
  unfold rowProb
  rw [rowDen_scaled_input]
  field_simp [ne_of_gt hs,ne_of_gt (rowDen_pos hK hq i)]
lemma mass_profile_centeredLog {K : Index → Index → ℝ} {q : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hq : ∀ j,0<q j) : mass K (profile (centeredLog q))=mass K q := by
  have he : profile (centeredLog q)=fun j => Real.exp (-mean (rawLog q))*q j :=
    funext (profile_centeredLog hq)
  rw [he]
  funext j
  unfold mass
  apply Finset.sum_congr rfl
  intro i _
  exact rowProb_scaled_input hK hq (Real.exp_pos _) i j
theorem actualOutput_centeredLog {K : Index → Index → ℝ} {q : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hq : ∀ j,0<q j) :
    actualOutput K (centeredLog q)=centeredLog (ordinary K q) := by
  rw [centeredLog_ordinary hK hq]
  unfold actualOutput actualForce
  rw [mass_profile_centeredLog hK hq]

theorem actualForce_gradient_relation {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (z : Vec) :
    physicalGradient K z=centeredSoftmax (actualForce K z) :=
  (centeredSoftmax_centeredLog (mass_pos hK (profile_pos z)) (mass_sum hK (profile_pos z))).symm

lemma actualForce_contDiff {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) :
    ContDiff ℝ 1 (actualForce K) := by
  have hraw : ContDiff ℝ 1 (fun x : Vec => fun j : Index => Real.log (mass K (profile x) j)) := by
    apply contDiff_pi.2
    intro j
    exact (ContDiff.sum (fun i _ => physicalPosterior_contDiff hK i j)).log
      (fun x => ne_of_gt (mass_pos hK (profile_pos x) j))
  exact centerCLM.contDiff.comp (vectorCLM.contDiff.comp hraw)
lemma actualOutput_continuous {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) :
    Continuous (actualOutput K) := continuous_id.sub (actualForce_contDiff hK).continuous
lemma actualPairMap_continuous {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) :
    Continuous (actualPairMap K) := by
  have hf := actualOutput_continuous hK
  have hlin : Continuous (fun p : Vec × Vec => (2:ℝ) • p.1-p.2) :=
    ((continuous_const : Continuous (fun _ : Vec × Vec => (2:ℝ))).smul continuous_fst).sub continuous_snd
  exact (hf.comp hlin).prodMk continuous_fst

lemma actual_centered_history {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hQ : ∀ k j,0<Q k j)
    (hrec : ∀ k j,ordinary K (extrap Q k) j=Q (k+2) j) (k : ℕ) :
    actualPairMap K (centeredLog (Q (k+1)),centeredLog (Q k))=
      (centeredLog (Q (k+2)),centeredLog (Q (k+1))) := by
  apply Prod.ext
  · change actualOutput K ((2:ℝ) • centeredLog (Q (k+1))-centeredLog (Q k))=_
    rw [←centeredLog_bare (hQ (k+1)) (hQ k),actualOutput_centeredLog hK (bare_pos (hQ (k+1)) (hQ k))]
    exact congrArg centeredLog (funext (hrec k))
  · rfl

#print axioms actualOutput_centeredLog
#print axioms actualForce_gradient_relation
#print axioms actual_centered_history
end
end BDRS.DiagonalTrace
