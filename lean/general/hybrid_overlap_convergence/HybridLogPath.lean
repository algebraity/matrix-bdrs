import HybridJacobian

namespace BDRS.HybridOverlap
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.MarginalOverlap BDRS.Oscillation BDRS.ColumnOverlap
open Set
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
set_option maxHeartbeats 0

theorem hybrid_logMap_difference_bound {K : I → J → ℝ} {r : I → ℝ} {c x y : J → ℝ}
    {spread : I → I → ℝ} {lower upper : J → J → ℝ} {g : ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h)
    (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h)
    (hg : 1 ≤ g) (hglobal : ∀ i l j h, K i j*K l h ≤ g^2*K l j*K i h)
    (hx : x ∈ inputBox j0 (imageLo c upper) (imageHi c lower))
    (hy : y ∈ inputBox j0 (imageLo c upper) (imageHi c lower))
    (j l : J) :
    (logMap K r c x j-logMap K r c y j)-(logMap K r c x l-logMap K r c y l) ≤
      hybridRate r c spread lower upper g*osc (x-y) := by
  let v : J → ℝ := fun j => x j-y j
  let f : ℝ → ℝ := fun t => logMap K r c (fun h => y h+t*v h) j-
    logMap K r c (fun h => y h+t*v h) l
  have hpath : ∀ t ∈ Icc (0:ℝ) 1, (fun h => y h+t*v h) ∈ inputBox j0 (imageLo c upper) (imageHi c lower) := by
    intro t ht
    have hconv := pairBox_convex j0
      (fun j h => 2*imageLo c upper j h-imageHi c lower j h)
      (fun j h => 2*imageHi c lower j h-imageLo c upper j h)
    have hmem := hconv hy hx (a := 1-t) (b := t) (by linarith [ht.2]) ht.1 (by ring)
    change (1-t) • y+t • x ∈ inputBox j0 (imageLo c upper) (imageHi c lower) at hmem
    have heq : (fun h => y h+t*v h) = (1-t) • y+t • x := by
      ext h
      simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
      dsimp [v]
      ring
    rw [heq]
    exact hmem
  have hd : ∀ t, HasDerivAt f
      ((∑ h, jacobianRows (rowProb K (expPath y v t))
          (posterior r (rowProb K (expPath y v t))) j h*v h)-
        (∑ h, jacobianRows (rowProb K (expPath y v t))
          (posterior r (rowProb K (expPath y v t))) l h*v h)) t := by
    intro t
    exact (logMap_path_derivative y v t hK hr j).sub (logMap_path_derivative y v t hK hr l)
  have hbound : ∀ t ∈ Icc (0:ℝ) 1, deriv f t ≤ hybridRate r c spread lower upper g*osc (x-y) := by
    intro t ht
    rw [(hd t).deriv]
    have hjac := hybrid_jacobian_osc (v := v) j0 hK hr hc hs hcross
      hlopos hhipos hhi hg hglobal (hpath t ht)
    exact (difference_le_osc _ j l).trans hjac
  have hf : Differentiable ℝ f := fun t => (hd t).differentiableAt
  have h := (convex_Icc (0:ℝ) 1).image_sub_le_mul_sub_of_deriv_le hf.continuous.continuousOn
    hf.differentiableOn (fun t ht => hbound t (interior_subset ht)) 0 (by simp) 1 (by simp) (by norm_num)
  have hzero : (fun h => y h+0*v h) = y := by ext h; ring
  have hone : (fun h => y h+1*v h) = x := by ext h; dsimp [v]; ring
  dsimp [f] at h
  rw [hzero,hone] at h
  norm_num at h
  linarith

lemma hybrid_normalizedLogMap_contraction {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {spread : I → I → ℝ} {lower upper : J → J → ℝ} {g : ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h)
    (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h)
    (hg : 1 ≤ g) (hglobal : ∀ i l j h, K i j*K l h ≤ g^2*K l j*K i h)
    (hκ : 0 ≤ hybridRate r c spread lower upper g) :
    ∀ x ∈ inputBox j0 (imageLo c upper) (imageHi c lower),
    ∀ y ∈ inputBox j0 (imageLo c upper) (imageHi c lower),
    osc (normalizedLogMap K r c j0 x-normalizedLogMap K r c j0 y) ≤
      hybridRate r c spread lower upper g*osc (x-y) := by
  intro x hx y hy
  have heq : osc (normalizedLogMap K r c j0 x-normalizedLogMap K r c j0 y) =
      osc (logMap K r c x-logMap K r c y) := by
    apply osc_congr
    intro j l
    dsimp [normalizedLogMap]
    ring
  rw [heq]
  apply osc_le
  intro j l
  exact hybrid_logMap_difference_bound j0 hK hr hc hs hcross hlopos hhipos hhi hg hglobal hx hy j l

#print axioms hybrid_normalizedLogMap_contraction
end
end BDRS.HybridOverlap
