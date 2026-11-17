import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Tactic

namespace BDRS.BalancedForce
open Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 0

theorem compact_descent_converges {X : Type*} [TopologicalSpace X] [T2Space X]
    {S : Set X} (hS : IsCompact S) {E : X → ℝ} {F : X → X} {star : X} {z : ℕ → X}
    (hE : Continuous E) (hF : Continuous F) (hz : ∀ n,z n∈S)
    (hrec : ∀ n,z (n+1)=F (z n))
    (hnonneg : ∀ p∈S,0≤E p) (hdec : ∀ p∈S,E (F p)≤E p)
    (hstrict : ∀ p∈S,p≠star → E (F p)<E p) : Tendsto z atTop (𝓝 star) := by
  have hanti : Antitone (fun n=>E (z n)) := by
    apply antitone_nat_of_succ_le
    intro n
    rw [hrec n]
    exact hdec (z n) (hz n)
  have hbounded : BddBelow (Set.range (fun n=>E (z n))) := by
    refine ⟨0,?_⟩
    rintro _ ⟨n,rfl⟩
    exact hnonneg (z n) (hz n)
  have hlim:=tendsto_atTop_ciInf hanti hbounded
  have hshift:=hlim.comp (tendsto_add_atTop_nat 1)
  let drop : X → ℝ:=fun p=>E p-E (F p)
  have hdrop : Tendsto (fun n=>drop (z n)) atTop (𝓝 0) := by
    convert hlim.sub hshift using 1
    · funext n
      change E (z n)-E (F (z n))=E (z n)-E (z (n+1))
      rw [hrec n]
    · simp
  have hdropCont : Continuous drop :=hE.sub (hE.comp hF)
  apply hS.tendsto_nhds_of_unique_mapClusterPt (Eventually.of_forall hz)
  intro p hp hcluster
  have hc:=hcluster.continuousAt_comp hdropCont.continuousAt
  have he : drop p=0 :=eq_of_nhds_neBot (hc.clusterPt.mono hdrop)
  by_contra hne
  have hs:=hstrict p hp hne
  change E p-E (F p)=0 at he
  linarith

#print axioms compact_descent_converges
end
end BDRS.BalancedForce
