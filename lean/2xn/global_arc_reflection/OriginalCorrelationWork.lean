import PhysicalCorrelationWork
import OriginalOneSided
import TwoRowConvergenceTransfer

namespace BDRS.GlobalArc
open BDRS.TwoRow BDRS.TwoRow.OneSided
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J] [Nonempty J]
namespace Model
variable (P : Model J) (R : RowParameters)

/-- Arc coordinate of the deterministic scalar history of the SAME original input/start. -/
def originalWorkArc (K : Fin 2 → J → ℝ) (r : Fin 2 → ℝ) (c v : J → ℝ) (n : ℕ) : ℝ :=
  P.physicalArc R (originalScalar K r c v n)

theorem originalWorkArc_spec
    {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hv : ∀ j,0<v j)
    (hcModel : ∀ j,P.c j=c j/(∑ h,c h))
    (hkModel : ∀ j,K 0 j/K 1 j=P.physicalRatios R j)
    (hrho : R.rho=r 0/r 1) :
    (∀ n,P.originalWorkArc R K r c v (n+2)∈P.implicitInterval R) ∧
      (∀ n,P.originalWorkArc R K r c v (n+2)=
        P.implicitPair R (P.originalWorkArc R K r c v (n+1)) (P.originalWorkArc R K r c v n)) :=by
  obtain ⟨_,hx,_,_,_,hxrec⟩:=original_scalar_spec hK hr hc hv
  have htotal : (∑ j,c j)≠0 :=ne_of_gt (Finset.sum_pos (fun j _=>hc j) Finset.univ_nonempty)
  have hcEq : P.c=(fun j=>(1/(∑ h,c h))*c j) :=by
    funext j
    rw [hcModel]
    ring
  have hnorm : ∀ x y,scalarMap (P.physicalRatios R) P.c R.rho x y=
      scalarMap (P.physicalRatios R) c R.rho x y :=by
    intro x y
    rw [hcEq]
    exact scalarMap_mass_scaling _ _ _ _ _ (one_div_ne_zero htotal)
  have hkEq : (fun j=>K 0 j/K 1 j)=P.physicalRatios R :=funext hkModel
  have hrec : ∀ n,originalScalar K r c v (n+2)=
      scalarMap (P.physicalRatios R) P.c R.rho
        (originalScalar K r c v (n+1)) (originalScalar K r c v n) :=by
    intro n
    rw [hnorm]
    have hh:=hxrec n
    rw [hkEq,←hrho] at hh
    exact hh
  constructor
  · intro n
    unfold originalWorkArc
    rw [hrec]
    exact P.physicalArc_output_mem R (hx (n+1)) (hx n)
  · intro n
    unfold originalWorkArc
    rw [hrec]
    exact P.physicalArc_scalarMap R (hx (n+1)) (hx n)

/-- Every outward move of this actual original history, after its derived prefix, loses energy. -/
theorem original_outward_implicit_work
    {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hv : ∀ j,0<v j)
    (hcModel : ∀ j,P.c j=c j/(∑ h,c h))
    (hkModel : ∀ j,K 0 j/K 1 j=P.physicalRatios R j)
    (hrho : R.rho=r 0/r 1) (n : ℕ)
    {e : ℝ} (he : e=1 ∨ e=-1)
    (hz : 0≤e*(P.originalWorkArc R K r c v (n+3)-P.implicitStar R))
    (hout : 0<e*(P.originalWorkArc R K r c v (n+4)-P.originalWorkArc R K r c v (n+3))) :
    P.implicitEnergy R (P.originalWorkArc R K r c v (n+4)) (P.originalWorkArc R K r c v (n+3))<
      P.implicitEnergy R (P.originalWorkArc R K r c v (n+3)) (P.originalWorkArc R K r c v (n+2)) :=by
  have hs:=P.originalWorkArc_spec R hK hr hc hv hcModel hkModel hrho
  have hstep : P.originalWorkArc R K r c v (n+4)=
      P.implicitPair R (P.originalWorkArc R K r c v (n+3)) (P.originalWorkArc R K r c v (n+2)) :=by
    simpa only [Nat.add_assoc,Nat.reduceAdd] using hs.2 (n+2)
  rw [hstep] at hout ⊢
  exact P.actual_implicit_energy_outward R he _ _ hz hout

/-- The same original history has strict work loss at either fixed-point crossing, including a hit. -/
theorem original_crossing_implicit_work
    {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hv : ∀ j,0<v j)
    (hcModel : ∀ j,P.c j=c j/(∑ h,c h))
    (hkModel : ∀ j,K 0 j/K 1 j=P.physicalRatios R j)
    (hrho : R.rho=r 0/r 1) (n : ℕ)
    {e : ℝ} (he : e=1 ∨ e=-1)
    (hz : e*(P.originalWorkArc R K r c v (n+3)-P.implicitStar R)<0)
    (hout : 0≤e*(P.originalWorkArc R K r c v (n+4)-P.implicitStar R)) :
    P.implicitEnergy R (P.originalWorkArc R K r c v (n+4)) (P.originalWorkArc R K r c v (n+3))<
      P.implicitEnergy R (P.originalWorkArc R K r c v (n+3)) (P.originalWorkArc R K r c v (n+2)) :=by
  have hs:=P.originalWorkArc_spec R hK hr hc hv hcModel hkModel hrho
  have hstep : P.originalWorkArc R K r c v (n+4)=
      P.implicitPair R (P.originalWorkArc R K r c v (n+3)) (P.originalWorkArc R K r c v (n+2)) :=by
    simpa only [Nat.add_assoc,Nat.reduceAdd] using hs.2 (n+2)
  have hmem : P.originalWorkArc R K r c v (n+3)∈P.implicitInterval R :=by
    simpa only [Nat.add_assoc,Nat.reduceAdd] using hs.1 (n+1)
  rw [hstep] at hout ⊢
  exact P.actual_implicit_energy_crossing R he hmem _ hz hout

#print axioms originalWorkArc_spec
#print axioms original_outward_implicit_work
#print axioms original_crossing_implicit_work
end Model
end
end BDRS.GlobalArc
