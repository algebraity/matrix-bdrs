import ModalEnergy
import Mathlib.Analysis.SpecialFunctions.Sqrt

namespace BDRS.SymmetricComplement
open BDRS.RankTwoNeighborhood
noncomputable section
set_option maxHeartbeats 500000

def tubeR : ℝ := 11/16
def tubeRho : ℝ := 99/100
def tubeBoxCoeff : ℝ := 11/5
def tubeRatio : ℝ := tubeR/tubeRho^2

def linearPairStep (l : ℝ) (z : ℝ × ℝ) : ℝ × ℝ :=
  (2*l*z.1-l*z.2,z.1)

def basePairStep : (ℝ × ℝ) → (ℝ × ℝ) := linearPairStep tubeR
def pairPower (z : ℝ × ℝ) (n : ℕ) : ℝ × ℝ := basePairStep^[n] z
def pairQuad (z : ℝ × ℝ) : ℝ := modeEnergy0 tubeR z.1 z.2
def pairTerm (z : ℝ × ℝ) (n : ℕ) : ℝ := |(pairPower z n).1|/tubeRho^n

lemma tubeR_pos : 0<tubeR := by norm_num [tubeR]
lemma tubeR_lt_one : tubeR<1 := by norm_num [tubeR]
lemma tubeRho_pos : 0<tubeRho := by norm_num [tubeRho]
lemma tubeRho_lt_one : tubeRho<1 := by norm_num [tubeRho]
lemma tubeRatio_nonneg : 0≤tubeRatio := by norm_num [tubeRatio,tubeR,tubeRho]
lemma tubeRatio_le_one : tubeRatio≤1 := by norm_num [tubeRatio,tubeR,tubeRho]
lemma tubeBoxCoeff_pos : 0<tubeBoxCoeff := by norm_num [tubeBoxCoeff]

@[simp] lemma pairPower_zero (z : ℝ × ℝ) : pairPower z 0=z := rfl

lemma pairPower_succ (z : ℝ × ℝ) (n : ℕ) :
    pairPower z (n+1)=basePairStep (pairPower z n) :=
  Function.iterate_succ_apply' _ _ _

lemma pairPower_base (z : ℝ × ℝ) (n : ℕ) :
    pairPower (basePairStep z) n=pairPower z (n+1) := by
  exact (Function.iterate_succ_apply _ _ _).symm

lemma linearPairStep_add (l : ℝ) (z w : ℝ × ℝ) :
    linearPairStep l (z+w)=linearPairStep l z+linearPairStep l w := by
  ext <;> simp [linearPairStep] <;> ring

lemma linearPairStep_smul (l t : ℝ) (z : ℝ × ℝ) :
    linearPairStep l (t • z)=t • linearPairStep l z := by
  ext <;> simp [linearPairStep,smul_eq_mul] <;> ring

lemma pairPower_add (z w : ℝ × ℝ) (n : ℕ) :
    pairPower (z+w) n=pairPower z n+pairPower w n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [pairPower_succ,ih]
    exact linearPairStep_add tubeR _ _

lemma pairPower_smul (t : ℝ) (z : ℝ × ℝ) (n : ℕ) :
    pairPower (t • z) n=t • pairPower z n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [pairPower_succ,ih]
    exact linearPairStep_smul tubeR t _

lemma linearPairStep_decomposition (l : ℝ) (z : ℝ × ℝ) :
    linearPairStep l z=(l/tubeR) • basePairStep z+
      (1-l/tubeR) • linearPairStep 0 z := by
  ext <;> simp [linearPairStep,basePairStep,tubeR,smul_eq_mul] <;> ring

lemma pairPower_gain_decomposition (l : ℝ) (z : ℝ × ℝ) (n : ℕ) :
    pairPower (linearPairStep l z) n=
      (l/tubeR) • pairPower (basePairStep z) n+
      (1-l/tubeR) • pairPower (linearPairStep 0 z) n := by
  rw [linearPairStep_decomposition,pairPower_add,pairPower_smul,pairPower_smul]

lemma pairPower_zero_gain (z : ℝ × ℝ) (n : ℕ) :
    pairPower (linearPairStep 0 z) n=z.1 • pairPower (0,1) n := by
  have he : linearPairStep 0 z=z.1 • (0,1) := by
    ext <;> simp [linearPairStep,smul_eq_mul]
  rw [he,pairPower_smul]

lemma pairQuad_nonneg (z : ℝ × ℝ) : 0≤pairQuad z := by
  exact modeEnergy0_nonneg tubeR_pos.le tubeR_lt_one.le

lemma pairQuad_lower (z : ℝ × ℝ) : (1-tubeR)*z.1^2≤pairQuad z := by
  exact modeEnergy0_lower tubeR_pos.le (le_refl tubeR)

lemma pairQuad_base (z : ℝ × ℝ) : pairQuad (basePairStep z)=tubeR*pairQuad z := by
  exact modeEnergy0_actual_linear_step tubeR z.1 z.2

