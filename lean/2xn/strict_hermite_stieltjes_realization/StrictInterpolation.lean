import HermitePencilData
import SchurPositive
import SpectralMoments

namespace BDRS.StrictHermite
open Matrix
open scoped ComplexOrder
noncomputable section
set_option maxHeartbeats 0
variable {N I : Type*} [Fintype N] [DecidableEq N] [Fintype I] [DecidableEq I]

/-- Every positive definite real pencil has one finite positive-pole moment representation. -/
theorem pencil_moments {A B : Matrix N N ℝ} (hA : A.PosDef) (hB : B.PosDef)
    (v : N → ℝ) :
    ∃ s c : N → ℝ,
      (∀ j, 0<s j) ∧ (∀ j, 0≤c j) ∧
      (∑ j, c j)=v ⬝ᵥ (B⁻¹*ᵥv) ∧
      ∀ x : ℝ, 0<x →
        pencilValue A B v x=∑ j, c j/(x+s j) ∧
        pencilJet A B v x=∑ j, c j/(x+s j)^2 := by
  obtain ⟨S,C,hS,hC,hSB,hSC⟩ := whitening_matrices hA hB
  obtain ⟨s,c,hs,hc,hm,hval⟩ := spectral_moments hC (S*ᵥv)
  refine ⟨s,c,hs,hc,?_,?_⟩
  · rw [hm,whitened_mass hB hS hSB]
  · intro x hx
    rw [whitened_value hA hB hS hSB hSC v hx,
      whitened_jet hA hB hS hSB hSC v hx]
    exact hval x hx

/-- Strict Hermite data produce nonnegative spectral masses with exactly the prescribed total. -/
theorem strict_hermite_spectral_masses {R : ℝ} {x q d : I → ℝ}
    (hx : Function.Injective x) (hxp : ∀ i, 0<x i)
    (hB : (hermiteB R x q d).PosDef) (hG : Matrix.PosDef (loewner1 x q d)) :
    ∃ s c : Option I → ℝ,
      (∀ j, 0<s j) ∧ (∀ j, 0≤c j) ∧ (∑ j, c j)=R ∧
      ∀ i, (∑ j, c j/(x i+s j))=q i ∧
        (∑ j, c j/(x i+s j)^2)=d i := by
  let h := (fun i => R-x i*q i) ⬝ᵥ ((loewner1 x q d)⁻¹*ᵥ(fun i => R-x i*q i))+1
  have hA : (hermiteA h R x q d).PosDef := hermiteA_posDef hG
  obtain ⟨s,c,hs,hc,hm,hval⟩ := pencil_moments hA hB (hermiteSource R q)
  refine ⟨s,c,hs,hc,?_,?_⟩
  · rw [hm,hermite_source_mass hB]
  · intro i
    have hv := hval (x i) (hxp i)
    rw [hermite_value_interpolation hx hxp hA hB i,
      hermite_jet_interpolation hx hxp hA hB i] at hv
    exact ⟨hv.1.symm,hv.2.symm⟩

lemma sum_positive_support {c : N → ℝ} (hc : ∀ j, 0≤c j) (f : N → ℝ) :
    (∑ j ∈ Finset.univ.filter (fun j => 0<c j), c j*f j)=∑ j, c j*f j := by
  classical
  apply Finset.sum_subset (Finset.filter_subset _ _)
  intro j hj hn
  have hz : c j=0 := by
    have : ¬ 0<c j := by simpa only [Finset.mem_filter,Finset.mem_univ,true_and] using hn
    linarith [hc j]
  simp [hz]

/-- Remove precisely the zero residues; no signed or zero-mass physical column remains. -/
theorem strict_hermite_positive_masses {R : ℝ} {x q d : I → ℝ}
    (hR : 0<R) (hx : Function.Injective x) (hxp : ∀ i, 0<x i)
    (hB : (hermiteB R x q d).PosDef) (hG : Matrix.PosDef (loewner1 x q d)) :
    ∃ (s c : Option I → ℝ) (S : Finset (Option I)),
      S.Nonempty ∧ (∀ j ∈ S, 0<s j ∧ 0<c j) ∧
      (∑ j ∈ S, c j)=R ∧
      ∀ i, (∑ j ∈ S, c j/(x i+s j))=q i ∧
        (∑ j ∈ S, c j/(x i+s j)^2)=d i := by
  classical
  obtain ⟨s,c,hs,hc,hm,hval⟩ := strict_hermite_spectral_masses hx hxp hB hG
  let S := Finset.univ.filter (fun j => 0<c j)
  have hmass : (∑ j ∈ S, c j)=R := by
    have hh := sum_positive_support hc (fun _ => 1)
    simpa only [mul_one,hm,S] using hh
  refine ⟨s,c,S,?_,?_,hmass,?_⟩
  · by_contra he
    have hh : S=∅ := Finset.not_nonempty_iff_eq_empty.mp he
    rw [hh,Finset.sum_empty] at hmass
    linarith
  · intro j hj
    exact ⟨hs j,(Finset.mem_filter.mp hj).2⟩
  · intro i
    have hv := hval i
    constructor
    · have hh := sum_positive_support hc (fun j => 1/(x i+s j))
      calc
        (∑ j ∈ S, c j/(x i+s j))=∑ j, c j/(x i+s j) := by
          simpa only [div_eq_mul_inv,one_mul,S] using hh
        _ =q i := hv.1
    · have hh := sum_positive_support hc (fun j => 1/(x i+s j)^2)
      calc
        (∑ j ∈ S, c j/(x i+s j)^2)=∑ j, c j/(x i+s j)^2 := by
          simpa only [div_eq_mul_inv,one_mul,S] using hh
        _ =d i := hv.2

#print axioms pencil_moments
#print axioms strict_hermite_spectral_masses
#print axioms strict_hermite_positive_masses
end
end BDRS.StrictHermite
