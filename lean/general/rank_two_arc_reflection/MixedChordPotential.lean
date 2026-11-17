import MixedChordKernelWork

namespace BDRS.RankTwoArc
open BDRS.GlobalArc BDRS.GlobalArc.Model Set
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Response
variable (R : Response) (P : GlobalArc.Model J)

/-- NEW projected-chord force; it is not the old inverse displacement. -/
def chordForce (q : ℝ) : ℝ :=P.chordProjection q (R.implicitInverse P q) q
def chordPotential (q : ℝ) : ℝ :=∫ s in R.implicitStar P..q,R.chordForce P s
def chordEnergy (q r : ℝ) : ℝ :=R.chordPotential P q+P.chordKinetic q r

lemma implicitInverse_continuousAt {q : ℝ} (hq : q∈R.implicitInterval P) :
    ContinuousAt (R.implicitInverse P) q :=
  increasingInverse_continuousAt (R.arcDiagonal_strictMono P) (R.arcDiagonal_continuous P) hq

lemma implicitInverse_strictMonoOn : StrictMonoOn (R.implicitInverse P) (R.implicitInterval P) :=by
  intro a ha b hb hab
  apply (R.arcDiagonal_strictMono P).lt_iff_lt.1
  rwa [R.apply_implicitInverse P ha,R.apply_implicitInverse P hb]

lemma chordForce_continuousAt {q : ℝ} (hq : q∈R.implicitInterval P) :
    ContinuousAt (R.chordForce P) q :=by
  have hi:=R.implicitInverse_continuousAt P hq
  have ht : ContinuousAt (fun t : ℝ=>(t,R.implicitInverse P t,t)) q :=
    continuousAt_id.prodMk (hi.prodMk continuousAt_id)
  exact ContinuousAt.comp (f:=fun t : ℝ=>(t,R.implicitInverse P t,t))
    (g:=fun p : ℝ × ℝ × ℝ=>P.chordProjection p.1 p.2.1 p.2.2)
    P.chordProjection_continuous.continuousAt ht

lemma chordForce_continuousOn : ContinuousOn (R.chordForce P) (R.implicitInterval P) :=
  fun _ hq=>(R.chordForce_continuousAt P hq).continuousWithinAt

lemma chordPotential_derivative {q : ℝ} (hq : q∈R.implicitInterval P) :
    HasDerivAt (R.chordPotential P) (R.chordForce P q) q :=by
  have hsub : uIcc (R.implicitStar P) q⊆R.implicitInterval P :=
    (R.implicitInterval_ordConnected P).uIcc_subset (R.implicitStar_mem P) hq
  have hi : IntervalIntegrable (R.chordForce P) MeasureTheory.volume (R.implicitStar P) q :=
    ((R.chordForce_continuousOn P).mono hsub).intervalIntegrable
  exact intervalIntegral.integral_hasDerivAt_right hi
    ((R.chordForce_continuousOn P).stronglyMeasurableAtFilter (R.implicitInterval_open P) q hq)
    (R.chordForce_continuousAt P hq)

lemma chordForce_at_output (q : ℝ) :
    R.chordForce P (R.arcDiagonal P q)=P.chordProjection (R.arcDiagonal P q) q (R.arcDiagonal P q) :=by
  unfold chordForce
  rw [R.implicitInverse_apply P]

lemma chordForce_pos {q : ℝ} (hq : q∈R.implicitInterval P) (hz : R.implicitStar P<q) :
    0<R.chordForce P q :=by
  have hh:=R.implicitForce_pos P hq hz
  change 0<R.implicitInverse P q-q at hh
  exact P.chordProjection_pos (by linarith) q

lemma chordForce_neg {q : ℝ} (hq : q∈R.implicitInterval P) (hz : q<R.implicitStar P) :
    R.chordForce P q<0 :=by
  have hh:=R.implicitForce_neg P hq hz
  change R.implicitInverse P q-q<0 at hh
  exact P.chordProjection_neg (by linarith) q

