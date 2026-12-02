import TraceCentered

namespace BDRS.DiagonalTrace
open scoped Topology NNReal
open Filter
noncomputable section
set_option maxHeartbeats 600000

/-- Generic data only: the physical potential client must derive every field. -/
structure InverseStorageData (V : Vec → ℝ) (G : Vec → Vec) : Prop where
  nonnegative : ∀ x, 0 ≤ V x
  lipschitz : LipschitzWith (7/8 : ℝ≥0) G
  support : ∀ x z, V x + inner ℝ (G x) (z-x) ≤ V z
  upper : ∀ x z, V z ≤ V x + inner ℝ (G x) (z-x) + (7:ℝ)/16*‖z-x‖^2

lemma inverseContraction {G : Vec → Vec} (hlip : LipschitzWith (7/8 : ℝ≥0) G)
    (x : Vec) : ContractingWith (7/8 : ℝ≥0) (fun z => x+G z) := by
  refine ⟨by norm_num, LipschitzWith.of_dist_le_mul ?_⟩
  intro z w
  have hh : (x+G z)-(x+G w)=G z-G w := by abel
  simpa only [dist_eq_norm, hh] using hlip.dist_le_mul z w

def inversePoint (G : Vec → Vec) (hlip : LipschitzWith (7/8 : ℝ≥0) G) (x : Vec) : Vec :=
  (inverseContraction hlip x).fixedPoint (fun z => x+G z)

lemma inversePoint_fixed {G : Vec → Vec} (hlip : LipschitzWith (7/8 : ℝ≥0) G)
    (x : Vec) : x+G (inversePoint G hlip x)=inversePoint G hlip x :=
  (inverseContraction hlip x).fixedPoint_isFixedPt

lemma inversePoint_left_inverse {G : Vec → Vec} (hlip : LipschitzWith (7/8 : ℝ≥0) G)
    (x : Vec) : inversePoint G hlip x-G (inversePoint G hlip x)=x := by
  exact sub_eq_iff_eq_add.mpr (inversePoint_fixed hlip x).symm

lemma inversePoint_right_inverse {G : Vec → Vec} (hlip : LipschitzWith (7/8 : ℝ≥0) G)
    (z : Vec) : inversePoint G hlip (z-G z)=z := by
  apply ((inverseContraction hlip (z-G z)).fixedPoint_unique ?_).symm
  change z-G z+G z=z
  abel

theorem inversePoint_lipschitz {G : Vec → Vec} (hlip : LipschitzWith (7/8 : ℝ≥0) G) :
    LipschitzWith 8 (inversePoint G hlip) := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  have hdist (z : Vec) : dist (x+G z) (y+G z) ≤ dist x y := by
    have hh : (x+G z)-(y+G z)=x-y := by abel
    simp only [dist_eq_norm, hh, le_refl]
  have hh := (inverseContraction hlip x).fixedPoint_lipschitz_in_map
    (inverseContraction hlip y) hdist
  change dist (inversePoint G hlip x) (inversePoint G hlip y) ≤ _ at hh
  norm_num at hh ⊢
  linarith

def inverseForce (G : Vec → Vec) (hlip : LipschitzWith (7/8 : ℝ≥0) G) (x : Vec) : Vec :=
  G (inversePoint G hlip x)

lemma inverseForce_eq_sub {G : Vec → Vec} (hlip : LipschitzWith (7/8 : ℝ≥0) G) (x : Vec) :
    inverseForce G hlip x=inversePoint G hlip x-x := by
  unfold inverseForce
  apply eq_sub_iff_add_eq.mpr
  simpa only [add_comm] using inversePoint_fixed hlip x

def inverseStorage (V : Vec → ℝ) (G : Vec → Vec)
    (hlip : LipschitzWith (7/8 : ℝ≥0) G) (x : Vec) : ℝ :=
  V (inversePoint G hlip x)-(1:ℝ)/2*‖inversePoint G hlip x-x‖^2

/-- Full support and upper quadratic bounds already imply continuity of V. -/
lemma potential_continuous {V : Vec → ℝ} {G : Vec → Vec} (hd : InverseStorageData V G) :
    Continuous V := by
  apply continuous_iff_continuousAt.2
  intro x
  have hl : Continuous (fun z : Vec => V x+inner ℝ (G x) (z-x)) := by fun_prop
  have hu : Continuous (fun z : Vec => V x+inner ℝ (G x) (z-x)+(7:ℝ)/16*‖z-x‖^2) := by
    fun_prop
  have hlt : Tendsto (fun z : Vec => V x+inner ℝ (G x) (z-x)) (𝓝 x) (𝓝 (V x)) := by
    simpa using hl.tendsto x
  have hut : Tendsto (fun z : Vec => V x+inner ℝ (G x) (z-x)+(7:ℝ)/16*‖z-x‖^2)
      (𝓝 x) (𝓝 (V x)) := by simpa using hu.tendsto x
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le hlt hut (hd.support x) (hd.upper x)

