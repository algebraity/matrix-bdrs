import ChordKernelWork
import PhysicalImplicitGeometry

namespace BDRS.GlobalArc
open Set
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

/-- NEW projected-chord force; it is not the old inverse displacement. -/
def chordForce (q : ℝ) : ℝ :=P.chordProjection q (P.implicitInverse R q) q
def chordPotential (q : ℝ) : ℝ :=∫ s in P.implicitStar R..q,P.chordForce R s
def chordEnergy (q r : ℝ) : ℝ :=P.chordPotential R q+P.chordKinetic q r

lemma implicitInverse_continuousAt {q : ℝ} (hq : q∈P.implicitInterval R) :
    ContinuousAt (P.implicitInverse R) q :=
  increasingInverse_continuousAt (P.arcDiagonal_strictMono R) (P.arcDiagonal_continuous R) hq

lemma implicitInverse_strictMonoOn : StrictMonoOn (P.implicitInverse R) (P.implicitInterval R) :=by
  intro a ha b hb hab
  apply (P.arcDiagonal_strictMono R).lt_iff_lt.1
  rwa [P.apply_implicitInverse R ha,P.apply_implicitInverse R hb]

lemma chordForce_continuousAt {q : ℝ} (hq : q∈P.implicitInterval R) :
    ContinuousAt (P.chordForce R) q :=by
  have hi:=P.implicitInverse_continuousAt R hq
  have ht : ContinuousAt (fun t : ℝ=>(t,P.implicitInverse R t,t)) q :=
    continuousAt_id.prodMk (hi.prodMk continuousAt_id)
  exact ContinuousAt.comp (f:=fun t : ℝ=>(t,P.implicitInverse R t,t))
    (g:=fun p : ℝ × ℝ × ℝ=>P.chordProjection p.1 p.2.1 p.2.2)
    P.chordProjection_continuous.continuousAt ht

lemma chordForce_continuousOn : ContinuousOn (P.chordForce R) (P.implicitInterval R) :=
  fun _ hq=>(P.chordForce_continuousAt R hq).continuousWithinAt

lemma chordPotential_derivative {q : ℝ} (hq : q∈P.implicitInterval R) :
    HasDerivAt (P.chordPotential R) (P.chordForce R q) q :=by
  have hsub : uIcc (P.implicitStar R) q⊆P.implicitInterval R :=
    (P.implicitInterval_ordConnected R).uIcc_subset (P.implicitStar_mem R) hq
  have hi : IntervalIntegrable (P.chordForce R) MeasureTheory.volume (P.implicitStar R) q :=
    ((P.chordForce_continuousOn R).mono hsub).intervalIntegrable
  exact intervalIntegral.integral_hasDerivAt_right hi
    ((P.chordForce_continuousOn R).stronglyMeasurableAtFilter (P.implicitInterval_open R) q hq)
    (P.chordForce_continuousAt R hq)

lemma chordForce_at_output (q : ℝ) :
    P.chordForce R (P.arcDiagonal R q)=P.chordProjection (P.arcDiagonal R q) q (P.arcDiagonal R q) :=by
  unfold chordForce
  rw [P.implicitInverse_apply]

lemma chordForce_pos {q : ℝ} (hq : q∈P.implicitInterval R) (hz : P.implicitStar R<q) :
    0<P.chordForce R q :=by
  have hh:=P.implicitForce_pos R hq hz
  change 0<P.implicitInverse R q-q at hh
  exact P.chordProjection_pos (by linarith) q

lemma chordForce_neg {q : ℝ} (hq : q∈P.implicitInterval R) (hz : q<P.implicitStar R) :
    P.chordForce R q<0 :=by
  have hh:=P.implicitForce_neg R hq hz
  change P.implicitInverse R q-q<0 at hh
  exact P.chordProjection_neg (by linarith) q

@[simp] lemma chordPotential_star : P.chordPotential R (P.implicitStar R)=0 :=by
  simp [chordPotential]

lemma chordPotential_continuousOn : ContinuousOn (P.chordPotential R) (P.implicitInterval R) :=
  fun _ hq=>(P.chordPotential_derivative R hq).continuousAt.continuousWithinAt

lemma chordPotential_pos {q : ℝ} (hq : q∈P.implicitInterval R) (hne : q≠P.implicitStar R) :
    0<P.chordPotential R q :=by
  rcases lt_or_gt_of_ne hne with hqz|hzq
  · have hsub : Icc q (P.implicitStar R)⊆P.implicitInterval R :=
      (P.implicitInterval_ordConnected R).out hq (P.implicitStar_mem R)
    have hm : StrictAntiOn (P.chordPotential R) (Icc q (P.implicitStar R)) :=by
      apply strictAntiOn_of_deriv_neg (convex_Icc _ _) ((P.chordPotential_continuousOn R).mono hsub)
      intro t ht
      have ht' : t∈Ioo q (P.implicitStar R) :=by simpa using ht
      rw [(P.chordPotential_derivative R (hsub ⟨ht'.1.le,ht'.2.le⟩)).deriv]
      exact P.chordForce_neg R (hsub ⟨ht'.1.le,ht'.2.le⟩) ht'.2
    have hh:=hm (left_mem_Icc.2 hqz.le) (right_mem_Icc.2 hqz.le) hqz
    simpa only [P.chordPotential_star] using hh
  · have hsub : Icc (P.implicitStar R) q⊆P.implicitInterval R :=
      (P.implicitInterval_ordConnected R).out (P.implicitStar_mem R) hq
    have hm : StrictMonoOn (P.chordPotential R) (Icc (P.implicitStar R) q) :=by
      apply strictMonoOn_of_deriv_pos (convex_Icc _ _) ((P.chordPotential_continuousOn R).mono hsub)
      intro t ht
      have ht' : t∈Ioo (P.implicitStar R) q :=by simpa using ht
      rw [(P.chordPotential_derivative R (hsub ⟨ht'.1.le,ht'.2.le⟩)).deriv]
      exact P.chordForce_pos R (hsub ⟨ht'.1.le,ht'.2.le⟩) ht'.1
    have hh:=hm (left_mem_Icc.2 hzq.le) (right_mem_Icc.2 hzq.le) hzq
    simpa only [P.chordPotential_star] using hh

lemma chordPotential_nonneg {q : ℝ} (hq : q∈P.implicitInterval R) : 0≤P.chordPotential R q :=by
  by_cases he : q=P.implicitStar R
  · rw [he,P.chordPotential_star]
  · exact (P.chordPotential_pos R hq he).le

lemma chordEnergy_nonneg {q : ℝ} (hq : q∈P.implicitInterval R) (r : ℝ) :
    0≤P.chordEnergy R q r :=add_nonneg (P.chordPotential_nonneg R hq) (P.chordKinetic_nonneg q r)

/-- Exact potential/chord matching for a fixed current; only valid inverse-domain points are used. -/
lemma chordEnergy_output_derivative (q : ℝ) {s : ℝ} (hs : s∈P.implicitInterval R) :
    HasDerivAt (fun t=>P.chordEnergy R t q)
      (P.chordProjection q (P.implicitInverse R s) s) s :=by
  have hh:=(P.chordPotential_derivative R hs).add (P.chordKinetic_derivative_first s q)
  convert hh using 1
  · rfl
  · unfold chordForce
    have ht:=P.chordProjection_add q s (P.implicitInverse R s) s
    linarith

#print axioms chordForce_at_output
#print axioms chordPotential_derivative
#print axioms chordPotential_pos
#print axioms chordEnergy_output_derivative
end Model
end
end BDRS.GlobalArc
