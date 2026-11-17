import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Tactic

namespace BDRS.BalancedForce
open Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 0

lemma exists_left_improves {f : ℝ → ℝ} {d x : ℝ} {U : Set ℝ}
    (hf : HasDerivAt f d x) (hd : 0<d) (hU : U∈𝓝 x) :
    ∃ y∈U,y<x ∧ f y<f x := by
  have ht:=hf.tendsto_slope.mono_left (nhdsLT_le_nhdsNE x)
  have hp : ∀ᶠ y in 𝓝[<] x,0<slope f x y := ht.eventually (Ioi_mem_nhds hd)
  have hU' : ∀ᶠ y in 𝓝 x,y∈U := hU
  have hu : ∀ᶠ y in 𝓝[<] x,y∈U := hU'.filter_mono nhdsWithin_le_nhds
  have hl : ∀ᶠ y in 𝓝[<] x,y<x := self_mem_nhdsWithin
  obtain ⟨y,hyU,hyL,hySlope⟩:=(hu.and (hl.and hp)).exists
  rw [slope_def_field] at hySlope
  have hn : f y-f x<0 := by
    rcases div_pos_iff.1 hySlope with ⟨_,hbad⟩|⟨hn,_⟩
    · linarith
    · exact hn
  exact ⟨y,hyU,hyL,by linarith⟩

lemma exists_right_improves {f : ℝ → ℝ} {d x : ℝ} {U : Set ℝ}
    (hf : HasDerivAt f d x) (hd : d<0) (hU : U∈𝓝 x) :
    ∃ y∈U,x<y ∧ f y<f x := by
  have ht:=hf.tendsto_slope.mono_left (nhdsGT_le_nhdsNE x)
  have hp : ∀ᶠ y in 𝓝[>] x,slope f x y<0 := ht.eventually (Iio_mem_nhds hd)
  have hU' : ∀ᶠ y in 𝓝 x,y∈U := hU
  have hu : ∀ᶠ y in 𝓝[>] x,y∈U := hU'.filter_mono nhdsWithin_le_nhds
  have hl : ∀ᶠ y in 𝓝[>] x,x<y := self_mem_nhdsWithin
  obtain ⟨y,hyU,hyL,hySlope⟩:=(hu.and (hl.and hp)).exists
  rw [slope_def_field] at hySlope
  have hn : f y-f x<0 := by
    rcases div_neg_iff.1 hySlope with ⟨_,hbad⟩|⟨hn,_⟩
    · linarith
    · exact hn
  exact ⟨y,hyU,hyL,by linarith⟩

#print axioms exists_left_improves
#print axioms exists_right_improves
end
end BDRS.BalancedForce
