import PhysicalConvergence
import OriginalOneSided
import TwoRowConvergenceTransfer

namespace BDRS.BalancedForce
open BDRS.TwoRow BDRS.TwoRow.OneSided BDRS.Cycle Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [Nonempty I]

/-- Every positive original start of the SAME two-row input converges when the
two positive target row masses are equal; column targets and contrast are free. -/
theorem original_converges_balanced {K : Fin 2 → I → ℝ} {r : Fin 2 → ℝ} {c v : I → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hbalanced : r 0=r 1) (hv : ∀ j,0<v j) :
    ∃ a : Fin 2 → ℝ,∃ b : I → ℝ,
      (∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n=>((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j=>a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) := by
  classical
  let total:=∑ j,c j
  have htotal : 0<total :=Finset.sum_pos (fun j _=>hc j) Finset.univ_nonempty
  let cp : I → ℝ:=fun j=>c j/total
  have hcp : ∀ j,0<cp j :=fun j=>div_pos (hc j) htotal
  have hcps : ∑ j,cp j=1 :=by
    change (∑ j,c j/total)=1
    rw [←Finset.sum_div]
    exact div_self (ne_of_gt htotal)
  let k : I → ℝ:=fun j=>K 0 j/K 1 j
  have hk : ∀ j,0<k j :=fun j=>div_pos (hK 0 j) (hK 1 j)
  have hrho : r 0/r 1=1 :=by rw [hbalanced,div_self (ne_of_gt (hr 1))]
  have hnorm : ∀ x y,scalarMap k cp 1 x y=scalarMap k c 1 x y :=by
    intro x y
    have he : cp=(fun j=>(1/total)*c j) :=by funext j;dsimp [cp];ring
    rw [he]
    exact scalarMap_mass_scaling _ _ _ _ _ (one_div_ne_zero (ne_of_gt htotal))
  obtain ⟨hQ,hx,hstep,hseed,himage,hxr⟩:=original_scalar_spec hK hr hc hv
  have hrec : ∀ n,originalScalar K r c v (n+2)=
      scalarMap k cp 1 (originalScalar K r c v (n+1)) (originalScalar K r c v n) :=by
    intro n
    rw [hnorm]
    have hh:=hxr n
    rw [hrho] at hh
    exact hh
  obtain ⟨s,hs,hlimit⟩:=scalar_history_converges hk hcp hcps hx hrec
  exact original_converges_of_actual_scalar_limit (Classical.arbitrary I) hK hr hc hmass hv hs hlimit

/-- Literal balanced-half target corollary, with no target-row side hypotheses. -/
theorem original_converges_balanced_half {K : Fin 2 → I → ℝ} {c v : I → ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<c j) (hv : ∀ j,0<v j) :
    ∃ a : Fin 2 → ℝ,∃ b : I → ℝ,
      (∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n=>((bdrsStep (fun _ : Fin 2=>(∑ j,c j)/2) c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j=>a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=(∑ j,c j)/2) ∧
      (∀ j,∑ i,a i*K i j*b j=c j) := by
  have htotal : 0<∑ j,c j :=Finset.sum_pos (fun j _=>hc j) Finset.univ_nonempty
  apply original_converges_balanced hK (fun _=>div_pos htotal (by norm_num)) hc ?_ rfl hv
  rw [Fin.sum_univ_two]
  ring

#print axioms original_converges_balanced
#print axioms original_converges_balanced_half
end
end BDRS.BalancedForce