lemma pairQuad_power (z : ℝ × ℝ) (n : ℕ) :
    pairQuad (pairPower z n)=tubeR^n*pairQuad z := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pairPower_succ,pairQuad_base,ih,pow_succ]
    ring

lemma pairPower_lower (z : ℝ × ℝ) (n : ℕ) :
    (1-tubeR)*(pairPower z n).1^2≤tubeR^n*pairQuad z := by
  simpa only [pairQuad_power] using pairQuad_lower (pairPower z n)

lemma pairQuad_box_bound {B : ℝ} {z : ℝ × ℝ} (hB : 0≤B)
    (hx : |z.1|≤B) (hy : |z.2|≤B) : pairQuad z≤(1+3*tubeR)*B^2 := by
  have hx2 : z.1^2≤B^2 := by nlinarith [abs_le.1 hx]
  have hy2 : z.2^2≤B^2 := by nlinarith [abs_le.1 hy]
  have hp : |z.1*z.2|≤B*B := by
    rw [abs_mul]
    exact mul_le_mul hx hy (abs_nonneg _) hB
  have hp' := (abs_le.1 hp).1
  dsimp [pairQuad,modeEnergy0,tubeR]
  nlinarith

lemma pairTerm_nonneg (z : ℝ × ℝ) (n : ℕ) : 0≤pairTerm z n := by
  exact div_nonneg (abs_nonneg _) (pow_pos tubeRho_pos n).le

lemma tubeRatio_den (n : ℕ) : tubeRatio^n*(tubeRho^n)^2=tubeR^n := by
  have he : (tubeRho^2)^n=(tubeRho^n)^2 := by
    rw [←pow_mul,Nat.mul_comm 2 n,pow_mul]
  dsimp [tubeRatio]
  rw [div_pow,he]
  field_simp [ne_of_gt (pow_pos tubeRho_pos n)]

lemma pairTerm_quad_bound (z : ℝ × ℝ) (n : ℕ) :
    (1-tubeR)*(pairTerm z n)^2≤tubeRatio^n*pairQuad z := by
  have hp := pairPower_lower z n
  have hden : 0<(tubeRho^n)^2 := sq_pos_of_pos (pow_pos tubeRho_pos n)
  rw [pairTerm,div_pow,sq_abs,←mul_div_assoc]
  apply (div_le_iff₀ hden).2
  calc
    (1-tubeR)*(pairPower z n).1^2≤tubeR^n*pairQuad z := hp
    _ = tubeRatio^n*pairQuad z*(tubeRho^n)^2 := by rw [←tubeRatio_den n]; ring

lemma pairTerm_quad_global (z : ℝ × ℝ) (n : ℕ) :
    (1-tubeR)*(pairTerm z n)^2≤pairQuad z := by
  calc
    (1-tubeR)*(pairTerm z n)^2≤tubeRatio^n*pairQuad z := pairTerm_quad_bound z n
    _ ≤1*pairQuad z := mul_le_mul_of_nonneg_right
      (pow_le_one₀ tubeRatio_nonneg tubeRatio_le_one) (pairQuad_nonneg z)
    _ =pairQuad z := one_mul _

lemma pairTerm_bdd (z : ℝ × ℝ) : BddAbove (Set.range (pairTerm z)) := by
  refine ⟨Real.sqrt (pairQuad z/(1-tubeR)),?_⟩
  rintro _ ⟨n,rfl⟩
  have hh : (pairTerm z n)^2≤pairQuad z/(1-tubeR) :=
    (le_div_iff₀ (sub_pos.2 tubeR_lt_one)).2 (by nlinarith [pairTerm_quad_global z n])
  exact (Real.le_sqrt (pairTerm_nonneg z n) (div_nonneg
    (pairQuad_nonneg z) (sub_nonneg.2 tubeR_lt_one.le))).2 hh

@[simp] lemma pairPower_one_fst (z : ℝ × ℝ) :
    (pairPower z 1).1=tubeR*(2*z.1-z.2) := by
  simp [pairPower,basePairStep,linearPairStep]
  ring

