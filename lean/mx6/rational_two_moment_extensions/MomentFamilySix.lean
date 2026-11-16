import PositiveMomentMasses
import SourceMoments24
import OrbitCounterexample

namespace BDRS.TwoMomentSix
open BDRS.Cycle BDRS.OrbitBlocksSix
open scoped BigOperators Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Blocks (n : ℕ) (extra : Bool) := Fin 4 ⊕ (Unit ⊕ (Fin (n+1) ⊕ Fin extra.toNat))
def familyPeriod (n : ℕ) (extra : Bool) : Blocks n extra → Fin 4
  | .inl l => retainedPeriod l
  | .inr (.inl _) => 1
  | .inr (.inr (.inl _)) => 1
  | .inr (.inr (.inr _)) => 0
def familySeed (n : ℕ) (extra : Bool) :
    (l : Blocks n extra) → Fin (periodLength (familyPeriod n extra l)) → ℝ
  | .inl l,i => retainedSeed l i
  | .inr (.inl _),i => twoSeed 128 i
  | .inr (.inr (.inl l)),i => twoSeed (lowB E O H C l.val) i
  | .inr (.inr (.inr _)),_ => 1
def familyWeight (n : ℕ) (extra : Bool) : Blocks n extra → ℝ
  | .inl l => BDRS.Cycle.Witness24Reduced.w (retainedOldBlock l)
  | .inr (.inl _) => highMass E O H C n extra
  | .inr (.inr (.inl _)) => lowMass E O H C n extra
  | .inr (.inr (.inr _)) => C/2

lemma family_seed_pos (n : ℕ) (extra : Bool) : ∀ l i, 0 < familySeed n extra l i := by
  intro l i
  rcases l with l|l
  · exact retained_seed_pos l i
  rcases l with l|l
  · change 0 < twoSeed 128 i
    change Fin 2 at i
    fin_cases i <;> norm_num [twoSeed]
  rcases l with l|l
  · change 0 < twoSeed (lowB E O H C l.val) i
    change Fin 2 at i
    have hb := (lowB_bounds E_pos O_pos H_pos C_pos l.val).1
    fin_cases i <;> norm_num [twoSeed] <;> linarith
  · norm_num [familySeed]

lemma family_weight_pos (n : ℕ) (extra : Bool) : ∀ l, 0 < familyWeight n extra l := by
  intro l
  rcases l with l|l
  · exact BDRS.Cycle.Witness24Reduced.w_pos _
  rcases l with l|l
  · exact (high_low_mass_positive E_pos O_pos H_pos C_pos n extra).1
  rcases l with l|l
  · exact (high_low_mass_positive E_pos O_pos H_pos C_pos n extra).2
  · change 0 < C/2
    exact div_pos C_pos (by norm_num)

lemma retained_family_response (n : ℕ) (extra : Bool) (l : Fin 4) (j : C6) :
    response (familyPeriod n extra) (familySeed n extra) BDRS.Cycle.Witness24Reduced.z (.inl l) j=
      response retainedPeriod retainedSeed BDRS.Cycle.Witness24Reduced.z l j := rfl
lemma high_family_response (n : ℕ) (extra : Bool) (u : Unit) (j : C6) :
    response (familyPeriod n extra) (familySeed n extra) BDRS.Cycle.Witness24Reduced.z (.inr (.inl u)) j=
      twoResponse BDRS.Cycle.Witness24Reduced.z 128 j := rfl
lemma low_family_response (n : ℕ) (extra : Bool) (l : Fin (n+1)) (j : C6) :
    response (familyPeriod n extra) (familySeed n extra) BDRS.Cycle.Witness24Reduced.z (.inr (.inr (.inl l))) j=
      twoResponse BDRS.Cycle.Witness24Reduced.z (lowB E O H C l.val) j := rfl
lemma constant_family_response (n : ℕ) (extra : Bool) (l : Fin extra.toNat) (j : C6) :
    response (familyPeriod n extra) (familySeed n extra) BDRS.Cycle.Witness24Reduced.z (.inr (.inr (.inr l))) j=
      BDRS.Cycle.Witness24Reduced.z j/(E+O) := by
  norm_num [response,seedDen,familyPeriod,familySeed,periodLength,E,O,evenMass,oddMass,
    BDRS.Cycle.Witness24Reduced.z,Fin.sum_univ_succ]

