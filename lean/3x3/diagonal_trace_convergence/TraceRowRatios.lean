import TraceProjectiveMap
import TraceOffAlgebra

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 450000

def rowOffRatio (K : Index → Index → ℝ) (x : Vec) (i : Index) : ℝ :=
  ∑ j,off K i j*Real.exp (x j-x i)
lemma rowOffRatio_nonneg {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) (x : Vec) (i : Index) :
    0≤rowOffRatio K x i := Finset.sum_nonneg (fun j _ =>
      mul_nonneg (off_nonneg hK i j) (Real.exp_pos _).le)
lemma rowOffRatio_identity {K : Index → Index → ℝ} (hdiag : ∀ i,K i i=1) (x : Vec) (i : Index) :
    1+rowOffRatio K x i=rowDen K (profile x) i/profile x i := by
  have hterm (j : Index) : K i j*profile x j/profile x i=
      (if i=j then (1:ℝ) else 0)+off K i j*Real.exp (x j-x i) := by
    by_cases hij : i=j
    · subst j
      simp [hdiag,off,profile,Real.exp_ne_zero]
    · simp only [hij,ite_false,off]
      rw [Real.exp_sub]
      dsimp [profile]
      ring
  symm
  calc
    _ =∑ j,K i j*profile x j/profile x i := by unfold rowDen; rw [Finset.sum_div]
    _ =∑ j,((if i=j then (1:ℝ) else 0)+off K i j*Real.exp (x j-x i)) :=
      Finset.sum_congr rfl (fun j _ => hterm j)
    _ =_ := by rw [Finset.sum_add_distrib]; simp [rowOffRatio]

