import PencilAlgebra

namespace BDRS.StrictHermite
open Matrix
open scoped ComplexOrder
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [DecidableEq I]

def loewner0 (x q d : I → ℝ) (i j : I) : ℝ :=
  if i=j then d i else (q i-q j)/(x j-x i)

def loewner1 (x q d : I → ℝ) (i j : I) : ℝ :=
  if i=j then q i-x i*d i else (x i*q i-x j*q j)/(x i-x j)

def augment (R : ℝ) (q : I → ℝ) (G : Matrix I I ℝ) : Matrix (Option I) (Option I) ℝ
  | none, none => R
  | none, some j => q j
  | some i, none => q i
  | some i, some j => G i j

def hermiteB (R : ℝ) (x q d : I → ℝ) : Matrix (Option I) (Option I) ℝ :=
  augment R q (loewner0 x q d)

def hermiteA (h R : ℝ) (x q d : I → ℝ) : Matrix (Option I) (Option I) ℝ :=
  augment h (fun i => R-x i*q i) (loewner1 x q d)

def hermiteSource (R : ℝ) (q : I → ℝ) : Option I → ℝ
  | none => R
  | some i => q i

lemma loewner_relation {x : I → ℝ} (hx : Function.Injective x) (q d : I → ℝ) (i j : I) :
    loewner1 x q d j i+x i*loewner0 x q d j i = q j := by
  by_cases hji : j=i
  · subst j
    simp [loewner0,loewner1]
  · have h1 : x i-x j ≠ 0 := sub_ne_zero.mpr (fun h => hji (hx h).symm)
    have h2 : x j-x i ≠ 0 := sub_ne_zero.mpr (fun h => hji (hx h))
    simp only [loewner0,loewner1,if_neg hji]
    field_simp [h1,h2]
    ring

theorem hermiteB_source (R : ℝ) (x q d : I → ℝ) :
    hermiteB R x q d *ᵥ Pi.single none 1 = hermiteSource R q := by
  ext j
  simp only [Matrix.mulVec_single_one,Matrix.col_apply]
  cases j <;> rfl

/-- Exact interpolation columns, before any positivity or spectral argument. -/
theorem hermite_pencil_column (h R : ℝ) {x : I → ℝ} (hx : Function.Injective x)
    (q d : I → ℝ) (i : I) :
    pencil (hermiteA h R x q d) (hermiteB R x q d) (x i) *ᵥ Pi.single (some i) 1 =
      hermiteSource R q := by
  ext j
  simp only [Matrix.mulVec_single_one,Matrix.col_apply]
  cases j with
  | none => simp [pencil,hermiteA,hermiteB,augment,hermiteSource]
  | some j =>
      simpa [pencil,hermiteA,hermiteB,augment,hermiteSource] using loewner_relation hx q d i j

theorem hermite_value_interpolation {h R : ℝ} {x q d : I → ℝ}
    (hx : Function.Injective x) (hxp : ∀ i, 0 < x i)
    (hA : (hermiteA h R x q d).PosDef) (hB : (hermiteB R x q d).PosDef) (i : I) :
    pencilValue (hermiteA h R x q d) (hermiteB R x q d) (hermiteSource R q) (x i) = q i := by
  have hh := pencilValue_at_column (some i) hA hB (hxp i) (hermite_pencil_column h R hx q d i)
  exact hh

theorem hermite_jet_interpolation {h R : ℝ} {x q d : I → ℝ}
    (hx : Function.Injective x) (hxp : ∀ i, 0 < x i)
    (hA : (hermiteA h R x q d).PosDef) (hB : (hermiteB R x q d).PosDef) (i : I) :
    pencilJet (hermiteA h R x q d) (hermiteB R x q d) (hermiteSource R q) (x i) = d i := by
  have hh := pencilJet_at_column (some i) hA hB (hxp i) (hermite_pencil_column h R hx q d i)
  simpa [hermiteB,augment,loewner0] using hh

theorem hermite_source_mass {R : ℝ} {x q d : I → ℝ}
    (hB : (hermiteB R x q d).PosDef) :
    hermiteSource R q ⬝ᵥ ((hermiteB R x q d)⁻¹ *ᵥ hermiteSource R q) = R := by
  have hh := source_mass hB (none : Option I)
  rw [hermiteB_source] at hh
  exact hh

#print axioms hermite_pencil_column
#print axioms hermite_value_interpolation
#print axioms hermite_jet_interpolation
#print axioms hermite_source_mass
end
end BDRS.StrictHermite
