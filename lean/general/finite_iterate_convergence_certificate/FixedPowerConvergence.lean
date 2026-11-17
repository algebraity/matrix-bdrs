import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Topology.Instances.Nat
import Mathlib.Tactic

namespace BDRS.FiniteIterateCertificate
open Set Filter Function
open scoped Topology
noncomputable section

/-- Convergence along every residue class of one positive modulus gives convergence
of the entire sequence. The modulus is an iterate length, not a period bound. -/
theorem tendsto_of_all_residues {X : Type*} [TopologicalSpace X]
    {a : ℕ → X} {z : X} {M : ℕ} (hM : 0 < M)
    (h : ∀ r : Fin M, Tendsto (fun n => a (M*n+r)) atTop (𝓝 z)) :
    Tendsto a atTop (𝓝 z) := by
  classical
  apply tendsto_def.2
  intro U hU
  have hN : ∀ r : Fin M, ∃ N : ℕ, ∀ n ≥ N, a (M*n+r) ∈ U := by
    intro r
    exact eventually_atTop.1 ((h r).eventually hU)
  choose N hN using hN
  let Nmax : ℕ := Finset.univ.sup N
  filter_upwards [eventually_ge_atTop (M*Nmax)] with n hn
  let r : Fin M := ⟨n % M, Nat.mod_lt n hM⟩
  have hdiv : Nmax ≤ n/M := (Nat.le_div_iff_mul_le hM).2 (by
    simpa only [Nat.mul_comm] using hn)
  have hNr : N r ≤ n/M := (Finset.le_sup (Finset.mem_univ r)).trans hdiv
  have hnrep : M*(n/M)+(r:ℕ)=n := by
    dsimp [r]
    simpa only [Nat.mul_comm] using Nat.div_add_mod n M
  change a n ∈ U
  simpa only [hnrep] using hN r (n/M) hNr

/-- A globally contracting finite iterate of a continuous map gives a unique
one-step fixed point and convergence of every entire history. -/
theorem converges_of_contracting_iterate {X : Type*} [MetricSpace X]
    [CompleteSpace X] [Nonempty X] {f : X → X} {M : ℕ} {q : NNReal}
    (hM : 0 < M) (hf : Continuous f) (hc : ContractingWith q (f^[M])) :
    ∃ z : X, IsFixedPt f z ∧
      (∀ x, Tendsto (fun n => f^[n] x) atTop (𝓝 z)) ∧
      (∀ w, IsFixedPt f w → w=z) := by
  let z : X := hc.fixedPoint (f^[M])
  have hz : IsFixedPt f z := hc.isFixedPt_fixedPoint_iterate
  refine ⟨z,hz,?_,?_⟩
  · intro x
    apply tendsto_of_all_residues hM
    intro r
    have ht := (hf.iterate (r:ℕ)).continuousAt.tendsto.comp
      (hc.tendsto_iterate_fixedPoint x)
    have hziter : f^[r] z=z := hz.iterate r
    simpa only [Function.comp_def,←Function.iterate_mul,
      ←Function.iterate_add_apply,Nat.add_comm,hziter,z] using ht
  · intro w hw
    exact hc.fixedPoint_unique (hw.iterate M)

/-- A closed invariant complete set with a contracting finite iterate is a global
basin for its restricted dynamics. All assumptions remain explicit in this generic
helper; the physical map, its absorber and its derivative estimate are separate clients. -/
theorem converges_on_closed_invariant_set {X : Type*} [MetricSpace X]
    [CompleteSpace X] {f : X → X} {B : Set X} {M : ℕ} {q : NNReal}
    (hB : IsClosed B) (hne : B.Nonempty) (hmap : MapsTo f B B)
    (hcont : ContinuousOn f B) (hM : 0<M) (hq : q<1)
    (hlip : LipschitzOnWith q (f^[M]) B) :
    ∃ z ∈ B, IsFixedPt f z ∧
      (∀ x ∈ B, Tendsto (fun n => f^[n] x) atTop (𝓝 z)) ∧
      (∀ w ∈ B, IsFixedPt f w → w=z) := by
  letI : CompleteSpace B := hB.isComplete.completeSpace_coe
  letI : Nonempty B := hne.to_subtype
  let g : B → B := fun x => ⟨f x,hmap x.property⟩
  have hgcont : Continuous g := by
    exact (continuousOn_iff_continuous_domRestrict.1 hcont).subtype_mk _
  have hgiter : ∀ n (x : B), ((g^[n] x:B):X)=f^[n] (x:X) := by
    intro n x
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
      exact congrArg f ih
  have hglip : LipschitzWith q (g^[M]) := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    change dist (((g^[M] x:B):X)) (((g^[M] y:B):X)) ≤ (q:ℝ)*dist (x:X) (y:X)
    rw [hgiter,hgiter]
    exact hlip.dist_le_mul x x.property y y.property
  obtain ⟨z,hz,hlim,hunique⟩ := converges_of_contracting_iterate hM hgcont
    (show ContractingWith q (g^[M]) from ⟨hq,hglip⟩)
  refine ⟨(z:X),z.property,congrArg Subtype.val hz,?_,?_⟩
  · intro x hx
    let xs : B := ⟨x,hx⟩
    have hh := continuous_subtype_val.continuousAt.tendsto.comp (hlim xs)
    simpa only [Function.comp_def,hgiter] using hh
  · intro w hw hfw
    let ws : B := ⟨w,hw⟩
    have hws : IsFixedPt g ws := by
      apply Subtype.ext
      exact hfw
    exact congrArg Subtype.val (hunique ws hws)

#print axioms tendsto_of_all_residues
#print axioms converges_of_contracting_iterate
#print axioms converges_on_closed_invariant_set
end
end BDRS.FiniteIterateCertificate
