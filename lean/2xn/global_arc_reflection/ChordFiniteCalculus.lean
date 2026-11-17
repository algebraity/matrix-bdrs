import ChordCurve

namespace BDRS.GlobalArc
open Set
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

def chordProjection (a b t : ℝ) : ℝ :=
  ∑ j,P.c j*(P.columnCurve b j-P.columnCurve a j)*P.unitTangent t j
def chordKinetic (q r : ℝ) : ℝ :=∑ j,P.c j*(P.columnCurve q j-P.columnCurve r j)^2/2

@[simp] lemma chordProjection_self (a t : ℝ) : P.chordProjection a a t=0 :=by
  simp [chordProjection]

lemma chordProjection_reverse (a b t : ℝ) : P.chordProjection b a t=-P.chordProjection a b t :=by
  unfold chordProjection
  rw [←Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma chordProjection_add (a b c t : ℝ) :
    P.chordProjection a b t+P.chordProjection b c t=P.chordProjection a c t :=by
  unfold chordProjection
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma chordProjection_right_derivative (a b t : ℝ) :
    HasDerivAt (fun s=>P.chordProjection a s t) (P.tangentKernel b t) b :=by
  have hh:=HasDerivAt.fun_sum (u:=Finset.univ)
    (fun j _=>(((P.columnCurve_derivative b j).sub_const (P.columnCurve a j)).mul_const
      (P.unitTangent t j)).const_mul (P.c j))
  convert hh using 1
  · funext s
    unfold chordProjection
    apply Finset.sum_congr rfl
    intro j _
    ring
  · unfold tangentKernel
    apply Finset.sum_congr rfl
    intro j _
    ring

lemma chordProjection_left_derivative (a b t : ℝ) :
    HasDerivAt (fun s=>P.chordProjection s b t) (-P.tangentKernel a t) a :=by
  have hh:=(P.chordProjection_right_derivative b a t).neg
  convert hh using 1
  funext s
  exact P.chordProjection_reverse b s t

lemma chordProjection_continuous :
    Continuous (fun p : ℝ × ℝ × ℝ=>P.chordProjection p.1 p.2.1 p.2.2) :=by
  apply continuous_finset_sum
  intro j _
  exact (continuous_const.mul (((P.columnCurve_continuous j).comp (continuous_fst.comp continuous_snd)).sub
    ((P.columnCurve_continuous j).comp continuous_fst))).mul
      ((P.unitTangent_continuous j).comp (continuous_snd.comp continuous_snd))

lemma tangentKernel_right_continuous (t : ℝ) : Continuous (fun z=>P.tangentKernel z t) :=by
  unfold tangentKernel
  apply continuous_finsetSum
  intro j _
  exact (continuous_const.mul (P.unitTangent_continuous j)).mul continuous_const

theorem chordProjection_integral (a b t : ℝ) :
    P.chordProjection a b t=∫ z in a..b,P.tangentKernel z t :=by
  have hh:=intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun z _=>P.chordProjection_right_derivative a z t)
    ((P.tangentKernel_right_continuous t).intervalIntegrable a b)
  simpa only [P.chordProjection_self,sub_zero] using hh.symm

lemma chordProjection_strictMono (a t : ℝ) : StrictMono (fun b=>P.chordProjection a b t) :=
  strictMono_of_hasDerivAt_pos (fun b=>P.chordProjection_right_derivative a b t)
    (fun b=>P.tangentKernel_pos b t)

lemma chordProjection_pos {a b : ℝ} (hab : a<b) (t : ℝ) : 0<P.chordProjection a b t :=by
  have hh:=P.chordProjection_strictMono a t hab
  simpa only [P.chordProjection_self] using hh

lemma chordProjection_neg {a b : ℝ} (hab : b<a) (t : ℝ) : P.chordProjection a b t<0 :=by
  have hh:=P.chordProjection_strictMono a t hab
  simpa only [P.chordProjection_self] using hh

lemma chordKinetic_symm (q r : ℝ) : P.chordKinetic q r=P.chordKinetic r q :=by
  unfold chordKinetic
  apply Finset.sum_congr rfl
  intro j _
  ring

@[simp] lemma chordKinetic_self (q : ℝ) : P.chordKinetic q q=0 :=by simp [chordKinetic]

lemma chordKinetic_nonneg (q r : ℝ) : 0≤P.chordKinetic q r :=by
  exact Finset.sum_nonneg (fun j _=>div_nonneg (mul_nonneg (P.c_pos j).le (sq_nonneg _)) (by norm_num))

lemma chordKinetic_eq_zero_iff (q r : ℝ) : P.chordKinetic q r=0 ↔ q=r :=by
  constructor
  · intro hzero
    apply P.columnCurve_injective
    funext j
    have hsingle:=Finset.single_le_sum (fun i _=>div_nonneg
      (mul_nonneg (P.c_pos i).le (sq_nonneg (P.columnCurve q i-P.columnCurve r i)))
      (by norm_num : (0:ℝ)≤2)) (Finset.mem_univ j)
    change P.c j*(P.columnCurve q j-P.columnCurve r j)^2/2≤P.chordKinetic q r at hsingle
    rw [hzero] at hsingle
    by_contra hne
    have hp:=div_pos (mul_pos (P.c_pos j) (sq_pos_of_ne_zero (sub_ne_zero.2 hne))) (by norm_num : (0:ℝ)<2)
    linarith
  · intro h
    rw [h,P.chordKinetic_self]

lemma chordKinetic_pos {q r : ℝ} (hne : q≠r) : 0<P.chordKinetic q r :=by
  have hz : P.chordKinetic q r≠0 :=fun h=>hne ((P.chordKinetic_eq_zero_iff q r).1 h)
  exact lt_of_le_of_ne (P.chordKinetic_nonneg q r) hz.symm

lemma chordKinetic_derivative_first (q r : ℝ) :
    HasDerivAt (fun s=>P.chordKinetic s r) (P.chordProjection r q q) q :=by
  have hh:=HasDerivAt.fun_sum (u:=Finset.univ)
    (fun j _=>((((P.columnCurve_derivative q j).sub_const (P.columnCurve r j)).pow 2).const_mul
      (P.c j)).div_const 2)
  convert hh using 1
  · rfl
  · unfold chordProjection
    apply Finset.sum_congr rfl
    intro j _
    simp only [Nat.reduceSub,pow_one]
    ring

lemma chordKinetic_derivative_second (q r : ℝ) :
    HasDerivAt (fun s=>P.chordKinetic q s) (-P.chordProjection r q r) r :=by
  have hh:=P.chordKinetic_derivative_first r q
  rw [P.chordProjection_reverse r q r] at hh
  convert hh using 1
  funext s
  exact P.chordKinetic_symm q s

lemma chordKinetic_continuous : Continuous (fun p : ℝ × ℝ=>P.chordKinetic p.1 p.2) :=by
  apply continuous_finset_sum
  intro j _
  exact (continuous_const.mul ((((P.columnCurve_continuous j).comp continuous_fst).sub
    ((P.columnCurve_continuous j).comp continuous_snd)).pow 2)).div_const 2

#print axioms chordProjection_integral
#print axioms chordKinetic_eq_zero_iff
#print axioms chordKinetic_derivative_first
#print axioms chordKinetic_derivative_second
end Model
end
end BDRS.GlobalArc
