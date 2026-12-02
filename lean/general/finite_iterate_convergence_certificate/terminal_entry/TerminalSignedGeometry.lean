import TerminalLocalBounds

namespace BDRS.CalibrationTerminal
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.RankTwoNeighborhood Set Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 300000

abbrev SignedState := Fin 4 → ℝ
def middle (x e : ℝ) : ℝ := (x+1)/2+e
def signedDomain (p : SignedState) : Prop :=
  0<p 0 ∧ 0<middle (p 0) (p 1) ∧ 0<p 2 ∧ 0<middle (p 2) (p 3)

def encode (p : LogPair) : SignedState :=
  ![Real.exp (-(p.1:Col → ℝ) 0),
    Real.exp (-(p.1:Col → ℝ) 1)-(Real.exp (-(p.1:Col → ℝ) 0)+1)/2,
    Real.exp (-(p.2:Col → ℝ) 0),
    Real.exp (-(p.2:Col → ℝ) 1)-(Real.exp (-(p.2:Col → ℝ) 0)+1)/2]

def decode (p : SignedState) : LogPair :=
  (⟨![-Real.log (p 0),-Real.log (middle (p 0) (p 1)),0],by rfl⟩,
   ⟨![-Real.log (p 2),-Real.log (middle (p 2) (p 3)),0],by rfl⟩)

lemma middle_encode_current (p : LogPair) :
    middle (encode p 0) (encode p 1)=Real.exp (-(p.1:Col → ℝ) 1) := by
  dsimp [middle,encode]
  ring
lemma middle_encode_previous (p : LogPair) :
    middle (encode p 2) (encode p 3)=Real.exp (-(p.2:Col → ℝ) 1) := by
  dsimp [middle,encode]
  ring
lemma encode_domain (p : LogPair) : signedDomain (encode p) := by
  refine ⟨Real.exp_pos _,?_,Real.exp_pos _,?_⟩
  · rw [middle_encode_current]
    exact Real.exp_pos _
  · rw [middle_encode_previous]
    exact Real.exp_pos _

lemma decode_encode (p : LogPair) : decode (encode p)=p := by
  apply Prod.ext
  · apply Subtype.ext
    funext j
    fin_cases j
    · simp [decode,encode]
    · change -Real.log (middle (encode p 0) (encode p 1))=(p.1:Col → ℝ) 1
      rw [middle_encode_current,Real.log_exp,neg_neg]
    · exact p.1.property.symm
  · apply Subtype.ext
    funext j
    fin_cases j
    · simp [decode,encode]
    · change -Real.log (middle (encode p 2) (encode p 3))=(p.2:Col → ℝ) 1
      rw [middle_encode_previous,Real.log_exp,neg_neg]
    · exact p.2.property.symm

lemma encode_decode {p : SignedState} (hp : signedDomain p) : encode (decode p)=p := by
  funext j
  fin_cases j
  · simp [encode,decode,Real.exp_log hp.1]
  · change Real.exp (-(-Real.log (middle (p 0) (p 1))))-
      (Real.exp (-(-Real.log (p 0)))+1)/2=p 1
    rw [neg_neg,neg_neg,Real.exp_log hp.2.1,Real.exp_log hp.1]
    dsimp [middle]
    ring
  · simp [encode,decode,Real.exp_log hp.2.2.1]
  · change Real.exp (-(-Real.log (middle (p 2) (p 3))))-
      (Real.exp (-(-Real.log (p 2)))+1)/2=p 3
    rw [neg_neg,neg_neg,Real.exp_log hp.2.2.2,Real.exp_log hp.2.2.1]
    dsimp [middle]
    ring

def inputProfile (x e : ℝ) : Col → ℝ := ![1/x,1/middle x e,1]
def bareInput (p : SignedState) : Col → ℝ :=
  ![p 2/(p 0)^2,middle (p 2) (p 3)/(middle (p 0) (p 1))^2,1]
def rowWeight (d : Col → ℝ) (p : SignedState) (i : Col) : ℝ :=
  1/rowDen (kernel d) (bareInput p) i
def signedDen (d : Col → ℝ) (p : SignedState) (j : Col) : ℝ :=
  ∑ i,kernel d i j*rowWeight d p i
def eta (d : Col → ℝ) : Col → ℝ := ![-d 0/2,d 1,-d 2/2]
def smallNumerator (d : Col → ℝ) (p : SignedState) : ℝ :=
  ∑ i,eta d i*rowWeight d p i
def signedStep (d : Col → ℝ) (p : SignedState) : SignedState :=
  ![signedDen d p 0/signedDen d p 2,
    smallNumerator d p/signedDen d p 2,p 0,p 1]

lemma bareInput_pos {p : SignedState} (hp : signedDomain p) : ∀ j,0<bareInput p j := by
  intro j
  fin_cases j
  · exact div_pos hp.2.2.1 (sq_pos_of_pos hp.1)
  · exact div_pos hp.2.2.2 (sq_pos_of_pos hp.2.1)
  · norm_num [bareInput]

lemma rowWeight_pos {d : Col → ℝ} (hd : ∀ i,0≤d i)
    {p : SignedState} (hp : signedDomain p) (i : Col) : 0<rowWeight d p i :=
  one_div_pos.2 (rowDen_pos (kernel_pos hd) (bareInput_pos hp) i)
lemma signedDen_pos {d : Col → ℝ} (hd : ∀ i,0≤d i)
    {p : SignedState} (hp : signedDomain p) (j : Col) : 0<signedDen d p j :=
  Finset.sum_pos (fun i _ => mul_pos (kernel_pos hd i j) (rowWeight_pos hd hp i))
    Finset.univ_nonempty

lemma eta_identity (d : Col → ℝ) (i : Col) :
    kernel d i 1-(kernel d i 0+kernel d i 2)/2=eta d i := by
  fin_cases i <;> simp [kernel,base,eta] <;> ring
lemma smallNumerator_identity (d : Col → ℝ) (p : SignedState) :
    smallNumerator d p=signedDen d p 1-(signedDen d p 0+signedDen d p 2)/2 := by
  unfold smallNumerator signedDen
  calc
    (∑ i,eta d i*rowWeight d p i)=
        ∑ i,(kernel d i 1*rowWeight d p i-
          (kernel d i 0*rowWeight d p i+kernel d i 2*rowWeight d p i)/2) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [←eta_identity]
      ring
    _ = _ := by rw [Finset.sum_sub_distrib,←Finset.sum_div,Finset.sum_add_distrib]

lemma signedDen_eq_actual (d : Col → ℝ) (p : SignedState) (j : Col) :
    signedDen d p j=colDen (kernel d) (fun _ => 1) (bareInput p) j := rfl

#print axioms decode_encode
#print axioms encode_decode
#print axioms smallNumerator_identity
end
end BDRS.CalibrationTerminal