/-- The actual Banach inverse is the unique global maximizing point. -/
theorem inverseStorage_maximum {V : Vec → ℝ} {G : Vec → Vec}
    (hd : InverseStorageData V G) (x z : Vec) :
    V z-(1:ℝ)/2*‖z-x‖^2 ≤ inverseStorage V G hd.lipschitz x-
      (1:ℝ)/16*‖z-inversePoint G hd.lipschitz x‖^2 := by
  let y := inversePoint G hd.lipschitz x
  have hy : y-x=G y := (inverseForce_eq_sub hd.lipschitz x).symm
  have heq : z-x=(z-y)+G y := by rw [←hy]; abel
  have hnorm : ‖z-x‖^2=‖z-y‖^2+2*inner ℝ (z-y) (G y)+‖G y‖^2 := by
    rw [heq, norm_add_sq_real]
  have hupper := hd.upper y z
  dsimp [inverseStorage]
  change V z-(1:ℝ)/2*‖z-x‖^2 ≤ V y-(1:ℝ)/2*‖y-x‖^2-(1:ℝ)/16*‖z-y‖^2
  rw [hy]
  rw [← real_inner_comm (G y) (z-y)] at hupper
  linarith

lemma inverseStorage_ge_potential {V : Vec → ℝ} {G : Vec → Vec}
    (hd : InverseStorageData V G) (x : Vec) : V x≤ inverseStorage V G hd.lipschitz x := by
  have hh := inverseStorage_maximum hd x x
  simp only [sub_self, norm_zero, zero_pow (by decide : 2≠0), mul_zero, sub_zero] at hh
  nlinarith [sq_nonneg ‖x-inversePoint G hd.lipschitz x‖]

lemma potential_gradient_bound {V : Vec → ℝ} {G : Vec → Vec}
    (hd : InverseStorageData V G) (x : Vec) : ‖G x‖^2≤(7:ℝ)/4*V x := by
  let z := x-((8:ℝ)/7) • G x
  have hz : z-x=(-((8:ℝ)/7)) • G x := by dsimp [z]; module
  have hh := hd.upper x z
  have hn := hd.nonnegative z
  rw [hz, inner_smul_right, real_inner_self_eq_norm_sq, norm_smul] at hh
  norm_num at hh
  nlinarith

theorem inverseStorage_bounds {V : Vec → ℝ} {G : Vec → Vec}
    (hd : InverseStorageData V G) (x : Vec) :
    V x≤ inverseStorage V G hd.lipschitz x ∧ inverseStorage V G hd.lipschitz x≤8*V x := by
  refine ⟨inverseStorage_ge_potential hd x, ?_⟩
  let y := inversePoint G hd.lipschitz x
  have hu := hd.upper x y
  have hc := real_inner_le_norm (G x) (y-x)
  have hs := sq_nonneg (2*‖G x‖-‖y-x‖/4)
  have hg := potential_gradient_bound hd x
  change V y-(1:ℝ)/2*‖y-x‖^2≤8*V x
  nlinarith

theorem inverseStorage_continuous {V : Vec → ℝ} {G : Vec → Vec}
    (hd : InverseStorageData V G) : Continuous (inverseStorage V G hd.lipschitz) := by
  have hY := (inversePoint_lipschitz hd.lipschitz).continuous
  have hV := potential_continuous hd
  unfold inverseStorage
  fun_prop

/-- Translated maximizing candidates give the endpoint support inequality. -/
theorem inverseStorage_support {V : Vec → ℝ} {G : Vec → Vec}
    (hd : InverseStorageData V G) (x x' : Vec) :
    inverseStorage V G hd.lipschitz x+
        inner ℝ (inverseForce G hd.lipschitz x) (x'-x) ≤
      inverseStorage V G hd.lipschitz x' := by
  let y := inversePoint G hd.lipschitz x
  let z := y+(x'-x)
  have hs := hd.support y z
  have hm := inverseStorage_maximum hd x' z
  have heq : z-x'=y-x := by dsimp [z]; abel
  have hz : z-y=x'-x := by dsimp [z]; abel
  rw [heq] at hm
  rw [hz] at hs
  change V y-(1:ℝ)/2*‖y-x‖^2+inner ℝ (G y) (x'-x)≤_
  nlinarith [sq_nonneg ‖z-inversePoint G hd.lipschitz x'‖]

theorem inverseStorage_upper_support {V : Vec → ℝ} {G : Vec → Vec}
    (hd : InverseStorageData V G) (x x' : Vec) :
    inverseStorage V G hd.lipschitz x'-inverseStorage V G hd.lipschitz x ≤
      inner ℝ (inverseForce G hd.lipschitz x') (x'-x) := by
  have hh := inverseStorage_support hd x' x
  have heq : inner ℝ (inverseForce G hd.lipschitz x') (x-x')=
      -inner ℝ (inverseForce G hd.lipschitz x') (x'-x) := by
    rw [show x-x'=-(x'-x) by abel, inner_neg_right]
  rw [heq] at hh
  linarith

#print axioms inversePoint_lipschitz
#print axioms inverseStorage_bounds
#print axioms inverseStorage_support
#print axioms inverseStorage_continuous
end
end BDRS.DiagonalTrace
