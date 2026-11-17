import PhysicalImplicitGeometry

namespace BDRS.GlobalArc
open Set
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

def speedLag (_P : Model J) (e q v : ℝ) : ℝ :=q-e*v
def speedMatch (e q v : ℝ) : ℝ :=P.reflection q (P.speedLag e q v)
def speedOutput (e q v : ℝ) : ℝ :=P.arcDiagonal R (P.speedMatch e q v)
def speedDisplacement (e q v : ℝ) : ℝ :=e*(P.speedMatch e q v-q)
def speedWork (e q v : ℝ) : ℝ :=
  P.implicitPotential R (P.speedOutput R e q v)+(P.speedOutput R e q v-q)^2/2-
    P.implicitPotential R q-v^2/2
def speedCoupling (e q v : ℝ) : ℝ :=
  P.arcSlope R (P.speedMatch e q v)*(-deriv (P.reflection q) (P.speedLag e q v))

lemma orientation_sq {e : ℝ} (he : e=1 ∨ e=-1) : e^2=1 :=by rcases he with rfl|rfl <;>norm_num

lemma speedMatch_derivative (e q v : ℝ) :
    HasDerivAt (P.speedMatch e q)
      (e*(-deriv (P.reflection q) (P.speedLag e q v))) v :=by
  have hl : HasDerivAt (P.speedLag e q) (-e) v :=by
    convert (hasDerivAt_const v q).sub ((hasDerivAt_id v).const_mul e) using 1
    · funext z
      rfl
    · simp
  have hh:=(P.reflection_lag_derivative q (P.speedLag e q v)).comp v hl
  convert hh using 1
  · rfl
  · rw [←(P.reflection_lag_derivative q (P.speedLag e q v)).deriv]
    ring

lemma speedOutput_derivative (e q v : ℝ) :
    HasDerivAt (P.speedOutput R e q) (e*P.speedCoupling R e q v) v :=by
  have hh:=(P.arcDiagonal_derivative R (P.speedMatch e q v)).comp v
    (P.speedMatch_derivative e q v)
  convert hh using 1
  · rfl
  · unfold speedCoupling
    ring

lemma speedCoupling_pos (e q v : ℝ) : 0<P.speedCoupling R e q v :=
  mul_pos (P.arcSlope_pos R _) (neg_pos.2 (P.reflection_lag_bounds q _).2)

lemma speedOutput_oriented_strictMono {e : ℝ} (he : e=1 ∨ e=-1) (q : ℝ) :
    StrictMono (fun v=>e*P.speedOutput R e q v) :=by
  apply strictMono_of_hasDerivAt_pos
    (fun v=>(P.speedOutput_derivative R e q v).const_mul e)
  intro v
  have hs:=orientation_sq he
  have hp:=P.speedCoupling_pos R e q v
  nlinarith

lemma speedDisplacement_bounds {e v : ℝ} (he : e=1 ∨ e=-1) (q : ℝ) (hv : 0≤v) :
    0≤P.speedDisplacement e q v ∧ P.speedDisplacement e q v≤v :=by
  obtain ⟨theta,ht0,ht1,hmatch⟩:=P.reflection_damped q (P.speedLag e q v)
  have hs:=orientation_sq he
  have heq : P.speedDisplacement e q v=theta*v :=by
    unfold speedDisplacement speedMatch
    rw [hmatch]
    dsimp [speedLag]
    calc
      e*(q+theta*(q-(q-e*v))-q)=e^2*(theta*v) :=by ring
      _=theta*v :=by rw [hs];ring
  rw [heq]
  constructor
  · exact mul_nonneg ht0 hv
  · nlinarith

@[simp] lemma speedOutput_zero (e q : ℝ) : P.speedOutput R e q 0=P.arcDiagonal R q :=by
  simp [speedOutput,speedMatch,speedLag]

lemma speedWork_energy {e : ℝ} (he : e=1 ∨ e=-1) (q v : ℝ) :
    P.speedWork R e q v=P.implicitEnergy R (P.speedOutput R e q v) q-
      P.implicitEnergy R q (P.speedLag e q v) :=by
  have hs:=orientation_sq he
  unfold speedWork implicitEnergy speedLag
  nlinarith

