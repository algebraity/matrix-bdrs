import TraceTerminal
import TraceAbsorber
import TraceStationaryUnique
import TraceCompactTwoStep

namespace BDRS.DiagonalTrace
open Set Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 450000

lemma actual_fixed_pair_shape {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    {p : Vec × Vec} (hfix : actualPairMap K p=p) :
    p.1=p.2 ∧ physicalGradient K p.1=0 := by
  have hs : p.1=p.2 := congrArg Prod.snd hfix
  have hf := congrArg Prod.fst hfix
  change actualOutput K ((2:ℝ) • p.1-p.2)=p.1 at hf
  have hb : (2:ℝ) • p.1-p.2=p.1 := by rw [←hs]; module
  rw [hb] at hf
  have hg : actualForce K p.1=0 := by
    change p.1-actualForce K p.1=p.1 at hf
    exact sub_eq_self.1 hf
  have hG := actualForce_gradient_relation hK p.1
  rw [hg,centeredSoftmax_zero] at hG
  exact ⟨hs,hG⟩

lemma actual_two_forces_zero_fixed {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    {p : Vec × Vec} (hx : MeanZero p.1) (hy : MeanZero p.2)
    (h0 : actualForce K ((2:ℝ) • p.1-p.2)=0)
    (h1 : actualForce K ((2:ℝ) • (actualPairMap K p).1-(actualPairMap K p).2)=0) : actualPairMap K p=p := by
  let z := (2:ℝ) • p.1-p.2
  let z' := (2:ℝ) • (actualPairMap K p).1-(actualPairMap K p).2
  have hz : MeanZero z := meanZero_sub (meanZero_smul 2 hx) hy
  have hpnext := actualPairMap_mean_zero K hx hy
  have hz' : MeanZero z' := meanZero_sub (meanZero_smul 2 hpnext.1) hpnext.2
  have hG : physicalGradient K z=0 := by
    rw [actualForce_gradient_relation hK z,h0,centeredSoftmax_zero]
  have hG' : physicalGradient K z'=0 := by
    rw [actualForce_gradient_relation hK z',h1,centeredSoftmax_zero]
  have he := actual_gradient_zero_unique hK hz hz' hG hG'
  have hout : (actualPairMap K p).1=z := by
    change z-actualForce K z=z
    rw [h0,sub_zero]
  have hrel : z=(2:ℝ) • z-p.1 := by
    change z=(2:ℝ) • (actualPairMap K p).1-p.1 at he
    rwa [hout] at he
  have hzcur : z=p.1 := by
    have hh := (eq_sub_iff_add_eq).1 hrel
    have hd : (2:ℝ) • z=z+z := by module
    rw [hd] at hh
    exact (add_left_cancel hh).symm
  have hxy : p.2=p.1 := by
    have hh : p.1=(2:ℝ) • p.1-p.2 := hzcur.symm
    have ha := (eq_sub_iff_add_eq).1 hh
    have hd : (2:ℝ) • p.1=p.1+p.1 := by module
    rw [hd] at ha
    exact add_left_cancel ha
  exact Prod.ext (hout.trans hzcur) hxy.symm

def terminalPairSet (K : Index → Index → ℝ) (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) : Set (Vec × Vec) :=
  pairPositionSet K ∩ {p | actualEnergy K hK hdiag hcrit p≤tau}
lemma terminalPairSet_isCompact {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) : IsCompact (terminalPairSet K hK hdiag hcrit) :=
  (pairPositionSet_isCompact K).inter_right (isClosed_le (actualEnergy_continuous hK hdiag hcrit) continuous_const)
lemma actualPairMap_preserves_terminalSet {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) {p : Vec × Vec}
    (hp : p∈terminalPairSet K hK hdiag hcrit) : actualPairMap K p∈terminalPairSet K hK hdiag hcrit :=
  ⟨actualPairMap_preserves_positions hK hdiag hcrit hp.1,actual_terminal_invariant hK hdiag hcrit p hp.2⟩

lemma actual_terminal_strict_two_step {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) {p : Vec × Vec}
    (hp : p∈terminalPairSet K hK hdiag hcrit) (hne : actualPairMap K p≠p) :
    actualEnergy K hK hdiag hcrit (actualPairMap K (actualPairMap K p))<actualEnergy K hK hdiag hcrit p := by
  have h0 := actual_terminal_step_payment hK hdiag hcrit p hp.2
  have hn := actual_terminal_invariant hK hdiag hcrit p hp.2
  have h1 := actual_terminal_step_payment hK hdiag hcrit (actualPairMap K p) hn
  by_contra hh
  have he : actualEnergy K hK hdiag hcrit p≤actualEnergy K hK hdiag hcrit (actualPairMap K (actualPairMap K p)) :=
    le_of_not_gt hh
  have hg0 : actualForce K ((2:ℝ) • p.1-p.2)=0 := by
    apply norm_eq_zero.1
    nlinarith [norm_nonneg (actualForce K ((2:ℝ) • p.1-p.2)),
      sq_nonneg ‖actualForce K ((2:ℝ) • (actualPairMap K p).1-(actualPairMap K p).2)‖]
  have hg1 : actualForce K ((2:ℝ) • (actualPairMap K p).1-(actualPairMap K p).2)=0 := by
    apply norm_eq_zero.1
    nlinarith [norm_nonneg (actualForce K ((2:ℝ) • (actualPairMap K p).1-(actualPairMap K p).2)),
      sq_nonneg ‖actualForce K ((2:ℝ) • p.1-p.2)‖]
  exact hne (actual_two_forces_zero_fixed hK hp.1.1.2 hp.1.2.2 hg0 hg1)

theorem actual_terminal_converges {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) {p : Vec × Vec}
    (hp : p∈terminalPairSet K hK hdiag hcrit) :
    ∃ xstar : Vec,MeanZero xstar ∧ physicalGradient K xstar=0 ∧
      Tendsto (fun n => (actualPairMap K)^[n] p) atTop (𝓝 (xstar,xstar)) := by
  have hmem : ∀ n,(actualPairMap K)^[n] p∈terminalPairSet K hK hdiag hcrit := by
    intro n
    induction n with
    | zero => exact hp
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact actualPairMap_preserves_terminalSet hK hdiag hcrit ih
  have hrec (n : ℕ) : (actualPairMap K)^[n+1] p=actualPairMap K ((actualPairMap K)^[n] p) :=
    Function.iterate_succ_apply' _ _ _
  obtain ⟨star,hstar,hfix,ht⟩ := compact_two_step_converges (terminalPairSet_isCompact hK hdiag hcrit)
    (actualEnergy_continuous hK hdiag hcrit) (actualPairMap_continuous hK) hmem hrec
    (fun q _ => actualEnergy_nonneg hK hdiag hcrit q)
    (fun q hq => by
      have hh := actual_terminal_step_payment hK hdiag hcrit q hq.2
      nlinarith [sq_nonneg ‖actualForce K ((2:ℝ) • q.1-q.2)‖])
    (fun q hq hne => actual_terminal_strict_two_step hK hdiag hcrit hq hne)
    (fun q hq r hr hqfix hrfix => by
      have hqs := actual_fixed_pair_shape hK hqfix
      have hrs := actual_fixed_pair_shape hK hrfix
      have he := actual_gradient_zero_unique hK hq.1.1.2 hr.1.1.2 hqs.2 hrs.2
      exact Prod.ext he (hqs.1.symm.trans (he.trans hrs.1)))
  have hshape := actual_fixed_pair_shape hK hfix
  refine ⟨star.1,hstar.1.1.2,hshape.2,?_⟩
  have heq : star=(star.1,star.1) := Prod.ext rfl hshape.1.symm
  rw [heq] at ht
  exact ht

#print axioms actual_terminal_strict_two_step
#print axioms actual_terminal_converges
end
end BDRS.DiagonalTrace
