import ProjectiveReduction

namespace BDRS.WeightedDiagonalDominant
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

def mean (c f : I → ℝ) : ℝ := ∑ i, c i * f i
def kernel (c : I → ℝ) (b : ℝ) (i j : I) : ℝ := c j + if i=j then b else 0
def density (c x : I → ℝ) (i : I) : ℝ := x i / mean c x

lemma mean_add (c f g : I → ℝ) : mean c (fun i=>f i+g i)=mean c f+mean c g := by
  simp [mean,mul_add,Finset.sum_add_distrib]
lemma mean_sub (c f g : I → ℝ) : mean c (fun i=>f i-g i)=mean c f-mean c g := by
  simp [mean,mul_sub,Finset.sum_sub_distrib]
lemma mean_const_mul (c : I → ℝ) (a : ℝ) (f : I → ℝ) :
    mean c (fun i=>a*f i)=a*mean c f := by
  simp only [mean,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring
lemma mean_mul_const (c f : I → ℝ) (a : ℝ) : mean c (fun i=>f i*a)=mean c f*a := by
  simpa only [mul_comm a] using mean_const_mul c a f
lemma mean_div_const (c f : I → ℝ) (a : ℝ) : mean c (fun i=>f i/a)=mean c f/a := by
  simp [mean,mul_div_assoc,Finset.sum_div]
lemma mean_const {c : I → ℝ} (hc : ∑ i,c i=1) (a : ℝ) : mean c (fun _=>a)=a := by
  simp [mean,←Finset.sum_mul,hc]
lemma mean_one {c : I → ℝ} (hc : ∑ i,c i=1) : mean c (fun _=>1)=1 := mean_const hc 1
lemma mean_nonneg {c f : I → ℝ} (hc : ∀ i,0≤c i) (hf : ∀ i,0≤f i) : 0≤mean c f :=
  Finset.sum_nonneg fun i _=>mul_nonneg (hc i) (hf i)
lemma mean_pos {c f : I → ℝ} (hc : ∀ i,0<c i) (hf : ∀ i,0<f i) : 0<mean c f :=
  Finset.sum_pos (fun i _=>mul_pos (hc i) (hf i)) Finset.univ_nonempty
lemma mean_mono {c f g : I → ℝ} (hc : ∀ i,0≤c i) (hfg : ∀ i,f i≤g i) :
    mean c f≤mean c g := Finset.sum_le_sum fun i _=>mul_le_mul_of_nonneg_left (hfg i) (hc i)
lemma mean_congr {c f g : I → ℝ} (h : ∀ i,f i=g i) : mean c f=mean c g := by
  unfold mean
  exact Finset.sum_congr rfl fun i _=>congrArg (fun x=>c i*x) (h i)

lemma mean_zero_iff {c f : I → ℝ} (hc : ∀ i,0<c i) (hf : ∀ i,0≤f i) :
    mean c f=0 ↔ ∀ i,f i=0 := by
  constructor
  · intro h i
    have hi : c i*f i=0 :=
      (Finset.sum_eq_zero_iff_of_nonneg (fun j _=>mul_nonneg (hc j).le (hf j))).1 h i (Finset.mem_univ i)
    exact (mul_eq_zero.1 hi).resolve_left (ne_of_gt (hc i))
  · intro h
    simp [mean,h]

lemma density_pos {c x : I → ℝ} (hc : ∀ i,0<c i) (hx : ∀ i,0<x i) (i : I) :
    0<density c x i := div_pos (hx i) (mean_pos hc hx)
lemma density_mean {c x : I → ℝ} (hc : ∀ i,0<c i) (hx : ∀ i,0<x i) :
    mean c (density c x)=1 := by
  change mean c (fun i=>x i/mean c x)=1
  rw [mean_div_const,div_self (ne_of_gt (mean_pos hc hx))]
lemma density_upper {c y : I → ℝ} (hc : ∀ i,0<c i) (hy : ∀ i,0≤y i)
    (hs : mean c y=1) (i : I) : y i≤1/c i := by
  have hi : c i*y i≤1 := by
    rw [←hs]
    exact Finset.single_le_sum (fun j _=>mul_nonneg (hc j).le (hy j)) (Finset.mem_univ i)
  exact (le_div_iff₀ (hc i)).2 (by nlinarith)

lemma kernel_pos {c : I → ℝ} {b : ℝ} (hc : ∀ i,0<c i) (hb : 0≤b) (i j : I) :
    0<kernel c b i j := by
  unfold kernel
  split_ifs <;> linarith [hc j]
lemma kernel_rowDen (c x : I → ℝ) (b : ℝ) (i : I) :
    rowDen (kernel c b) x i=mean c x+b*x i := by
  simp [rowDen,kernel,add_mul,Finset.sum_add_distrib,mean,ite_mul]
lemma kernel_row_sum {c : I → ℝ} (hc : ∑ i,c i=1) (b : ℝ) (i : I) :
    rowDen (kernel c b) (fun _=>1) i=1+b := by
  rw [kernel_rowDen,mean_one hc]
  ring

#print axioms kernel_pos
#print axioms kernel_rowDen
end
end BDRS.WeightedDiagonalDominant