/-- The finite-speed derivative uses the SAME actual inverse force and actual pair output. -/
theorem speedWork_derivative (e q v : ℝ) :
    HasDerivAt (P.speedWork R e q)
      (P.speedDisplacement e q v*P.speedCoupling R e q v-v) v :=by
  have hv:=(P.implicitPotential_derivative R
    (show P.speedOutput R e q v∈P.implicitInterval R from ⟨P.speedMatch e q v,rfl⟩)).comp v
      (P.speedOutput_derivative R e q v)
  have hk:=(((P.speedOutput_derivative R e q v).sub_const q).pow 2).div_const 2
  have hh:=((hv.add hk).sub_const (P.implicitPotential R q)).sub
    (((hasDerivAt_id v).pow 2).div_const 2)
  convert hh using 1
  · rfl
  · simp only [id_eq]
    have hforce:=P.implicitForce_at_output R (P.speedMatch e q v)
    change P.implicitForce R (P.speedOutput R e q v)=_ at hforce
    rw [hforce]
    unfold speedDisplacement speedOutput
    ring

theorem speedWork_derivative_ordered {e v : ℝ} (he : e=1 ∨ e=-1)
    (q : ℝ) (hv : 0≤v)
    (horder : P.speedOutput R e q v∈uIcc (P.speedMatch e q v) (P.speedLag e q v)) :
    deriv (P.speedWork R e q) v≤-(1-R.correlationRate)*v :=by
  rw [(P.speedWork_derivative R e q v).deriv]
  have hw:=P.speedDisplacement_bounds he q hv
  have hc:=(P.actual_ordered_coupled_slope R q (P.speedLag e q v) horder).2
  change P.speedCoupling R e q v≤R.correlationRate at hc
  have hh:=mul_le_mul hw.2 hc (P.speedCoupling_pos R e q v).le hv
  nlinarith

/-- Ordered finite-speed intervals have a quantitatively decreasing compensated work. -/
theorem speedWork_interval_bound {e : ℝ} (he : e=1 ∨ e=-1) (q : ℝ)
    {a b : ℝ} (ha : 0≤a) (hab : a≤b)
    (horder : ∀ v∈Icc a b,P.speedOutput R e q v∈uIcc (P.speedMatch e q v) (P.speedLag e q v)) :
    P.speedWork R e q b≤P.speedWork R e q a-
      (1-R.correlationRate)*(b^2-a^2)/2 :=by
  let W:=fun v=>P.speedWork R e q v+(1-R.correlationRate)*v^2/2
  have hd : ∀ v,HasDerivAt W
      (deriv (P.speedWork R e q) v+(1-R.correlationRate)*v) v :=by
    intro v
    have hh:=(P.speedWork_derivative R e q v).add
      ((((hasDerivAt_id v).pow 2).const_mul (1-R.correlationRate)).div_const 2)
    convert hh using 1
    · rfl
    · rw [(P.speedWork_derivative R e q v).deriv]
      simp only [id_eq]
      ring
  have hm : AntitoneOn W (Icc a b) :=by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
      (fun v _=>(hd v).continuousAt.continuousWithinAt)
      (fun v _=>(hd v).differentiableAt.differentiableWithinAt)
    intro v hv
    have hv' : v∈Ioo a b :=by simpa using hv
    rw [(hd v).deriv]
    have hh:=P.speedWork_derivative_ordered R he q (ha.trans hv'.1.le)
      (horder v ⟨hv'.1.le,hv'.2.le⟩)
    linarith
  have hh:=hm (left_mem_Icc.2 hab) (right_mem_Icc.2 hab) hab
  dsimp [W] at hh
  linarith

#print axioms speedOutput_oriented_strictMono
#print axioms speedWork_derivative
#print axioms speedWork_derivative_ordered
#print axioms speedWork_interval_bound
end Model
end
end BDRS.GlobalArc