@[simp] lemma chordPotential_star : R.chordPotential P (R.implicitStar P)=0 :=by
  simp [chordPotential]

lemma chordPotential_continuousOn : ContinuousOn (R.chordPotential P) (R.implicitInterval P) :=
  fun _ hq=>(R.chordPotential_derivative P hq).continuousAt.continuousWithinAt

lemma chordPotential_pos {q : ℝ} (hq : q∈R.implicitInterval P) (hne : q≠R.implicitStar P) :
    0<R.chordPotential P q :=by
  rcases lt_or_gt_of_ne hne with hqz|hzq
  · have hsub : Icc q (R.implicitStar P)⊆R.implicitInterval P :=
      (R.implicitInterval_ordConnected P).out hq (R.implicitStar_mem P)
    have hm : StrictAntiOn (R.chordPotential P) (Icc q (R.implicitStar P)) :=by
      apply strictAntiOn_of_deriv_neg (convex_Icc _ _) ((R.chordPotential_continuousOn P).mono hsub)
      intro t ht
      have ht' : t∈Ioo q (R.implicitStar P) :=by simpa using ht
      rw [(R.chordPotential_derivative P (hsub ⟨ht'.1.le,ht'.2.le⟩)).deriv]
      exact R.chordForce_neg P (hsub ⟨ht'.1.le,ht'.2.le⟩) ht'.2
    have hh:=hm (left_mem_Icc.2 hqz.le) (right_mem_Icc.2 hqz.le) hqz
    simpa only [R.chordPotential_star P] using hh
  · have hsub : Icc (R.implicitStar P) q⊆R.implicitInterval P :=
      (R.implicitInterval_ordConnected P).out (R.implicitStar_mem P) hq
    have hm : StrictMonoOn (R.chordPotential P) (Icc (R.implicitStar P) q) :=by
      apply strictMonoOn_of_deriv_pos (convex_Icc _ _) ((R.chordPotential_continuousOn P).mono hsub)
      intro t ht
      have ht' : t∈Ioo (R.implicitStar P) q :=by simpa using ht
      rw [(R.chordPotential_derivative P (hsub ⟨ht'.1.le,ht'.2.le⟩)).deriv]
      exact R.chordForce_pos P (hsub ⟨ht'.1.le,ht'.2.le⟩) ht'.1
    have hh:=hm (left_mem_Icc.2 hzq.le) (right_mem_Icc.2 hzq.le) hzq
    simpa only [R.chordPotential_star P] using hh

lemma chordPotential_nonneg {q : ℝ} (hq : q∈R.implicitInterval P) : 0≤R.chordPotential P q :=by
  by_cases he : q=R.implicitStar P
  · rw [he,R.chordPotential_star P]
  · exact (R.chordPotential_pos P hq he).le

lemma chordEnergy_nonneg {q : ℝ} (hq : q∈R.implicitInterval P) (r : ℝ) :
    0≤R.chordEnergy P q r :=add_nonneg (R.chordPotential_nonneg P hq) (P.chordKinetic_nonneg q r)

/-- Exact potential/chord matching for a fixed current; only valid inverse-domain points are used. -/
lemma chordEnergy_output_derivative (q : ℝ) {s : ℝ} (hs : s∈R.implicitInterval P) :
    HasDerivAt (fun t=>R.chordEnergy P t q)
      (P.chordProjection q (R.implicitInverse P s) s) s :=by
  have hh:=(R.chordPotential_derivative P hs).add (P.chordKinetic_derivative_first s q)
  convert hh using 1
  · rfl
  · unfold chordForce
    have ht:=P.chordProjection_add q s (R.implicitInverse P s) s
    linarith

#print axioms chordForce_at_output
#print axioms chordPotential_derivative
#print axioms chordPotential_pos
#print axioms chordEnergy_output_derivative
end Response
end
end BDRS.RankTwoArc
