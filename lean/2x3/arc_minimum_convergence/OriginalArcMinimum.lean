import PhysicalScalarConvergence
import OriginalOneSided
import TwoRowConvergenceTransfer

namespace BDRS.ArcMinimum
open BDRS.TwoRow BDRS.TwoRow.OneSided BDRS.Cycle
open Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]

/-- All positive starts of the SAME original matrix in the aligned three-class family.
Every model link is a literal equality of the given kernel, marginals and finite sums. -/
theorem original_converges (P : GlobalArc.Model J) (T : ThreeSupport P)
    (R : GlobalArc.RowParameters)
    {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hv : ∀ j,0<v j)
    (hcModel : ∀ j,P.c j=c j/(∑ h,c h))
    (hkModel : ∀ j,K 0 j/K 1 j=P.physicalRatios R j)
    (hrho : R.rho=r 0/r 1)
    {star : ℝ} (hs : 0<star)
    (hbalance : (∑ j,P.c j*(P.physicalRatios R j*star)/(1+P.physicalRatios R j*star))=
      R.rho/(1+R.rho))
    (halign : (1+(R.low+R.width)*star)/(1+R.low*star)=
      T.mass 2*(1-T.middle)/(T.mass 0*T.middle)) :
    ∃ a : Fin 2 → ℝ,∃ b : J → ℝ,
      (∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n=>((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j=>a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) := by
  letI : Nonempty J:=⟨P.zeroIndex⟩
  obtain ⟨hQ,hx,hstep,hseed,himage,hxrec⟩:=original_scalar_spec hK hr hc hv
  have htotal : (∑ j,c j)≠0 :=
    ne_of_gt (Finset.sum_pos (fun j _=>hc j) Finset.univ_nonempty)
  have hcEq : P.c=(fun j=>(1/(∑ h,c h))*c j) := by
    funext j
    rw [hcModel]
    ring
  have hnorm : ∀ x y,scalarMap (P.physicalRatios R) P.c R.rho x y=
      scalarMap (P.physicalRatios R) c R.rho x y := by
    intro x y
    rw [hcEq]
    exact scalarMap_mass_scaling _ _ _ _ _ (one_div_ne_zero htotal)
  have hkEq : (fun j=>K 0 j/K 1 j)=P.physicalRatios R := funext hkModel
  have hrec : ∀ n,originalScalar K r c v (n+2)=
      scalarMap (P.physicalRatios R) P.c R.rho
        (originalScalar K r c v (n+1)) (originalScalar K r c v n) := by
    intro n
    rw [hnorm]
    have hh:=hxrec n
    rw [hkEq,←hrho] at hh
    exact hh
  have hlimit:=T.physical_history_converges R hs hbalance halign hx hrec
  exact original_converges_of_actual_scalar_limit P.zeroIndex hK hr hc hmass hv hs hlimit

#print axioms original_converges
end
end BDRS.ArcMinimum
