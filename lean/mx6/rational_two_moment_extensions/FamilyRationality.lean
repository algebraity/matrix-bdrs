import MomentFamilySix
import SourceRationals24
import RetainedRowFacts

namespace BDRS.TwoMomentSix
open BDRS.Cycle BDRS.OrbitBlocksSix
open scoped BigOperators Fin.NatCast
noncomputable section
set_option maxHeartbeats 0

lemma rr_zero : RationalReal (0:ℝ) := ⟨0,by norm_num⟩
lemma rr_one : RationalReal (1:ℝ) := ⟨1,by norm_num⟩

lemma rational_etaSeed {e o b : ℝ} (he : RationalReal e) (ho : RationalReal o) (hb : RationalReal b) :
    RationalReal (etaSeed e o b) :=
  rr_div (rr_mul (rr_mul he ho) (rr_pow (rr_sub hb rr_one) 2))
    (rr_mul (rr_add he (rr_mul hb ho)) (rr_add (rr_mul hb he) ho))
lemma rational_etaHigh {e o : ℝ} (he : RationalReal e) (ho : RationalReal o) :
    RationalReal (etaHigh e o) := rational_etaSeed he ho (rr_nat 128)
lemma rational_barEta {e o h c : ℝ} (he : RationalReal e) (ho : RationalReal o)
    (hh : RationalReal h) (hc : RationalReal c) : RationalReal (barEta e o h c) :=
  rr_div (rr_mul hh (rational_etaHigh he ho)) (rr_add hh hc)
lemma rational_lowB {e o h c : ℝ} (he : RationalReal e) (ho : RationalReal o)
    (hh : RationalReal h) (hc : RationalReal c) (i : ℕ) : RationalReal (lowB e o h c i) :=
  rr_add rr_one (rr_div (rational_barEta he ho hh hc) (rr_add (rr_nat i) (rr_nat 2)))
lemma rational_lowAverage {e o h c : ℝ} (he : RationalReal e) (ho : RationalReal o)
    (hh : RationalReal h) (hc : RationalReal c) (n : ℕ) : RationalReal (lowAverage e o h c n) :=
  rr_div (rr_sum (fun i => rational_etaSeed he ho (rational_lowB he ho hh hc i.val)))
    (rr_add (rr_nat n) rr_one)
lemma rational_constantMass {c : ℝ} (hc : RationalReal c) (extra : Bool) : RationalReal (constantMass c extra) := by
  cases extra
  · exact rr_zero
  · exact rr_div hc (rr_nat 2)
lemma rational_twoMass {h c : ℝ} (hh : RationalReal h) (hc : RationalReal c) (extra : Bool) :
    RationalReal (twoMass h c extra) := rr_sub (rr_add hh hc) (rational_constantMass hc extra)
lemma rational_highMass {e o h c : ℝ} (he : RationalReal e) (ho : RationalReal o)
    (hh : RationalReal h) (hc : RationalReal c) (n : ℕ) (extra : Bool) :
    RationalReal (highMass e o h c n extra) :=
  rr_div (rr_sub (rr_mul hh (rational_etaHigh he ho))
    (rr_mul (rational_twoMass hh hc extra) (rational_lowAverage he ho hh hc n)))
    (rr_sub (rational_etaHigh he ho) (rational_lowAverage he ho hh hc n))
lemma rational_lowMass {e o h c : ℝ} (he : RationalReal e) (ho : RationalReal o)
    (hh : RationalReal h) (hc : RationalReal c) (n : ℕ) (extra : Bool) :
    RationalReal (lowMass e o h c n extra) :=
  rr_div (rr_sub (rational_twoMass hh hc extra) (rational_highMass he ho hh hc n extra))
    (rr_add (rr_nat n) rr_one)

lemma E_rational : RationalReal E := by
  refine ⟨67141633/16,?_⟩
  norm_num [E,evenMass,BDRS.Cycle.Witness24Reduced.z]
lemma O_rational : RationalReal O := by
  refine ⟨2097185/4,?_⟩
  norm_num [O,oddMass,BDRS.Cycle.Witness24Reduced.z]
lemma H_rational : RationalReal H := source_weight_rational 2
lemma C_rational : RationalReal C := source_weight_rational 5

lemma retained_seed_rational (l : Fin 4) (i : Fin (periodLength (retainedPeriod l))) :
    RationalReal (retainedSeed l i) := by
  change RationalReal (retainedSeedTable l (i.val:C6))
  rw [←retained_table_cast]
  exact rr_nat _

theorem family_seed_rational (n : ℕ) (extra : Bool) : ∀ l i, RationalReal (familySeed n extra l i) := by
  intro l i
  rcases l with l|l
  · exact retained_seed_rational l i
  rcases l with l|l
  · change Fin 2 at i
    change RationalReal (twoSeed 128 i)
    fin_cases i
    · exact rr_one
    · exact rr_nat 128
  rcases l with l|l
  · change Fin 2 at i
    change RationalReal (twoSeed (lowB E O H C l.val) i)
    fin_cases i
    · exact rr_one
    · exact rational_lowB E_rational O_rational H_rational C_rational l.val
  · exact rr_one

theorem family_weight_rational (n : ℕ) (extra : Bool) : ∀ l, RationalReal (familyWeight n extra l) := by
  intro l
  rcases l with l|l
  · exact source_weight_rational _
  rcases l with l|l
  · exact rational_highMass E_rational O_rational H_rational C_rational n extra
  rcases l with l|l
  · exact rational_lowMass E_rational O_rational H_rational C_rational n extra
  · exact rr_div C_rational (rr_nat 2)

def sourceQNat : C6 → ℕ := ![256,8192,32768,2048,1,4]
lemma source_q_cast (j : C6) : (sourceQNat j:ℝ)=BDRS.Cycle.Witness24Reduced.q j := by
  fin_cases j <;> norm_num [sourceQNat,BDRS.Cycle.Witness24Reduced.q]
lemma source_q_rational (j : C6) : RationalReal (BDRS.Cycle.Witness24Reduced.q j) := by
  rw [←source_q_cast]
  exact rr_nat _
lemma source_Q_rational (n : ℕ) (j : C6) : RationalReal (BDRS.RealRotatingSix.Q BDRS.Cycle.Witness24Reduced.q n j) :=
  source_q_rational _

theorem family_input_rational (n : ℕ) (extra : Bool) (i : Rows (familyPeriod n extra)) (j : C6) :
    RationalReal (BDRS.RealRotatingSix.input BDRS.Cycle.Witness24Reduced.q
      (kernel (familyPeriod n extra) (familySeed n extra)) i j) :=
  rr_mul (family_seed_rational n extra _ _) (source_Q_rational 1 j)
theorem family_rowMass_rational (n : ℕ) (extra : Bool) (i : Rows (familyPeriod n extra)) :
    RationalReal (rowMass (familyPeriod n extra) (familyWeight n extra) i) :=
  rr_div (family_weight_rational n extra i.1) (rr_nat (periodLength (familyPeriod n extra i.1)))

#print axioms family_input_rational
#print axioms family_rowMass_rational
end
end BDRS.TwoMomentSix
