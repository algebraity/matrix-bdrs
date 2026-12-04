import Ma36Fixed

/-!
# The derivative of the rotated map at the cycle point
-/

namespace BDRS.Ma36
open BDRS.CR43 Filter
open scoped BigOperators Topology
noncomputable section

lemma hessV_Jop (y v : Col → ℝ) (j : Col) :
    hessV K r y v j = pmarg K r y j * v j - pmarg K r y j * Jop K r y v j := by
  have hp := pmarg_pos hK hr y j
  have e1 : pmarg K r y j * Jop K r y v j = ∑ p, r p * piv K y p j * rowMean K y v p := by
    unfold Jop Pop rowMean
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro p _; field_simp
  have e2 : pmarg K r y j * v j = ∑ p, r p * piv K y p j * v j := by
    unfold pmarg; rw [Finset.sum_mul]
  unfold hessV
  rw [e1, e2, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl; intro p _; ring

lemma mlog_contDiff : ContDiff ℝ 1 fun y : Col → ℝ => mlog K r c y := by
  classical
  apply contDiff_pi.2; intro j
  unfold mlog
  exact (contDiff_apply ℝ (fun _ => ℝ) j).sub
    ((((contDiff_apply ℝ (fun _ => ℝ) j).comp (pmarg_contDiff (r := r) hK)).div_const (c j)).log
      fun y => (div_pos (pmarg_pos hK hr y j) (hc j)).ne')

lemma mlog_fderiv (y v : Col → ℝ) :
    fderiv ℝ (fun y => mlog K r c y) y v = fun j => Jop K r y v j := by
  classical
  have h1 := ((mlog_contDiff).differentiable one_ne_zero
    (y + (0:ℝ) • v)).hasFDerivAt.comp_hasDerivAt (0:ℝ) (line_hasDerivAt y v 0)
  simp only [zero_smul, add_zero] at h1
  funext j
  have h2 := (hasDerivAt_pi.1 h1) j
  have hp := pmarg_pos hK hr y j
  -- The same derivative along the line, from the potential calculus.
  have h3 : HasDerivAt (fun t => mlog K r c (lineAt y v t) j)
      (v j - hessV K r y v j / pmarg K r y j) 0 := by
    have hpl := pmarg_line_deriv (r := r) hK y v 0 j
    have hl0 : lineAt y v 0 = y := by funext k; simp [lineAt]
    rw [hl0] at hpl
    have hlin : HasDerivAt (fun t => lineAt y v t j) (v j) 0 := by
      simpa [lineAt] using ((hasDerivAt_id' (0:ℝ)).mul_const (v j)).const_add (y j)
    have hlog := (hpl.div_const (c j)).log (by rw [hl0]; exact (div_pos hp (hc j)).ne')
    rw [hl0] at hlog
    unfold mlog
    convert hlin.sub hlog using 1
    have hcj := (hc j).ne'
    field_simp
  have hfun : (fun t => mlog K r c (lineAt y v t) j) =
      fun t => ((fun y => mlog K r c y) ∘ fun t => y + t • v) t j := by
    funext t; simp [lineAt_eq]
  rw [hfun] at h3
  rw [h2.unique h3, hessV_Jop]
  field_simp; ring

/-! ## The Jacobian at the cycle input -/

def ystar : Col → ℝ := fun j => 2 * bstar j - astar j

lemma Jop_const (y v : Col → ℝ) (t : ℝ) (j : Col) :
    Jop K r (fun k => y k + t) v j = Jop K r y v j := by
  unfold Jop Pop; simp only [piv_shift hK, pmarg_shift hK]

lemma Jop_ystar (v : Col → ℝ) (j : Col) :
    Jop K r ystar v j = ∑ h, (JQ j h : ℝ) * v h := by
  have hy : ystar = fun k => Real.log (zr k) +
      (meanv (fun k => Real.log (u1r k)) - 2 * meanv (fun k => Real.log (u2r k))) := ystar_eq
  rw [hy, Jop_const]
  unfold Jop Pop
  simp_rw [piv_logz, pmarg_logz]
  unfold JQ
  have hp := pQ_pos j
  simp only [Rat.cast_div, rs_cast, Rat.cast_mul]
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro h _
  rw [Finset.sum_div, Finset.sum_mul]
  apply Finset.sum_congr rfl; intro p _
  unfold r; field_simp

def Gr (j h : Col) : ℝ := (Gt j h : ℝ)

lemma Nm_deriv_apply (v : Col → ℝ) (j : Col) :
    Jop K r ystar v j - (∑ k, Jop K r ystar v k) / 6 = ∑ h, Gr j h * v h := by
  simp only [Jop_ystar]
  have e : ∀ h, Gr j h = (JQ j h : ℝ) - (∑ k, (JQ k h : ℝ)) / 6 := by
    intro h
    unfold Gr; rw [← G_table]; unfold GQ; push_cast; rw [s6_cast]
  simp_rw [e]
  rw [Finset.sum_comm (f := fun k h => (JQ k h : ℝ) * v h)]
  rw [Finset.sum_div, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl; intro h _
  rw [← Finset.sum_mul]; ring

/-! ## The derivative as a linear map -/

def unshiftCL : (Col → ℝ) →L[ℝ] (Col → ℝ) :=
  ContinuousLinearMap.pi fun j => ContinuousLinearMap.proj (j + 1)

lemma unshiftCL_apply (x : Col → ℝ) : unshiftCL x = unshiftv x := rfl

def meanL : (Col → ℝ) →ₗ[ℝ] (Col → ℝ) where
  toFun x := fun j => x j - (∑ k, x k) / 6
  map_add' x y := by funext j; simp [Finset.sum_add_distrib]; ring
  map_smul' a x := by
    funext j; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Pi.add_apply]
    rw [← Finset.mul_sum]; ring

def meanCL : (Col → ℝ) →L[ℝ] (Col → ℝ) := LinearMap.toContinuousLinearMap meanL

def GrL : (Col → ℝ) →ₗ[ℝ] (Col → ℝ) where
  toFun v := fun i => ∑ k, Gr i k * v k
  map_add' x y := by funext i; simp [mul_add, Finset.sum_add_distrib]
  map_smul' a x := by
    funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro k _; ring

def GrCL : (Col → ℝ) →L[ℝ] (Col → ℝ) := LinearMap.toContinuousLinearMap GrL

def AffL : ((Col → ℝ) × (Col → ℝ)) →ₗ[ℝ] (Col → ℝ) where
  toFun s := fun j => 2 * s.2 j - s.1 j
  map_add' x y := by funext j; simp; ring
  map_smul' a x := by funext j; simp; ring

def AffCL : ((Col → ℝ) × (Col → ℝ)) →L[ℝ] (Col → ℝ) := LinearMap.toContinuousLinearMap AffL

/-- The derivative of `G` at the cycle point. -/
def DG : ((Col → ℝ) × (Col → ℝ)) →L[ℝ] ((Col → ℝ) × (Col → ℝ)) :=
  (unshiftCL.comp (ContinuousLinearMap.snd ℝ _ _)).prod (unshiftCL.comp (GrCL.comp AffCL))

lemma DG_apply (h : (Col → ℝ) × (Col → ℝ)) :
    DG h = (unshiftv h.2, unshiftv fun i => ∑ k, Gr i k * (2 * h.2 k - h.1 k)) := rfl

lemma Nm_hasFDerivAt :
    HasFDerivAt Nm (meanCL.comp (fderiv ℝ (fun y => mlog K r c y) ystar)) ystar := by
  have hm := ((mlog_contDiff).differentiable one_ne_zero ystar).hasFDerivAt
  have : Nm = meanCL ∘ fun y => mlog K r c y := rfl
  rw [this]
  exact meanCL.hasFDerivAt.comp ystar hm

theorem Gmap_hasFDerivAt : HasFDerivAt Gmap DG sstar := by
  have hA : AffCL sstar = ystar := rfl
  have h2 := Nm_hasFDerivAt
  rw [← hA] at h2
  have h3 := unshiftCL.hasFDerivAt.comp sstar (h2.comp sstar AffCL.hasFDerivAt)
  have h1 := (unshiftCL.comp (ContinuousLinearMap.snd ℝ (Col → ℝ) (Col → ℝ))).hasFDerivAt
    (x := sstar)
  have h := h1.prodMk h3
  have hfun : Gmap = fun s => ((unshiftCL.comp (ContinuousLinearMap.snd ℝ (Col → ℝ) (Col → ℝ))) s,
      (unshiftCL ∘ (Nm ∘ AffCL)) s) := rfl
  rw [hfun]
  refine h.congr_fderiv ?_
  apply ContinuousLinearMap.ext; intro v
  apply Prod.ext
  · rfl
  · funext j
    show unshiftv (meanCL (fderiv ℝ (fun y => mlog K r c y) (AffCL sstar) (AffCL v))) j =
      unshiftv (fun i => ∑ k, Gr i k * AffCL v k) j
    rw [hA, mlog_fderiv]
    show Jop K r ystar (AffCL v) (j + 1) - (∑ k, Jop K r ystar (AffCL v) k) / 6 =
      ∑ k, Gr (j + 1) k * AffCL v k
    rw [Nm_deriv_apply]

end
end BDRS.Ma36
