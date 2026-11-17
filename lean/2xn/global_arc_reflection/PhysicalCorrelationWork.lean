import ImplicitWorkOrder
import PhysicalScalarChart

namespace BDRS.GlobalArc
open Set
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

def implicitPair (q r : ℝ) : ℝ :=P.arcDiagonal R (P.reflection q r)
def physicalArc (X : ℝ) : ℝ :=P.hilbertArc (P.physicalW R X)

lemma implicitPair_self (q : ℝ) : P.implicitPair R q q=P.arcDiagonal R q :=by
  simp [implicitPair]

lemma implicitPair_strictAnti (q : ℝ) : StrictAnti (P.implicitPair R q) :=
  (P.arcDiagonal_strictMono R).comp_strictAnti (P.reflection_strictAnti q)

lemma incoming_oriented_positive {e : ℝ} (he : e=1 ∨ e=-1) (q r : ℝ)
    (hout : 0<e*(P.implicitPair R q r-P.arcDiagonal R q)) : 0<e*(q-r) :=by
  rcases he with rfl|rfl
  · have hr : r<q :=by
      by_contra h
      have hh:=(P.implicitPair_strictAnti R q).antitone (le_of_not_gt h)
      rw [P.implicitPair_self] at hh
      linarith
    linarith
  · have hr : q<r :=by
      by_contra h
      have hh:=(P.implicitPair_strictAnti R q).antitone (le_of_not_gt h)
      rw [P.implicitPair_self] at hh
      linarith
    linarith

lemma speedLag_from_pair {e : ℝ} (he : e=1 ∨ e=-1) (q r : ℝ) :
    P.speedLag e q (e*(q-r))=r :=by
  rcases he with rfl|rfl <;>simp [speedLag]

lemma speedOutput_from_pair {e : ℝ} (he : e=1 ∨ e=-1) (q r : ℝ) :
    P.speedOutput R e q (e*(q-r))=P.implicitPair R q r :=by
  unfold speedOutput speedMatch implicitPair
  rw [P.speedLag_from_pair he]

/-- No incoming-velocity or independent contraction premise: both are derived for the actual pair. -/
theorem actual_implicit_energy_outward {e : ℝ} (he : e=1 ∨ e=-1) (q r : ℝ)
    (hz : 0≤e*(q-P.implicitStar R))
    (hout : 0<e*(P.implicitPair R q r-q)) :
    P.implicitEnergy R (P.implicitPair R q r) q<P.implicitEnergy R q r :=by
  have hdiag : e*(P.arcDiagonal R q-q)≤0 :=by
    rcases he with rfl|rfl
    · have hq : P.implicitStar R≤q :=by linarith
      linarith [(P.arcDiagonal_toward_above R hq).2]
    · have hq : q≤P.implicitStar R :=by linarith
      linarith [(P.arcDiagonal_toward_below R hq).1]
  have hv:=P.incoming_oriented_positive R he q r (by nlinarith)
  have hh:=P.implicitWork_outward R he hv hz (by rwa [P.speedOutput_from_pair R he])
  rw [P.speedWork_energy R he,P.speedOutput_from_pair R he,P.speedLag_from_pair he] at hh
  exact sub_neg.1 hh

/-- The actual crossing statement includes a hit of the fixed point and arbitrary unequal targets. -/
theorem actual_implicit_energy_crossing {e : ℝ} (he : e=1 ∨ e=-1) {q : ℝ}
    (hq : q∈P.implicitInterval R) (r : ℝ)
    (hz : e*(q-P.implicitStar R)<0)
    (hout : 0≤e*(P.implicitPair R q r-P.implicitStar R)) :
    P.implicitEnergy R (P.implicitPair R q r) q<P.implicitEnergy R q r :=by
  have hdiag : e*(P.arcDiagonal R q-P.implicitStar R)<0 :=by
    rcases he with rfl|rfl
    · have hqz : q<P.implicitStar R :=by linarith
      linarith [(P.arcDiagonal_restoring_below R hqz).2]
    · have hqz : P.implicitStar R<q :=by linarith
      linarith [(P.arcDiagonal_restoring_above R hqz).1]
  have hv:=P.incoming_oriented_positive R he q r (by nlinarith)
  have hh:=P.implicitWork_crossing R he hq hv hz (by rwa [P.speedOutput_from_pair R he])
  rw [P.speedWork_energy R he,P.speedOutput_from_pair R he,P.speedLag_from_pair he] at hh
  exact sub_neg.1 hh

/-- Literal conjugacy for every positive scalar update with the same physical ratios and masses. -/
theorem physicalArc_scalarMap {X Y : ℝ} (hX : 0<X) (hY : 0<Y) :
    P.physicalArc R (BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho X Y)=
      P.implicitPair R (P.physicalArc R X) (P.physicalArc R Y) :=by
  unfold physicalArc
  rw [P.physicalW_scalarMap R hX hY]
  unfold implicitPair
  have hh:=P.pairOutput_factorization R
    (P.hilbertArc (P.physicalW R X)) (P.hilbertArc (P.physicalW R Y))
  have hi (w : ℝ) : P.arcIso.symm (P.hilbertArc w)=w :=P.arcIso.symm_apply_apply w
  rw [hi,hi] at hh
  unfold pairOutputW at hh
  rw [P.physicalW_chart R hX,P.physicalW_chart R hY] at hh
  exact hh

theorem physicalArc_output_mem {X Y : ℝ} (hX : 0<X) (hY : 0<Y) :
    P.physicalArc R (BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho X Y)∈
      P.implicitInterval R :=by
  rw [P.physicalArc_scalarMap R hX hY]
  exact ⟨P.reflection (P.physicalArc R X) (P.physicalArc R Y),rfl⟩

theorem physical_scalar_outward_work {X Y : ℝ} (hX : 0<X) (hY : 0<Y)
    {e : ℝ} (he : e=1 ∨ e=-1)
    (hz : 0≤e*(P.physicalArc R X-P.implicitStar R))
    (hout : 0<e*(P.physicalArc R (BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho X Y)-
      P.physicalArc R X)) :
    P.implicitEnergy R (P.physicalArc R (BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho X Y))
      (P.physicalArc R X)<P.implicitEnergy R (P.physicalArc R X) (P.physicalArc R Y) :=by
  rw [P.physicalArc_scalarMap R hX hY] at hout ⊢
  exact P.actual_implicit_energy_outward R he _ _ hz hout

theorem physical_scalar_crossing_work {X Y : ℝ} (hX : 0<X) (hY : 0<Y)
    (hq : P.physicalArc R X∈P.implicitInterval R)
    {e : ℝ} (he : e=1 ∨ e=-1)
    (hz : e*(P.physicalArc R X-P.implicitStar R)<0)
    (hout : 0≤e*(P.physicalArc R (BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho X Y)-
      P.implicitStar R)) :
    P.implicitEnergy R (P.physicalArc R (BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho X Y))
      (P.physicalArc R X)<P.implicitEnergy R (P.physicalArc R X) (P.physicalArc R Y) :=by
  rw [P.physicalArc_scalarMap R hX hY] at hout ⊢
  exact P.actual_implicit_energy_crossing R he hq _ hz hout

#print axioms actual_implicit_energy_outward
#print axioms actual_implicit_energy_crossing
#print axioms physicalArc_scalarMap
#print axioms physical_scalar_outward_work
#print axioms physical_scalar_crossing_work
end Model
end
end BDRS.GlobalArc