lemma potential_row_logs {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (x : Vec) : potential K x=∑ i,Real.log (1+rowOffRatio K x i) := by
  unfold potential
  rw [←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [rowOffRatio_identity hdiag x i,Real.log_div (ne_of_gt (rowDen_pos hK (profile_pos x) i))
    (ne_of_gt (profile_pos x i))]
  simp [profile]
lemma rowOffRatio_log_le_potential {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (x : Vec) (i : Index) :
    Real.log (1+rowOffRatio K x i)≤potential K x := by
  rw [potential_row_logs hK hdiag]
  exact Finset.single_le_sum (fun k _ => (show 0≤Real.log (1+rowOffRatio K x k) from
      Real.log_nonneg (by linarith [rowOffRatio_nonneg hK x k])))
    (Finset.mem_univ i)
lemma rowOffRatio_le_exp_potential {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (x : Vec) (i : Index) : rowOffRatio K x i≤Real.exp (potential K x)-1 := by
  have hh := Real.exp_le_exp.2 (rowOffRatio_log_le_potential hK hdiag x i)
  rw [Real.exp_log (by linarith [rowOffRatio_nonneg hK x i] : 0<1+rowOffRatio K x i)] at hh
  linarith

lemma exp_le_one_add_two {s : ℝ} (hs : 0≤s) (hhalf : s≤(1:ℝ)/2) : Real.exp s≤1+2*s := by
  have hlt : s<1 := by linarith
  have hh := Real.exp_bound_div_one_sub_of_interval hs hlt
  have hr : 1/(1-s)≤1+2*s := by
    apply (div_le_iff₀ (by linarith : 0<1-s)).2
    nlinarith [mul_nonneg hs (by linarith : 0≤1-2*s)]
  exact hh.trans hr

lemma rowOffRatio_add_bound {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (x v : Vec) (hv : ‖v‖≤(1:ℝ)/4) (i : Index) : rowOffRatio K (x+v) i≤2*rowOffRatio K x i := by
  have hehalf : Real.exp ((1:ℝ)/2)≤2 := by
    have hh := exp_le_one_add_two (by norm_num : (0:ℝ)≤1/2) le_rfl
    norm_num at hh
    exact hh
  have hterm (j : Index) : off K i j*Real.exp ((x+v) j-(x+v) i)≤
      2*(off K i j*Real.exp (x j-x i)) := by
    have hvi := abs_le.1 (abs_coordinate_le_norm v i)
    have hvj := abs_le.1 (abs_coordinate_le_norm v j)
    have hd : v j-v i≤(1:ℝ)/2 := by linarith
    have he := (Real.exp_le_exp.2 hd).trans hehalf
    have hh := mul_le_mul_of_nonneg_left he
      (mul_nonneg (off_nonneg hK i j) (Real.exp_pos (x j-x i)).le)
    change off K i j*Real.exp ((x j+v j)-(x i+v i))≤_
    rw [show (x j+v j)-(x i+v i)=(x j-x i)+(v j-v i) by ring,Real.exp_add]
    nlinarith
  calc
    _ ≤∑ j,2*(off K i j*Real.exp (x j-x i)) := Finset.sum_le_sum (fun j _ => hterm j)
    _ =_ := by rw [←Finset.mul_sum]; rfl

lemma actual_diagonal_posterior {K : Index → Index → ℝ}
    (hdiag : ∀ i,K i i=1) (x : Vec) (i : Index) :
    rowProb K (profile x) i i=1/(1+rowOffRatio K x i) := by
  have hh := rowOffRatio_identity hdiag x i
  have he : rowDen K (profile x) i=(1+rowOffRatio K x i)*profile x i :=
    (div_eq_iff (ne_of_gt (profile_pos x i))).1 hh.symm
  unfold rowProb
  rw [hdiag,he]
  field_simp [ne_of_gt (profile_pos x i)]
lemma actual_off_posterior_le_ratio {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (x : Vec) {i j : Index} (hij : i≠j) :
    rowProb K (profile x) i j≤rowOffRatio K x i := by
  have hden : profile x i≤rowDen K (profile x) i := by
    change profile x i≤∑ k,K i k*profile x k
    have hh := Finset.single_le_sum (fun k _ => (mul_pos (hK i k) (profile_pos x k)).le) (Finset.mem_univ i)
    simpa only [hdiag,one_mul] using hh
  have hh := div_le_div_of_nonneg_left (mul_pos (hK i j) (profile_pos x j)).le (profile_pos x i) hden
  have he : K i j*profile x j/profile x i=off K i j*Real.exp (x j-x i) := by
    simp only [off,hij,ite_false]
    rw [Real.exp_sub]
    dsimp [profile]
    ring
  have hs : off K i j*Real.exp (x j-x i)≤rowOffRatio K x i :=
    Finset.single_le_sum (fun k _ => mul_nonneg (off_nonneg hK i k) (Real.exp_pos (x k-x i)).le)
      (Finset.mem_univ j)
  exact hh.trans (he.le.trans hs)

theorem actual_column_window_of_row_ratios {K : Index → Index → ℝ} {r : ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (x : Vec)
    (hr : ∀ i,rowOffRatio K x i≤r) (j : Index) :
    1-r≤mass K (profile x) j ∧ mass K (profile x) j≤1+2*r := by
  have hd : 1-rowOffRatio K x j≤rowProb K (profile x) j j := by
    rw [actual_diagonal_posterior hdiag]
    apply (le_div_iff₀ (by linarith [rowOffRatio_nonneg hK x j] : 0<1+rowOffRatio K x j)).2
    nlinarith [sq_nonneg (rowOffRatio K x j)]
  have hlo := posterior_le_mass hK (profile_pos x) j j
  have hpiece (i : Index) : rowProb K (profile x) i j≤(if i=j then (1:ℝ) else r) := by
    by_cases hij : i=j
    · subst i
      simpa using posterior_le_one hK (profile_pos x) j j
    · simp only [hij,ite_false]
      exact (actual_off_posterior_le_ratio hK hdiag x hij).trans (hr i)
  have hsum : mass K (profile x) j≤∑ i : Index,(if i=j then (1:ℝ) else r) :=
    Finset.sum_le_sum (fun i _ => hpiece i)
  have hcount : (∑ i : Index,if i=j then (1:ℝ) else r)=1+2*r := by
    fin_cases j <;> norm_num [Fin.sum_univ_three] <;> ring
  exact ⟨by linarith [hr j],hsum.trans_eq hcount⟩

#print axioms rowOffRatio_le_exp_potential
#print axioms rowOffRatio_add_bound
#print axioms actual_column_window_of_row_ratios
end
end BDRS.DiagonalTrace
