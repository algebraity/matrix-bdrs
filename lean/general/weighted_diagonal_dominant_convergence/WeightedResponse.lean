import WeightedFiniteSums

namespace BDRS.WeightedDiagonalDominant
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

def rowReciprocal (c : I → ℝ) (b : ℝ) (x : I → ℝ) (i : I) : ℝ :=
  1/rowDen (kernel c b) x i
def responseWeight (c : I → ℝ) (b : ℝ) (x : I → ℝ) : ℝ := mean c (rowReciprocal c b x)
def reciprocalMean (c : I → ℝ) (b : ℝ) (z : I → ℝ) : ℝ :=
  mean c (fun i=>1/(1+b*z i))
def responseRatio (c : I → ℝ) (b : ℝ) (z : I → ℝ) (i : I) : ℝ :=
  z i*(reciprocalMean c b z+b/(1+b*z i))

lemma kernel_transpose (c a : I → ℝ) (b : ℝ) (j : I) :
    (∑ i,kernel c b i j*a i)=c j*(∑ i,a i)+b*a j := by
  simp [kernel,add_mul,Finset.sum_add_distrib,ite_mul,Finset.mul_sum]

lemma rowReciprocal_pos {c x : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hx : ∀ i,0<x i) (i : I) :
    0<rowReciprocal c b x i := one_div_pos.2 (rowDen_pos (kernel_pos hc hb) hx i)
lemma responseWeight_pos {c x : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hx : ∀ i,0<x i) :
    0<responseWeight c b x := mean_pos hc (rowReciprocal_pos hc hb hx)

lemma kernel_colDen (c x : I → ℝ) (b C : ℝ) (j : I) :
    colDen (kernel c b) (fun i=>C*c i) x j=
      C*c j*(responseWeight c b x+b*rowReciprocal c b x j) := by
  unfold colDen
  rw [kernel_transpose]
  have hs : (∑ i,C*c i/rowDen (kernel c b) x i)=C*responseWeight c b x := by
    unfold responseWeight mean rowReciprocal
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ring
  rw [hs]
  unfold rowReciprocal
  ring

lemma weighted_response {c x : I → ℝ} {b C : ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hC : 0<C) (hx : ∀ i,0<x i) (j : I) :
    sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) x j=
      1/(responseWeight c b x+b*rowReciprocal c b x j) := by
  have hp : 0<responseWeight c b x+b*rowReciprocal c b x j :=
    add_pos_of_pos_of_nonneg (responseWeight_pos hc hb hx)
      (mul_nonneg hb (rowReciprocal_pos hc hb hx j).le)
  unfold sinkhorn
  rw [kernel_colDen]
  field_simp [ne_of_gt (hC),ne_of_gt (hc j),ne_of_gt hp]

lemma reciprocalMean_pos {c z : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hz : ∀ i,0<z i) : 0<reciprocalMean c b z :=
  mean_pos hc (fun i=>one_div_pos.2 (by nlinarith [mul_nonneg hb (hz i).le]))
lemma responseRatio_pos {c z : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hz : ∀ i,0<z i) (i : I) :
    0<responseRatio c b z i :=
  mul_pos (hz i) (add_pos_of_pos_of_nonneg (reciprocalMean_pos hc hb hz)
    (div_nonneg hb (by nlinarith [mul_nonneg hb (hz i).le])))

lemma normalized_rowReciprocal {c z : I → ℝ} {b : ℝ} (hs : mean c z=1) (i : I) :
    rowReciprocal c b z i=1/(1+b*z i) := by
  rw [rowReciprocal,kernel_rowDen,hs]
lemma normalized_responseWeight {c z : I → ℝ} {b : ℝ} (hs : mean c z=1) :
    responseWeight c b z=reciprocalMean c b z :=
  mean_congr fun i=>normalized_rowReciprocal hs i

