import Mathlib.Topology.ClusterPt
import Mathlib.Dynamics.FixedPoints.Topology
import Mathlib.Topology.Instances.Nat

namespace BDRS.SymmetricComplement
open Set Filter Function
open scoped Topology

/-- One actual cluster point whose orbit approaches the local attractor
forces finite entry of the original orbit. No compactness-only conclusion,
limit-set classification or supplied original entry is used. -/
theorem attracted_cluster_implies_attraction {X : Type*} [TopologicalSpace X]
    {F : X → X} {star p x : X} {U : Set X}
    (hF : Continuous F) (hU : IsOpen U) (hstar : star∈U)
    (hbasin : ∀ y∈U,Tendsto (fun n : ℕ => F^[n] y) atTop (𝓝 star))
    (hcluster : MapClusterPt x atTop (fun n : ℕ => F^[n] p))
    (hx : Tendsto (fun n : ℕ => F^[n] x) atTop (𝓝 star)) :
    Tendsto (fun n : ℕ => F^[n] p) atTop (𝓝 star) := by
  obtain ⟨m,hm⟩ := (hx.eventually (hU.mem_nhds hstar)).exists
  have hpre : ∀ᶠ y in 𝓝 x,F^[m] y∈U :=
    (hF.iterate m).continuousAt.tendsto.eventually (hU.mem_nhds hm)
  obtain ⟨n,hn⟩ := (hcluster.frequently hpre).exists
  have hentry : F^[m+n] p∈U := by
    rw [Function.iterate_add_apply]
    exact hn
  have htail := hbasin (F^[m+n] p) hentry
  apply (tendsto_add_atTop_iff_nat (f:=fun k : ℕ => F^[k] p) (m+n)).1
  simpa only [←Function.iterate_add_apply] using htail

#print axioms attracted_cluster_implies_attraction
end BDRS.SymmetricComplement