lemma family_response_sum (n : ℕ) (extra : Bool) (j : C6) :
    (∑ l, familyWeight n extra l*response (familyPeriod n extra) (familySeed n extra)
      BDRS.Cycle.Witness24Reduced.z l j)=
    retainedResponse j BDRS.Cycle.Witness24Reduced.w+
      highMass E O H C n extra*twoResponse BDRS.Cycle.Witness24Reduced.z 128 j+
      lowMass E O H C n extra*(∑ i : Fin (n+1), twoResponse BDRS.Cycle.Witness24Reduced.z (lowB E O H C i.val) j)+
      constantMass C extra*BDRS.Cycle.Witness24Reduced.z j/(E+O) := by
  rw [Fintype.sum_sum_type,Fintype.sum_sum_type,Fintype.sum_sum_type]
  simp_rw [retained_family_response,low_family_response,constant_family_response]
  simp only [familyWeight,Fintype.sum_unique,high_family_response]
  rw [←Finset.mul_sum]
  cases extra <;> simp [constantMass,retainedResponse] <;> ring

theorem family_balance (n : ℕ) (extra : Bool) (j : C6) :
    (∑ l, familyWeight n extra l*response (familyPeriod n extra) (familySeed n extra)
      (BDRS.RealRotatingSix.z BDRS.Cycle.Witness24Reduced.q) l j)=
      BDRS.RealRotatingSix.target BDRS.Cycle.Witness24Reduced.q j := by
  rw [source_z_eq,family_response_sum]
  have hm := redistributed_moments E_pos O_pos H_pos C_pos n extra
  have hmass : highMass E O H C n extra+(∑ _i : Fin (n+1), lowMass E O H C n extra)+
      constantMass C extra=H+C := by
    simpa only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,Nat.cast_add,Nat.cast_one] using hm.1
  have hmoment : highMass E O H C n extra*etaSeed E O 128+
      (∑ i : Fin (n+1), lowMass E O H C n extra*etaSeed E O (lowB E O H C i.val))=H*etaSeed E O 128 := by
    rw [←Finset.mul_sum]
    exact hm.2
  have hg := moment_mixture_identity (fun i : Fin (n+1) => lowB E O H C i.val)
    (fun _ => lowMass E O H C n extra) E_pos O_pos
    (fun i => lt_trans (by norm_num) (lowB_bounds E_pos O_pos H_pos C_pos i.val).1)
    (by norm_num : (0:ℝ) < 128) hmass hmoment
  have hsource := source_moment_balance j
  simp_rw [two_response_formula]
  change retainedResponse j BDRS.Cycle.Witness24Reduced.w+
      highMass E O H C n extra*(BDRS.Cycle.Witness24Reduced.z j*(if j.val%2=0 then evenGradient E O 128 else oddGradient E O 128))+
      lowMass E O H C n extra*(∑ i : Fin (n+1), BDRS.Cycle.Witness24Reduced.z j*
        (if j.val%2=0 then evenGradient E O (lowB E O H C i.val) else oddGradient E O (lowB E O H C i.val)))+
      constantMass C extra*BDRS.Cycle.Witness24Reduced.z j/(E+O)=_
  by_cases hpar : j.val%2=0
  · simp only [hpar,if_true] at hsource ⊢
    have hh := hg.1
    simp only [←Finset.mul_sum] at hh ⊢
    linear_combination BDRS.Cycle.Witness24Reduced.z j*hh+hsource
  · simp only [hpar,if_false] at hsource ⊢
    have hh := hg.2
    simp only [←Finset.mul_sum] at hh ⊢
    linear_combination BDRS.Cycle.Witness24Reduced.z j*hh+hsource

theorem family_card (n : ℕ) (extra : Bool) :
    Fintype.card (Rows (familyPeriod n extra))=25+2*n+extra.toNat := by
  rw [card_rows,Fintype.sum_sum_type,Fintype.sum_sum_type,Fintype.sum_sum_type]
  cases extra <;>
    norm_num [familyPeriod,retainedPeriod,periodLength,Fin.sum_univ_succ]
  all_goals omega

theorem family_actual_counterexample (n : ℕ) (extra : Bool) :
    BDRS.RealRotatingSix.CertifiedKernel BDRS.Cycle.Witness24Reduced.q
      (kernel (familyPeriod n extra) (familySeed n extra))
      (rowMass (familyPeriod n extra) (familyWeight n extra)) := by
  apply positive_real_block_counterexample BDRS.Cycle.Witness24Reduced.q
    (familyPeriod n extra) (familySeed n extra) (familyWeight n extra)
    BDRS.Cycle.Witness24Reduced.q_pos
  · apply BDRS.RealRotatingSix.rotation_injective_of_two_inequalities <;>
      norm_num [BDRS.Cycle.Witness24Reduced.q]
  · exact family_seed_pos n extra
  · exact family_weight_pos n extra
  · exact family_balance n extra

#print axioms family_actual_counterexample
#print axioms family_card
end
end BDRS.TwoMomentSix