lemma responseRatio_mean {c z : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b)
    (hz : ∀ i,0<z i) (hs : mean c z=1) : mean c (responseRatio c b z)=1 := by
  have h:=marginal_mass_identity (K:=kernel c b) (r:=c) (q:=z)
    (fun i=>ne_of_gt (rowDen_pos (kernel_pos hc hb) hz i))
  have hd (j : I) : colDen (kernel c b) c z j=
      c j*(reciprocalMean c b z+b/(1+b*z j)) := by
    have hh:=kernel_colDen c z b 1 j
    simpa only [one_mul,normalized_responseWeight hs,normalized_rowReciprocal hs,
      mul_one_div] using hh
  rw [hcs] at h
  calc
    mean c (responseRatio c b z)=∑ j,z j*colDen (kernel c b) c z j := by
      unfold mean responseRatio
      apply Finset.sum_congr rfl
      intro j _
      rw [hd]
      ring
    _ = 1 := h

lemma normalized_response {c z : I → ℝ} {b C : ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hC : 0<C) (hz : ∀ i,0<z i)
    (hs : mean c z=1) (j : I) :
    sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) z j=z j/responseRatio c b z j := by
  rw [weighted_response hc hb hC hz,normalized_responseWeight hs,normalized_rowReciprocal hs]
  unfold responseRatio
  have hm : 0<reciprocalMean c b z+b/(1+b*z j) := by
    exact add_pos_of_pos_of_nonneg (reciprocalMean_pos hc hb hz)
      (div_nonneg hb (by nlinarith [mul_nonneg hb (hz j).le]))
  have hd : 0<1+b*z j := by nlinarith [mul_nonneg hb (hz j).le]
  field_simp [ne_of_gt (hz j),ne_of_gt hm,ne_of_gt hd]

lemma response_input_ratio {c x : I → ℝ} {b C : ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hC : 0<C) (hx : ∀ i,0<x i) (j : I) :
    sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) x j=
      x j/responseRatio c b (density c x) j := by
  have hz:=density_pos hc hx
  have hZ:=mean_pos hc hx
  have hscale : (fun i=>mean c x*density c x i)=x := by
    funext i
    unfold density
    field_simp [ne_of_gt hZ]
  have hh:=sinkhorn_homogeneous (K:=kernel c b) (r:=fun i=>C*c i)
    (c:=fun i=>C*c i) (z:=density c x) (s:=mean c x) (ne_of_gt hZ)
    (fun i=>ne_of_gt (rowDen_pos (kernel_pos hc hb) hz i))
    (fun i=>ne_of_gt (colDen_pos (kernel_pos hc hb) (fun i=>mul_pos hC (hc i)) hz i)) j
  rw [hscale,normalized_response hc hb hC hz (density_mean hc hx)] at hh
  rw [hh]
  change mean c x*(x j/mean c x/responseRatio c b (density c x) j)=_
  field_simp [ne_of_gt hZ,ne_of_gt (responseRatio_pos hc hb hz j)]

lemma reciprocalMean_lower {c z : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b)
    (hz : ∀ i,0<z i) (hs : mean c z=1) : 1/(1+b)≤reciprocalMean c b z := by
  have hm (i : I) : 0<1+b*z i := by nlinarith [mul_nonneg hb (hz i).le]
  have h:=weighted_cauchy (w:=fun i=>c i*(1+b*z i)) (k:=fun i=>1/(1+b*z i))
    (fun i=>(mul_pos (hc i) (hm i)).le)
  have h0 : (∑ i,c i*(1+b*z i))=1+b := by
    change mean c (fun i=>1+b*z i)=1+b
    rw [mean_add,mean_one hcs,mean_const_mul,hs,mul_one]
  have h1 : (∑ i,c i*(1+b*z i)*(1/(1+b*z i)))=1 := by
    calc
      _ = ∑ i,c i := by
        apply Finset.sum_congr rfl
        intro i _
        field_simp [ne_of_gt (hm i)]
      _ = 1 := hcs
  have h2 : (∑ i,c i*(1+b*z i)*(1/(1+b*z i))^2)=reciprocalMean c b z := by
    apply Finset.sum_congr rfl
    intro i _
    field_simp [ne_of_gt (hm i)]
  rw [h0,h1,h2] at h
  have hS : 0<1+b := by linarith
  exact (div_le_iff₀ hS).2 (by nlinarith)

#print axioms weighted_response
#print axioms responseRatio_mean
#print axioms response_input_ratio
#print axioms reciprocalMean_lower
end
end BDRS.WeightedDiagonalDominant
