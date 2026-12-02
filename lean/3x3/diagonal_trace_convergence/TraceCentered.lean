import TraceParameters

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 300000

def vec (f : Index → ℝ) : Vec := (WithLp.linearEquiv 2 ℝ (Index → ℝ)).symm f
@[simp] lemma vec_apply (f : Index → ℝ) (j : Index) : vec f j=f j := rfl
def mean (x : Vec) : ℝ := (∑ j,x j)/3
def centered (x : Vec) : Vec := vec (fun j => x j-mean x)
def MeanZero (x : Vec) : Prop := ∑ j,x j=0
def rawLog (q : Index → ℝ) : Vec := vec (fun j => Real.log (q j))
def centeredLog (q : Index → ℝ) : Vec := centered (rawLog q)

lemma inner_formula (x y : Vec) : inner ℝ x y=∑ j,x j*y j := by
  simp [PiLp.inner_apply,mul_comm]
lemma mean_add (x y : Vec) : mean (x+y)=mean x+mean y := by
  change (∑ j,(x j+y j))/3=_
  rw [Finset.sum_add_distrib]
  dsimp [mean]
  ring
lemma mean_smul (a : ℝ) (x : Vec) : mean (a • x)=a*mean x := by
  change (∑ j,a*x j)/3=_
  rw [←Finset.mul_sum]
  dsimp [mean]
  ring
lemma centered_mean_zero (x : Vec) : MeanZero (centered x) := by
  change (∑ j,(x j-mean x))=0
  rw [Finset.sum_sub_distrib]
  norm_num [mean]
  ring
lemma centered_eq_self {x : Vec} (hx : MeanZero x) : centered x=x := by
  have hm : mean x=0 := by dsimp [mean]; rw [hx]; ring
  ext j
  change x j-mean x=x j
  rw [hm,sub_zero]
lemma centered_add (x y : Vec) : centered (x+y)=centered x+centered y := by
  ext j
  change (x j+y j)-mean (x+y)=(x j-mean x)+(y j-mean y)
  rw [mean_add]
  ring
lemma centered_smul (a : ℝ) (x : Vec) : centered (a • x)=a • centered x := by
  ext j
  change a*x j-mean (a • x)=a*(x j-mean x)
  rw [mean_smul]
  ring
def centerLinear : Vec →ₗ[ℝ] Vec where
  toFun := centered
  map_add' := centered_add
  map_smul' a x := centered_smul a x
def centerCLM : Vec →L[ℝ] Vec := centerLinear.toContinuousLinearMap
lemma centerCLM_apply (x : Vec) : centerCLM x=centered x := rfl
lemma centered_sub (x y : Vec) : centered (x-y)=centered x-centered y :=
  centerLinear.map_sub x y
lemma centered_norm_sq (x : Vec) : ‖centered x‖^2=‖x‖^2-3*(mean x)^2 := by
  rw [EuclideanSpace.real_norm_sq_eq,EuclideanSpace.real_norm_sq_eq]
  norm_num [Fin.sum_univ_succ,centered,mean,vec]
  ring
lemma centered_norm_le (x : Vec) : ‖centered x‖≤‖x‖ := by
  have hh := centered_norm_sq x
  nlinarith [norm_nonneg (centered x),norm_nonneg x,sq_nonneg (mean x)]
lemma centered_continuous : Continuous centered := centerCLM.continuous
lemma centered_lipschitz : LipschitzWith 1 centered := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  simp only [NNReal.coe_one,one_mul,dist_eq_norm]
  rw [←centered_sub]
  exact centered_norm_le _
lemma rawLog_apply (q : Index → ℝ) (j : Index) : rawLog q j=Real.log (q j) := rfl
lemma centeredLog_mean_zero (q : Index → ℝ) : MeanZero (centeredLog q) := centered_mean_zero _
lemma centered_difference (x : Vec) (i j : Index) :
    centered x i-centered x j=x i-x j := by
  change (x i-mean x)-(x j-mean x)=_
  ring
lemma centeredLog_difference (q : Index → ℝ) (i j : Index) :
    centeredLog q i-centeredLog q j=Real.log (q i)-Real.log (q j) :=
  centered_difference _ _ _

lemma rawLog_bare {q p : Index → ℝ} (hq : ∀ j,0<q j) (hp : ∀ j,0<p j) :
    rawLog (bare q p)=(2:ℝ) • rawLog q-rawLog p := by
  ext j
  change Real.log (q j^2/p j)=2*Real.log (q j)-Real.log (p j)
  rw [Real.log_div (ne_of_gt (sq_pos_of_pos (hq j))) (ne_of_gt (hp j)),Real.log_pow]
  norm_num
lemma centeredLog_bare {q p : Index → ℝ} (hq : ∀ j,0<q j) (hp : ∀ j,0<p j) :
    centeredLog (bare q p)=(2:ℝ) • centeredLog q-centeredLog p := by
  unfold centeredLog
  rw [rawLog_bare hq hp,centered_sub,centered_smul]
lemma rawLog_ordinary {K : Index → Index → ℝ} {q : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hq : ∀ j,0<q j) :
    rawLog (ordinary K q)=rawLog q-rawLog (mass K q) := by
  ext j
  change Real.log (ordinary K q j)=Real.log (q j)-Real.log (mass K q j)
  rw [ordinary_eq_div_mass hK hq,Real.log_div (ne_of_gt (hq j)) (ne_of_gt (mass_pos hK hq j))]
lemma centeredLog_ordinary {K : Index → Index → ℝ} {q : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hq : ∀ j,0<q j) :
    centeredLog (ordinary K q)=centeredLog q-centeredLog (mass K q) := by
  unfold centeredLog
  rw [rawLog_ordinary hK hq,centered_sub]

lemma norm_le_sqrt_three {x : Vec} {a : ℝ} (ha : 0≤a) (hx : ∀ j,|x j|≤a) :
    ‖x‖≤Real.sqrt 3*a := by
  have hsq (j : Index) : x j^2≤a^2 := by
    have hh := (abs_le.1 (hx j))
    nlinarith
  have hs : ‖x‖^2≤3*a^2 := by
    calc
      ‖x‖^2=∑ j,x j^2 := EuclideanSpace.real_norm_sq_eq x
      _ ≤∑ _ : Index,a^2 := Finset.sum_le_sum (fun j _ => hsq j)
      _ =3*a^2 := by norm_num
  have hroot : (Real.sqrt 3)^2=3 := Real.sq_sqrt (by norm_num)
  nlinarith [norm_nonneg x,Real.sqrt_nonneg (3:ℝ),mul_nonneg (Real.sqrt_nonneg (3:ℝ)) ha]

#print axioms centered_norm_le
#print axioms centeredLog_bare
#print axioms centeredLog_ordinary
end
end BDRS.DiagonalTrace
