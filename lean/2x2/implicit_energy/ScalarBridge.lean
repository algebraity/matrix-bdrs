import ImplicitEnergy
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.Basic

/-! The complete scalar map-to-energy bridge. No potential or inverse-map
regularity is postulated: these are constructed from continuity, strict
monotonicity, a slope bound, and bounded range. -/
namespace BDRS
noncomputable section
open Filter Set
open scoped Topology

lemma scalar_range_open {σ : ℝ → ℝ} (hc : Continuous σ) (hm : StrictMono σ) :
    IsOpen (range σ) := by
  have hord : OrdConnected (range σ) := (isPreconnected_range hc).ordConnected
  apply isOpen_iff_mem_nhds.2
  rintro y ⟨x,rfl⟩
  apply mem_of_superset (Ioo_mem_nhds (hm (show x-1 < x by linarith))
    (hm (show x < x+1 by linarith)))
  intro z hz
  exact hord.out (mem_range_self (x-1)) (mem_range_self (x+1)) ⟨hz.1.le,hz.2.le⟩

lemma scalar_inverse_continuous {σ : ℝ → ℝ} (hc : Continuous σ) (hm : StrictMono σ) :
    ContinuousOn (Function.invFun σ) (range σ) := by
  have he := hm.isEmbedding_of_ordConnected (isPreconnected_range hc).ordConnected
  apply he.continuousOn_iff.2
  apply continuousOn_id.congr
  intro x hx
  exact Function.invFun_eq hx

theorem scalar_orbit_converges {σ : ℝ → ℝ} {κ lo hi : ℝ} {x : ℕ → ℝ}
    (hc : Continuous σ) (hm : StrictMono σ) (hκ0 : 0 < κ) (hκ1 : κ < 1)
    (hslope : ∀ a b, a ≤ b → σ b-σ a ≤ κ*(b-a))
    (hb : ∀ a, lo ≤ σ a ∧ σ a ≤ hi)
    (hrec : ∀ n, x (n+2) = σ (2*x (n+1)-x n)) :
    ∃ s, σ s = s ∧ Tendsto x atTop (𝓝 s) := by
  have hlohi : lo ≤ hi := (hb 0).1.trans (hb 0).2
  obtain ⟨s,_,hs⟩ := exists_mem_Icc_isFixedPt_of_mapsTo hc.continuousOn hlohi
    (fun a _ => hb a)
  have hs' : σ s = s := hs
  let D := range σ
  let f := Function.invFun σ
  let g : ℝ → ℝ := fun t => f t-t
  let μ := (1-κ)/κ
  let V : ℝ → ℝ := fun t => ∫ w in s..t, g w
  have hμ : 0 < μ := div_pos (sub_pos.2 hκ1) hκ0
  have hμκ : μ*κ = 1-κ := by dsimp [μ]; field_simp
  have hsD : s ∈ D := ⟨s,hs'⟩
  have hfs : f s = s := by
    dsimp [f]
    conv_lhs => rw [←hs']
    exact Function.leftInverse_invFun hm.injective s
  have hgzero : g s = 0 := by dsimp [g]; rw [hfs]; ring
  have hVzero : V s = 0 := by simp [V]
  have hgc : ContinuousOn g D := (scalar_inverse_continuous hc hm).sub continuousOn_id
  have hgm : MonotoneOn (fun t => g t-μ*t) D := by
    intro a ha b hb hab
    have hfa : σ (f a) = a := Function.invFun_eq ha
    have hfb : σ (f b) = b := Function.invFun_eq hb
    have hfab : f a ≤ f b := hm.le_iff_le.1 (by rwa [hfa,hfb])
    have hsl := hslope (f a) (f b) hfab
    rw [hfa,hfb] at hsl
    have hprod : κ*(g b-μ*b-(g a-μ*a)) = κ*(f b-f a)-(b-a) := by
      dsimp [g]
      nlinarith [hμκ]
    have hnonneg : 0 ≤ κ*(g b-μ*b-(g a-μ*a)) := by rw [hprod]; linarith
    have hd := nonneg_of_mul_nonneg_right hnonneg hκ0
    linarith
  have hpotential : StrongPotential D V g μ := strongPotential_integral
    (isPreconnected_range hc).ordConnected.convex (scalar_range_open hc hm) hsD hgc hgm
  have hxD : ∀ n, x (n+2) ∈ D := fun n => ⟨2*x (n+1)-x n,(hrec n).symm⟩
  have himp : ∀ n, g (x (n+2+2)) = 2*x (n+2+1)-x (n+2)-x (n+2+2) := by
    intro n
    dsimp [g,f]
    rw [hrec (n+2),Function.leftInverse_invFun hm.injective]
  have ht := implicit_orbit_converges hμ hpotential hsD hxD hVzero hgzero himp
  refine ⟨s,hs',?_⟩
  have ht' : Tendsto (fun n => x (n+3)) atTop (𝓝 s) := by
    simpa only [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using ht
  exact (tendsto_add_atTop_iff_nat 3).1 ht'

#print axioms scalar_orbit_converges
end
end BDRS
