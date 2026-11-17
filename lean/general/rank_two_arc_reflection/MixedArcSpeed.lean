import MixedArcResponse
import PhysicalCorrelationWork

namespace BDRS.RankTwoArc
open BDRS.GlobalArc BDRS.GlobalArc.Model Set
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Response
variable (R : Response) (P : GlobalArc.Model J)

def speedOutput (e q v : ℝ) : ℝ:=R.arcDiagonal P (P.speedMatch e q v)
def speedCoupling (e q v : ℝ) : ℝ:=
  R.arcSlope P (P.speedMatch e q v)*(-deriv (P.reflection q) (P.speedLag e q v))

lemma speedOutput_derivative (e q v : ℝ) :
    HasDerivAt (R.speedOutput P e q) (e*R.speedCoupling P e q v) v :=by
  have hh:=(R.arcDiagonal_derivative P (P.speedMatch e q v)).comp v (P.speedMatch_derivative e q v)
  convert hh using 1
  · rfl
  · unfold speedCoupling
    ring

lemma speedCoupling_pos (e q v : ℝ) : 0<R.speedCoupling P e q v :=
  mul_pos (R.arcSlope_pos P _) (neg_pos.2 (P.reflection_lag_bounds q _).2)

lemma speedOutput_oriented_strictMono {e : ℝ} (he : e=1 ∨ e=-1) (q : ℝ) :
    StrictMono (fun v=>e*R.speedOutput P e q v) :=by
  apply strictMono_of_hasDerivAt_pos (fun v=>(R.speedOutput_derivative P e q v).const_mul e)
  intro v
  have hs:=GlobalArc.Model.orientation_sq he
  have hp:=R.speedCoupling_pos P e q v
  nlinarith

lemma speedOutput_oriented_mono {e : ℝ} (he : e=1 ∨ e=-1) (q : ℝ)
    {a b : ℝ} (hab : a≤b) : e*R.speedOutput P e q a≤e*R.speedOutput P e q b :=
  (R.speedOutput_oriented_strictMono P he q).monotone hab

@[simp] lemma speedOutput_zero (e q : ℝ) : R.speedOutput P e q 0=R.arcDiagonal P q :=by
  simp [speedOutput,GlobalArc.Model.speedMatch,GlobalArc.Model.speedLag]

lemma speedOutput_from_pair {e : ℝ} (he : e=1 ∨ e=-1) (q r : ℝ) :
    R.speedOutput P e q (e*(q-r))=R.implicitPair P q r :=by
  unfold speedOutput GlobalArc.Model.speedMatch implicitPair
  rw [P.speedLag_from_pair he]

lemma speedOutput_threshold {e : ℝ} (he : e=1 ∨ e=-1) (q target : ℝ)
    {v : ℝ} (hv : 0≤v) (h0 : e*R.speedOutput P e q 0≤e*target)
    (h1 : e*target≤e*R.speedOutput P e q v) :
    ∃ a∈Icc (0:ℝ) v,R.speedOutput P e q a=target :=by
  have hc : Continuous (fun u=>e*R.speedOutput P e q u) :=
    continuous_iff_continuousAt.2 (fun u=>((R.speedOutput_derivative P e q u).const_mul e).continuousAt)
  obtain ⟨a,ha,heq⟩:=intermediate_value_Icc hv hc.continuousOn ⟨h0,h1⟩
  refine ⟨a,ha,?_⟩
  rcases he with rfl|rfl <;>linarith

#print axioms speedOutput_derivative
#print axioms speedOutput_threshold
end Response
end
end BDRS.RankTwoArc
