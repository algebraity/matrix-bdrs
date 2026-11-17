import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Tactic

namespace BDRS.TropicalCertificate
open Set Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 100000
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

def errorSeries (B : ℝ) : ℕ → ℝ
  | 0=>0
  | n+1=>B*errorSeries B n+1

def productError (B e : ℝ) : ℕ → ℝ
  | 0=>0
  | n+1=>B*productError B e n+e*B^n

def operatorPrefix (A : ℕ → E →L[ℝ] E) : ℕ → E →L[ℝ] E
  | 0=>ContinuousLinearMap.id ℝ E
  | n+1=>(A n).comp (operatorPrefix A n)

def affineStep (A : ℕ → E →L[ℝ] E) (c : ℕ → E) (n : ℕ) (x : E) : E:=
  c (n+1)+A n (x-c n)
def affinePrefix (A : ℕ → E →L[ℝ] E) (c : ℕ → E) (x : E) : ℕ → E
  | 0=>x
  | n+1=>affineStep A c n (affinePrefix A c x n)

lemma affinePrefix_formula (A : ℕ → E →L[ℝ] E) (c : ℕ → E) (x : E) (n : ℕ) :
    affinePrefix A c x n=c n+operatorPrefix A n (x-c 0) :=by
  induction n with
  | zero=>simp [affinePrefix,operatorPrefix]
  | succ n ih=>
    rw [affinePrefix,ih]
    simp [affineStep,operatorPrefix,add_sub_cancel_left]

/-- Finite local hypotheses. In particular, return invariance and contraction are NOT fields. -/
structure PrefixData (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] where
  f : E → E
  A : ℕ → E →L[ℝ] E
  center : ℕ → E
  period : ℕ
  period_pos : 0<period
  bound : ℝ
  bound_nonneg : 0≤bound
  radius : ℝ
  radius_pos : 0<radius
  phaseRadius : ℝ
  error : ℝ
  error_nonneg : 0≤error
  norm_bound : ∀ n, n<period → ‖A n‖≤bound
  center_return : center period=center 0
  zero_return : operatorPrefix A period=0
  local_error : ∀ n,n<period → ∀ x,‖x-center n‖≤phaseRadius →
    ‖f x-affineStep A center n x‖≤error
  prefix_budget : ∀ n,n≤period → bound^n*radius+error*errorSeries bound n≤phaseRadius
  value_budget : error*errorSeries bound period≤radius/2

namespace PrefixData
variable (C : PrefixData E)

lemma affineStep_lipschitz {n : ℕ} (hn : n<C.period) (x y : E) :
    ‖affineStep C.A C.center n x-affineStep C.A C.center n y‖≤C.bound*‖x-y‖ :=by
  have he : affineStep C.A C.center n x-affineStep C.A C.center n y=C.A n (x-y) :=by
    unfold affineStep
    rw [add_sub_add_left_eq_sub,←map_sub]
    congr 1
    abel
  rw [he]
  exact ((C.A n).le_opNorm _).trans
    (mul_le_mul_of_nonneg_right (C.norm_bound n hn) (norm_nonneg _))

/-- The actual prefix enters each known phase ball before its local estimate is used. -/
theorem prefix_distance {x : E} (hx : ‖x-C.center 0‖≤C.radius) :
    ∀ n,n≤C.period → ‖C.f^[n] x-C.center n‖≤C.bound^n*C.radius+C.error*errorSeries C.bound n :=by
  intro n
  induction n with
  | zero=>intro _;simpa [errorSeries] using hx
  | succ n ih=>
    intro hn
    have hnp : n<C.period :=by omega
    have hi:=ih (by omega)
    have hin : ‖C.f^[n] x-C.center n‖≤C.phaseRadius :=hi.trans (C.prefix_budget n (by omega))
    have he:=C.local_error n hnp (C.f^[n] x) hin
    have hlin : affineStep C.A C.center n (C.center n)=C.center (n+1) :=by simp [affineStep]
    have hl:=C.affineStep_lipschitz hnp (C.f^[n] x) (C.center n)
    rw [hlin] at hl
    have ht:=norm_sub_le_norm_sub_add_norm_sub (C.f (C.f^[n] x))
      (affineStep C.A C.center n (C.f^[n] x)) (C.center (n+1))
    have hb:=mul_le_mul_of_nonneg_left hi C.bound_nonneg
    rw [Function.iterate_succ_apply']
    rw [pow_succ,errorSeries]
    nlinarith

lemma prefix_in_phase {x : E} (hx : ‖x-C.center 0‖≤C.radius)
    {n : ℕ} (hn : n≤C.period) : ‖C.f^[n] x-C.center n‖≤C.phaseRadius :=
  (C.prefix_distance hx n hn).trans (C.prefix_budget n hn)

theorem affine_comparison {x : E} (hx : ‖x-C.center 0‖≤C.radius) :
    ∀ n,n≤C.period → ‖C.f^[n] x-affinePrefix C.A C.center x n‖≤C.error*errorSeries C.bound n :=by
  intro n
  induction n with
  | zero=>intro _;simp [affinePrefix,errorSeries]
  | succ n ih=>
    intro hn
    have hnp : n<C.period :=by omega
    have hi:=ih (by omega)
    have he:=C.local_error n hnp (C.f^[n] x) (C.prefix_in_phase hx (by omega))
    have hl:=C.affineStep_lipschitz hnp (C.f^[n] x) (affinePrefix C.A C.center x n)
    have ht:=norm_sub_le_norm_sub_add_norm_sub (C.f (C.f^[n] x))
      (affineStep C.A C.center n (C.f^[n] x))
      (affineStep C.A C.center n (affinePrefix C.A C.center x n))
    have hb:=mul_le_mul_of_nonneg_left hi C.bound_nonneg
    rw [Function.iterate_succ_apply',affinePrefix,errorSeries]
    nlinarith

lemma affine_return_constant (x : E) : affinePrefix C.A C.center x C.period=C.center 0 :=by
  rw [affinePrefix_formula,C.zero_return,C.center_return]
  simp

/-- The half-radius return self-map is derived from the finite local certificate. -/
theorem return_distance {x : E} (hx : ‖x-C.center 0‖≤C.radius) :
    ‖C.f^[C.period] x-C.center 0‖≤C.radius/2 :=by
  have hh:=C.affine_comparison hx C.period le_rfl
  rw [C.affine_return_constant] at hh
  exact hh.trans C.value_budget

#print axioms prefix_distance
#print axioms affine_comparison
#print axioms return_distance
end PrefixData
end
end BDRS.TropicalCertificate
