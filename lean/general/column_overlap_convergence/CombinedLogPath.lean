import ColumnWeights
import DoubleOverlap
import LogPath
import Oscillation

namespace BDRS.ColumnOverlap
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.MarginalOverlap BDRS.Oscillation
open Set
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def combinedRate (r : I → ℝ) (c : J → ℝ) (spread : I → I → ℝ) (lower upper : J → J → ℝ) : ℝ :=
  (1-∑ i, overlapWeight r spread i)*(1-∑ h, columnWeight c lower upper h)

theorem combined_logMap_difference_bound {K : I → J → ℝ} {r : I → ℝ} {c x y : J → ℝ}
    {spread : I → I → ℝ} {lower upper : J → J → ℝ} {lo hi : ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h)
    (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h)
    (hx : x ∈ inputBox j0 (imageLo c upper) (imageHi c lower))
    (hy : y ∈ inputBox j0 (imageLo c upper) (imageHi c lower))
    (hv : ∀ j, lo ≤ x j-y j ∧ x j-y j ≤ hi) (j l : J) :
    (logMap K r c x j-logMap K r c y j)-(logMap K r c x l-logMap K r c y l) ≤
      combinedRate r c spread lower upper*(hi-lo) := by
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
  have hbound : ∀ t ∈ Icc (0:ℝ) 1, deriv f t ≤ combinedRate r c spread lower upper*(hi-lo) := by
    intro t ht
    rw [(hd t).deriv]
    have hz : ∀ h, 0 < expPath y v t h := fun h => Real.exp_pos _
    have hA := rowProb_pos hK hz
    have hpost := posterior_lower hr hA hs (rowProb_spread hK hz hcross)
    have hcol : ∀ i h, columnWeight c lower upper h ≤ rowProb K (expPath y v t) i h :=
      fun i h => rowProb_column_lower j0 hK hc hlopos hhipos hhi (hpath t ht) i h
    exact double_overlap_difference_bound hcol (rowProb_sum hK hz) hpost (posterior_sum hr hA) hv j l
  have hf : Differentiable ℝ f := fun t => (hd t).differentiableAt
  have h := (convex_Icc (0:ℝ) 1).image_sub_le_mul_sub_of_deriv_le hf.continuous.continuousOn
    hf.differentiableOn (fun t ht => hbound t (interior_subset ht)) 0 (by simp) 1 (by simp) (by norm_num)
  have hzero : (fun h => y h+0*v h) = y := by ext h; ring
  have hone : (fun h => y h+1*v h) = x := by ext h; dsimp [v]; ring
  dsimp [f] at h
  rw [hzero,hone] at h
  norm_num at h
  linarith

lemma combined_normalizedLogMap_contraction {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {spread : I → I → ℝ} {lower upper : J → J → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h)
    (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h)
    (hκ : 0 ≤ combinedRate r c spread lower upper) :
    ∀ x ∈ inputBox j0 (imageLo c upper) (imageHi c lower),
    ∀ y ∈ inputBox j0 (imageLo c upper) (imageHi c lower),
    osc (normalizedLogMap K r c j0 x-normalizedLogMap K r c j0 y) ≤
      combinedRate r c spread lower upper*osc (x-y) := by
  intro x hx y hy
  have heq : osc (normalizedLogMap K r c j0 x-normalizedLogMap K r c j0 y) =
      osc (logMap K r c x-logMap K r c y) := by
    apply osc_congr
    intro j l
    dsimp [normalizedLogMap]
    ring
  rw [heq]
  obtain ⟨jmin,_,hmin⟩ := Finset.exists_min_image Finset.univ (fun j => x j-y j) Finset.univ_nonempty
  obtain ⟨jmax,_,hmax⟩ := Finset.exists_max_image Finset.univ (fun j => x j-y j) Finset.univ_nonempty
  have hv : ∀ j, x jmin-y jmin ≤ x j-y j ∧ x j-y j ≤ x jmax-y jmax :=
    fun j => ⟨hmin j (Finset.mem_univ _),hmax j (Finset.mem_univ _)⟩
  apply osc_le
  intro j l
  have hb := combined_logMap_difference_bound j0 hK hr hc hs hcross hlopos hhipos hhi hx hy hv j l
  have hrange := difference_le_osc (x-y) jmax jmin
  have hscale := mul_le_mul_of_nonneg_left hrange hκ
  dsimp only [Pi.sub_apply] at *
  linarith

#print axioms combined_normalizedLogMap_contraction
end
end BDRS.ColumnOverlap
