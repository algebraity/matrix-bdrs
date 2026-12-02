import Mathlib.Topology.Compactness.Compact
import Mathlib.Dynamics.FixedPoints.Topology
import Mathlib.Tactic

namespace BDRS.RankTwoNeighborhood
open Set Filter Function
open scoped Topology
noncomputable section

/-- Compactness and an invariant OPEN target turn individual finite entry times
into ONE uniform finite entry time. Uniform convergence is not assumed. -/
theorem compact_uniform_entry {X : Type*} [TopologicalSpace X] {f : X → X}
    {B U : Set X} (hB : IsCompact B) (hU : IsOpen U) (hf : Continuous f)
    (hmap : MapsTo f U U) (hentry : ∀ x∈B,∃ n,f^[n] x∈U) :
    ∃ N : ℕ,MapsTo (f^[N]) B U := by
  classical
  have hcover : B⊆⋃ n : ℕ,(f^[n]) ⁻¹' U := by
    intro x hx
    obtain ⟨n,hn⟩ := hentry x hx
    exact mem_iUnion.2 ⟨n,hn⟩
  obtain ⟨S,hS⟩ := hB.elim_finite_subcover (fun n : ℕ => (f^[n]) ⁻¹' U)
    (fun n => hU.preimage (hf.iterate n)) hcover
  let N : ℕ := S.sup id
  refine ⟨N,?_⟩
  intro x hx
  obtain ⟨n,hn⟩ := mem_iUnion.1 (hS hx)
  obtain ⟨hnS,hnx⟩ := mem_iUnion.1 hn
  have hle : n≤N := Finset.le_sup (f:=id) hnS
  have htail := hmap.iterate (N-n) hnx
  rw [←Function.iterate_add_apply] at htail
  simpa only [Nat.sub_add_cancel hle] using htail

theorem joint_iterate_continuous {P X : Type*} [TopologicalSpace P] [TopologicalSpace X]
    {F : P → X → X} (hF : Continuous (fun q : P × X => F q.1 q.2)) :
    ∀ n,Continuous (fun q : P × X => (F q.1)^[n] q.2) := by
  intro n
  induction n with
  | zero => exact continuous_snd
  | succ n ih =>
    simpa only [Function.comp_def,Function.iterate_succ_apply'] using hF.comp (continuous_fst.prodMk ih)

/-- Joint continuity of a finite iterate transfers entry of a compact set
UNIFORMLY to one parameter neighborhood. -/
theorem parameter_uniform_entry {P X : Type*} [TopologicalSpace P] [TopologicalSpace X]
    {F : P → X → X} (hF : Continuous (fun q : P × X => F q.1 q.2))
    (p0 : P) {B U : Set X} (hB : IsCompact B) (hU : IsOpen U) {N : ℕ}
    (hbase : MapsTo ((F p0)^[N]) B U) :
    ∃ V : Set P,IsOpen V ∧ p0∈V ∧ ∀ p∈V,MapsTo ((F p)^[N]) B U := by
  let W : Set (P × X) := (fun q : P × X => (F q.1)^[N] q.2) ⁻¹' U
  have hW : IsOpen W := hU.preimage (joint_iterate_continuous hF N)
  have hprod : ({p0}:Set P) ×ˢ B⊆W := by
    rintro ⟨p,x⟩ ⟨hp,hx⟩
    have heq : p=p0 := mem_singleton_iff.1 hp
    subst p
    exact hbase hx
  obtain ⟨V,T,hV,hT,hp,hBT,hsub⟩ := generalized_tube_lemma isCompact_singleton hB hW hprod
  refine ⟨V,hV,hp (by simp),?_⟩
  intro p hp x hx
  exact hsub (show (p,x)∈V ×ˢ T from ⟨hp,hBT hx⟩)

#print axioms compact_uniform_entry
#print axioms parameter_uniform_entry
end
end BDRS.RankTwoNeighborhood
