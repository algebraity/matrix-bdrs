import ArcEffectiveInput
import ArcHilbertArc

namespace BDRS.GlobalArc
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

def arcPoint (q : ℝ) : ℝ := Real.exp (P.arcIso.symm q)-1
def coordinate (t : ℝ) : ℝ := P.hilbertArc (Real.log (1+t))
def reflection (q r : ℝ) : ℝ := P.coordinate (P.matched (P.arcPoint q) (P.arcPoint r))

lemma arcPoint_domain (q : ℝ) : -1<P.arcPoint q := by
  unfold arcPoint
  linarith [Real.exp_pos (P.arcIso.symm q)]

lemma speed_as_G (w : ℝ) :
    P.speed w=Real.exp w*Real.sqrt (P.G (Real.exp w-1)) := by
  unfold speed varianceW
  rw [Real.sqrt_mul (sq_nonneg (Real.exp w)),Real.sqrt_sq_eq_abs,
    abs_of_pos (Real.exp_pos w)]

@[simp] lemma coordinate_arcPoint (q : ℝ) : P.coordinate (P.arcPoint q)=q := by
  unfold coordinate arcPoint
  have he : 1+(Real.exp (P.arcIso.symm q)-1)=Real.exp (P.arcIso.symm q) := by ring
  rw [he,Real.log_exp]
  exact P.arcIso.apply_symm_apply q

lemma arcPoint_coordinate {t : ℝ} (ht : -1<t) : P.arcPoint (P.coordinate t)=t := by
  unfold arcPoint coordinate
  change Real.exp (P.arcIso.symm (P.arcIso (Real.log (1+t))))-1=t
  rw [P.arcIso.symm_apply_apply,Real.exp_log (by linarith : 0<1+t)]
  ring

lemma arcPoint_derivative (q : ℝ) :
    HasDerivAt P.arcPoint (1/Real.sqrt (P.G (P.arcPoint q))) q := by
  have hh:=((Real.hasDerivAt_exp (P.arcIso.symm q)).comp q
    (P.arcIso_inverse_derivative q)).sub_const 1
  convert hh using 1
  · rfl
  · rw [P.speed_as_G]
    unfold arcPoint
    field_simp [Real.exp_ne_zero (P.arcIso.symm q),
      ne_of_gt (Real.sqrt_pos.2 (P.G_pos (P.arcPoint_domain q)))]

lemma coordinate_derivative {t : ℝ} (ht : -1<t) :
    HasDerivAt P.coordinate (Real.sqrt (P.G t)) t := by
  have hp : 0<1+t := by linarith
  have hlog : HasDerivAt (fun u : ℝ=>Real.log (1+u)) (1/(1+t)) t := by
    convert (((hasDerivAt_id t).const_add 1).log (ne_of_gt hp)) using 1 <;>simp
  have hh:=(P.hilbertArc_derivative (Real.log (1+t))).comp t hlog
  convert hh using 1
  · rfl
  · have he : Real.exp (Real.log (1+t))-1=t := by rw [Real.exp_log hp];ring
    rw [P.speed_as_G,he,Real.exp_log hp]
    field_simp

@[simp] lemma reflection_self (q : ℝ) : P.reflection q q=q := by
  unfold reflection
  rw [P.matched_self (P.arcPoint_domain q),P.coordinate_arcPoint]

/-- Every factor is derived from the actual mean inverse and arc inverse. -/
theorem reflection_lag_derivative (q r : ℝ) :
    HasDerivAt (P.reflection q)
      (-P.G (P.arcPoint q)/
        ((P.tiltNormalizer (P.arcPoint q) (P.arcPoint r)
          (P.matched (P.arcPoint q) (P.arcPoint r)))^2*
          Real.sqrt (P.G (P.matched (P.arcPoint q) (P.arcPoint r)))*
          Real.sqrt (P.G (P.arcPoint r)))) r := by
  let x:=P.arcPoint q
  let y:=P.arcPoint r
  let R:=P.matched x y
  have hx : -1<x := P.arcPoint_domain q
  have hy : -1<y := P.arcPoint_domain r
  have hR : -1<R := P.matched_domain x y
  have hh:=(P.coordinate_derivative hR).comp r
    ((P.matched_lag_derivative hx hy).comp r (P.arcPoint_derivative r))
  convert hh using 1
  · rfl
  · have hD:=P.tiltNormalizer_pos hx hy hR
    have hGR:=P.G_pos hR
    have hGy:=P.G_pos hy
    have hsR:=Real.sqrt_pos.2 hGR
    have hsy:=Real.sqrt_pos.2 hGy
    dsimp [x,y,R] at *
    field_simp [ne_of_gt hD,ne_of_gt hGR,ne_of_gt hsR,ne_of_gt hsy]
    ring_nf
    rw [Real.sq_sqrt hGR.le]

#print axioms coordinate_arcPoint
#print axioms arcPoint_derivative
#print axioms coordinate_derivative
#print axioms reflection_lag_derivative
end Model
end
end BDRS.GlobalArc