lemma pairPower_two_fst (z : ℝ × ℝ) :
    (pairPower z 2).1=(77/64:ℝ)*z.1-(121/128:ℝ)*z.2 := by
  norm_num [pairPower,Function.iterate_succ_apply',basePairStep,linearPairStep,tubeR]
  ring

lemma pairTerm_zero_gain_bound (n : ℕ) : pairTerm (0,1) n≤tubeRho := by
  rcases lt_or_ge n 3 with hn|hn
  · interval_cases n <;>
      norm_num [pairTerm,pairPower,Function.iterate_succ_apply',basePairStep,
        linearPairStep,tubeR,tubeRho]
  · have hpow : tubeRatio^n≤tubeRatio^3 :=
      pow_le_pow_of_le_one tubeRatio_nonneg tubeRatio_le_one hn
    have hquad : pairQuad (0,1)=tubeR := by
      norm_num [pairQuad,modeEnergy0]
    have hh : (1-tubeR)*(pairTerm (0,1) n)^2≤tubeRatio^3*tubeR := by
      calc
        (1-tubeR)*(pairTerm (0,1) n)^2≤tubeRatio^n*pairQuad (0,1) :=
          pairTerm_quad_bound _ _
        _ =tubeRatio^n*tubeR := by rw [hquad]
        _ ≤tubeRatio^3*tubeR := mul_le_mul_of_nonneg_right hpow tubeR_pos.le
    have hbase : tubeRatio^3*tubeR≤(1-tubeR)*tubeRho^2 := by
      norm_num [tubeRatio,tubeR,tubeRho]
    have hsq : (pairTerm (0,1) n)^2≤tubeRho^2 :=
      le_of_mul_le_mul_left (hh.trans hbase) (sub_pos.2 tubeR_lt_one)
    exact (sq_le_sq₀ (pairTerm_nonneg _ _) tubeRho_pos.le).1 hsq

lemma pairTerm_box_bound {B : ℝ} {z : ℝ × ℝ} (hB : 0≤B)
    (hx : |z.1|≤B) (hy : |z.2|≤B) (n : ℕ) : pairTerm z n≤tubeBoxCoeff*B := by
  rcases lt_or_ge n 3 with hn|hn
  · interval_cases n
    · simp only [pairTerm,pairPower_zero,pow_zero,div_one]
      have hcoef : 1≤tubeBoxCoeff := by norm_num [tubeBoxCoeff]
      exact hx.trans (by nlinarith)
    · have hbare : |2*z.1-z.2|≤3*B := by
        calc
          |2*z.1-z.2|≤|2*z.1|+|z.2| := abs_sub _ _
          _ =2*|z.1|+|z.2| := by rw [abs_mul]; norm_num
          _ ≤3*B := by linarith
      rw [pairTerm,pairPower_one_fst,pow_one,abs_mul,abs_of_pos tubeR_pos]
      apply (div_le_iff₀ tubeRho_pos).2
      have hcoef : 3*tubeR≤tubeBoxCoeff*tubeRho := by
        norm_num [tubeR,tubeBoxCoeff,tubeRho]
      calc
        tubeR*|2*z.1-z.2|≤tubeR*(3*B) := mul_le_mul_of_nonneg_left hbare tubeR_pos.le
        _ ≤tubeBoxCoeff*B*tubeRho := by
          nlinarith [mul_le_mul_of_nonneg_right hcoef hB]
    · have hnum : |(77/64:ℝ)*z.1-(121/128:ℝ)*z.2|≤(275/128:ℝ)*B := by
        calc
          |(77/64:ℝ)*z.1-(121/128:ℝ)*z.2|
              ≤|(77/64:ℝ)*z.1|+|(121/128:ℝ)*z.2| := abs_sub _ _
          _ =(77/64:ℝ)*|z.1|+(121/128:ℝ)*|z.2| := by
            rw [abs_mul,abs_mul]; norm_num
          _ ≤(275/128:ℝ)*B := by linarith
      rw [pairTerm,pairPower_two_fst]
      apply (div_le_iff₀ (pow_pos tubeRho_pos 2)).2
      have hcoef : (275/128:ℝ)≤tubeBoxCoeff*tubeRho^2 := by
        norm_num [tubeBoxCoeff,tubeRho]
      exact hnum.trans (by nlinarith [mul_le_mul_of_nonneg_right hcoef hB])
  · have hr : 0≤tubeR := tubeR_pos.le
    have hpow : tubeRatio^n≤tubeRatio^3 :=
      pow_le_pow_of_le_one tubeRatio_nonneg tubeRatio_le_one hn
    have hcoef : tubeRatio^3*(1+3*tubeR)≤(1-tubeR)*tubeBoxCoeff^2 := by
      norm_num [tubeRatio,tubeR,tubeRho,tubeBoxCoeff]
    have hh : (1-tubeR)*(pairTerm z n)^2≤(1-tubeR)*(tubeBoxCoeff*B)^2 := by
      calc
        (1-tubeR)*(pairTerm z n)^2≤tubeRatio^n*pairQuad z := pairTerm_quad_bound _ _
        _ ≤tubeRatio^n*((1+3*tubeR)*B^2) := mul_le_mul_of_nonneg_left
          (pairQuad_box_bound hB hx hy) (pow_nonneg tubeRatio_nonneg n)
        _ ≤tubeRatio^3*((1+3*tubeR)*B^2) := mul_le_mul_of_nonneg_right hpow (by positivity)
        _ ≤(1-tubeR)*(tubeBoxCoeff*B)^2 := by
          nlinarith [mul_le_mul_of_nonneg_right hcoef (sq_nonneg B)]
    have hsq : (pairTerm z n)^2≤(tubeBoxCoeff*B)^2 :=
      le_of_mul_le_mul_left hh (sub_pos.2 tubeR_lt_one)
    exact (sq_le_sq₀ (pairTerm_nonneg _ _) (mul_nonneg tubeBoxCoeff_pos.le hB)).1 hsq

#print axioms pairQuad_power
#print axioms pairTerm_bdd
#print axioms pairPower_gain_decomposition
#print axioms pairTerm_zero_gain_bound
#print axioms pairTerm_box_bound
end
end BDRS.SymmetricComplement
