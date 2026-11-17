import OriginalCorrelationWork

namespace BDRS.GlobalArc
open BDRS.TwoRow BDRS.TwoRow.OneSided
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J] [Nonempty J]

/-- Every positive nonconstant finite kernel supplies the actual endpoint model; there is no
three-class, contrast, symmetry or target-balance restriction. -/
theorem positive_endpoint_model_exists {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hvar : ∃ i j,k i≠k j) :
    ∃ P : Model J,∃ R : RowParameters,
      R.rho=rho ∧ (∀ j,P.c j=c j/(∑ h,c h)) ∧ (∀ j,P.physicalRatios R j=k j) :=by
  obtain ⟨imin,_,hmin⟩:=Finset.exists_min_image Finset.univ k Finset.univ_nonempty
  obtain ⟨imax,_,hmax⟩:=Finset.exists_max_image Finset.univ k Finset.univ_nonempty
  have hlow (j : J) : k imin≤k j :=hmin j (Finset.mem_univ j)
  have hhigh (j : J) : k j≤k imax :=hmax j (Finset.mem_univ j)
  have hlt : k imin<k imax :=by
    by_contra h
    have he : k imin=k imax :=le_antisymm (hlow imax) (le_of_not_gt h)
    obtain ⟨i,j,hij⟩:=hvar
    have hi : k i=k imin :=le_antisymm (by rw [he];exact hhigh i) (hlow i)
    have hj : k j=k imin :=le_antisymm (by rw [he];exact hhigh j) (hlow j)
    exact hij (hi.trans hj.symm)
  have hw : 0<k imax-k imin :=sub_pos.2 hlt
  have htotal : 0<∑ h,c h :=Finset.sum_pos (fun j _=>hc j) Finset.univ_nonempty
  let R : RowParameters := {
    low := k imin
    width := k imax-k imin
    rho := rho
    low_pos := hk imin
    width_pos := hw
    rho_pos := hrho }
  let P : Model J:={
    c:=fun j=>c j/(∑ h,c h)
    beta:=fun j=>(k j-k imin)/(k imax-k imin)
    c_pos:=fun j=>div_pos (hc j) htotal
    mass:=by rw [←Finset.sum_div];exact div_self (ne_of_gt htotal)
    beta_nonneg:=fun j=>div_nonneg (sub_nonneg.2 (hlow j)) hw.le
    beta_le_one:=fun j=>(div_le_one hw).2 (by linarith [hhigh j])
    zeroIndex:=imin
    oneIndex:=imax
    beta_zero:=by simp
    beta_one:=div_self (ne_of_gt hw)}
  refine ⟨P,R,rfl,fun j=>rfl,?_⟩
  intro j
  dsimp [Model.physicalRatios,P,R]
  field_simp [ne_of_gt hw]
  ring

namespace Model
variable (P : Model J) (R : RowParameters)

def OriginalDirectionalWork (K : Fin 2 → J → ℝ) (r : Fin 2 → ℝ) (c v : J → ℝ) : Prop :=
  (∀ n (e : ℝ),e=1 ∨ e=-1 →
    0≤e*(P.originalWorkArc R K r c v (n+3)-P.implicitStar R) →
    0<e*(P.originalWorkArc R K r c v (n+4)-P.originalWorkArc R K r c v (n+3)) →
    P.implicitEnergy R (P.originalWorkArc R K r c v (n+4)) (P.originalWorkArc R K r c v (n+3))<
      P.implicitEnergy R (P.originalWorkArc R K r c v (n+3)) (P.originalWorkArc R K r c v (n+2))) ∧
  (∀ n (e : ℝ),e=1 ∨ e=-1 →
    e*(P.originalWorkArc R K r c v (n+3)-P.implicitStar R)<0 →
    0≤e*(P.originalWorkArc R K r c v (n+4)-P.implicitStar R) →
    P.implicitEnergy R (P.originalWorkArc R K r c v (n+4)) (P.originalWorkArc R K r c v (n+3))<
      P.implicitEnergy R (P.originalWorkArc R K r c v (n+3)) (P.originalWorkArc R K r c v (n+2)))

end Model

/-- Unrestricted unequal-row directional work for the SAME original input/start.
The only nonconstancy guard is the one required to define a positive arc variance. -/
theorem original_general_directional_work
    {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hv : ∀ j,0<v j)
    (hvar : ∃ i j,K 0 i/K 1 i≠K 0 j/K 1 j) :
    ∃ P : Model J,∃ R : RowParameters,
      R.rho=r 0/r 1 ∧ (∀ j,P.c j=c j/(∑ h,c h)) ∧
      (∀ j,P.physicalRatios R j=K 0 j/K 1 j) ∧ P.OriginalDirectionalWork R K r c v :=by
  obtain ⟨P,R,hrho,hcModel,hkModel⟩:=positive_endpoint_model_exists
    (fun j=>div_pos (hK 0 j) (hK 1 j)) hc (div_pos (hr 0) (hr 1)) hvar
  refine ⟨P,R,hrho,hcModel,hkModel,?_,?_⟩
  · intro n e he hz hout
    exact P.original_outward_implicit_work R hK hr hc hv hcModel
      (fun j=>(hkModel j).symm) hrho n he hz hout
  · intro n e he hz hout
    exact P.original_crossing_implicit_work R hK hr hc hv hcModel
      (fun j=>(hkModel j).symm) hrho n he hz hout

#print axioms positive_endpoint_model_exists
#print axioms original_general_directional_work
end
end BDRS.GlobalArc
