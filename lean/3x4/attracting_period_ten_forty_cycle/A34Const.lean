import A34Model

/-! # Enclosures of the model constants, positivity, and the referenced step formula -/

namespace BDRS.A34
noncomputable section
open Iv BDRS.Cycle
attribute [local irreducible] U

lemma mem_qIv (n d : ℤ) (hd : 0 < d) : Mem (qIv n d) ((n : ℝ) / d) := by
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  have hU := Ur_pos
  unfold Mem qIv
  have e : (n : ℝ) / d * Ur = ((n * U : ℤ) : ℝ) / d := by push_cast; unfold Ur; ring
  rw [e]
  exact ⟨ediv_le _ _ hd, le_cdiv _ _ hd⟩

set_option maxRecDepth 10000 in
lemma period_pos : (0 : ℤ) < (period : ℤ) := by unfold period; norm_num

lemma mem_s : Mem sIv sR := by
  have h := mem_qIv TqNum (TqDen * (period : ℤ)) (mul_pos (by unfold TqDen; norm_num) period_pos)
  unfold sR qR; push_cast at h ⊢; rwa [div_div]

lemma mem_lam : Mem lamIv lamR := mem_qIv _ _ (by unfold lamqDen; norm_num)
lemma mem_h : Mem hIv hR := mem_mul mem_lam mem_s
lemma hIv_pos : 0 < hIv.lo := by decide +kernel
lemma hR_pos : 0 < hR := by
  have h := mem_h.1; have := Ur_pos
  have h0 : (0 : ℝ) < hIv.lo := by exact_mod_cast hIv_pos
  nlinarith
lemma mem_L : Mem LIv LR := by
  have h50 : Mem ⟨50000 * U, 50000 * U⟩ (50000 : ℝ) := by
    unfold Mem; push_cast; unfold Ur; constructor <;> linarith
  exact mem_dvi h50 mem_h hIv_pos

lemma mem_r (i : Fin 3) : Mem (rIv i) (rR i) := by
  have h0 := mem_qIv r0qNum r0qDen (by unfold r0qDen; norm_num)
  have h1 := mem_qIv r1qNum r1qDen (by unfold r1qDen; norm_num)
  fin_cases i
  · exact h0
  · exact h1
  · exact mem_sub (mem_sub mem_one h0) h1

lemma mem_b (i : Fin 3) : Mem (bIv i) (bR i) := by
  have h0 := mem_qIv b0qNum b0qDen (by unfold b0qDen; norm_num)
  have h1 := mem_qIv b1qNum b1qDen (by unfold b1qDen; norm_num)
  fin_cases i
  · exact h0
  · exact h1
  · exact mem_sub (mem_sub mem_one h0) h1

lemma mem_c (j : Fin 3) : Mem (cIv j) (cR j.castSucc) := by
  have := mem_sub (mem_r j) (mem_mul mem_h (mem_b j))
  fin_cases j <;> exact this

lemma rIv_pos (i : Fin 3) : 0 < (rIv i).lo := by fin_cases i <;> decide +kernel
lemma cIv_pos (j : Fin 3) : 0 < (cIv j).lo := by fin_cases j <;> decide +kernel

lemma pos_of_mem {a : Iv} {x : ℝ} (hx : Mem a x) (ha : 0 < a.lo) : 0 < x := by
  have h0 : (0 : ℝ) < a.lo := by exact_mod_cast ha
  have := hx.1; nlinarith [Ur_pos]

lemma rR_pos (i : Fin 3) : 0 < rR i := pos_of_mem (mem_r i) (rIv_pos i)
lemma cR_pos (j : Fin 4) : 0 < cR j := by
  fin_cases j
  · exact pos_of_mem (mem_c 0) (cIv_pos 0)
  · exact pos_of_mem (mem_c 1) (cIv_pos 1)
  · exact pos_of_mem (mem_c 2) (cIv_pos 2)
  · exact hR_pos

lemma mem_cr (j i : Fin 3) : Mem (crIv j i) (cR j.castSucc / rR i) :=
  mem_dvi (mem_c j) (mem_r i) (rIv_pos i)
lemma mem_hr (i : Fin 3) : Mem (hrIv i) (hR / rR i) := mem_dvi mem_h (mem_r i) (rIv_pos i)

lemma Kmat_pos (i : Fin 3) (j : Fin 4) : 0 < Kmat i j := by
  unfold Kmat; split_ifs
  · exact one_pos
  · exact Real.exp_pos _

lemma rR_sum : ∑ i, rR i = 1 := by simp [Fin.sum_univ_three, rR]; try ring
lemma cR_sum : ∑ j, cR j = 1 := by
  simp [Fin.sum_univ_four, cR, rR, bR]; try ring

lemma qcol_pos (x : Fin 3 → ℝ) (j : Fin 4) : 0 < qcol x j :=
  div_pos (cR_pos j) (Finset.sum_pos (fun i _ => mul_pos (Kmat_pos i j) (Real.exp_pos _))
    Finset.univ_nonempty)

lemma rowDen_q_pos (x xp : Fin 3 → ℝ) (i : Fin 3) :
    0 < rowDen Kmat (fun j => qcol x j ^ 2 / qcol xp j) i :=
  rowDen_pos (fun i j => Kmat_pos i j) (fun j => div_pos (pow_pos (qcol_pos x j) 2) (qcol_pos xp j)) i

section terms
variable (x v : Fin 3 → ℝ) (m : Fin 3)

lemma etaR_fun_shift (f : Fin 3 → ℝ) (c : ℝ) (g : Fin 3 → ℝ) (hg : ∀ l, g l = f l - c) (j : Fin 3) :
    etaR g j = etaR f j := by
  have : g = fun l => f l - c := funext hg
  rw [this, etaR_shift]

lemma term_diag (i : Fin 3) :
    Kmat i i.castSucc * (cR i.castSucc * Dcol (fun l => x l - v l) i.castSucc /
        Dcol x i.castSucc ^ 2) * Real.exp (x i + v i) / rR i =
      cR i.castSucc / rR i * GR (fun l => x l - x m) (fun l => v l - v m) i := by
  have hK : Kmat i i.castSucc = 1 := by simp [Kmat_apply]
  have e1 : etaR (fun l => x l - x m) i = etaR x i := etaR_shift x (x m) i
  have e2 : etaR (fun l => (x l - x m) - (v l - v m)) i = etaR (fun l => x l - v l) i :=
    etaR_fun_shift (fun l => x l - v l) (x m - v m) _ (fun l => by ring) i
  rw [hK, Dcol_anchor, Dcol_anchor]
  simp only [GR, e1, e2]
  have p1 : 0 < 1 + etaR x i := by unfold etaR leakR; positivity
  have p2 : 0 < 1 + etaR (fun l => x l - v l) i := by unfold etaR leakR; positivity
  rw [Real.exp_sub, Real.exp_add]
  have hr := (rR_pos i).ne'
  field_simp
  try ring

lemma term_off (i j : Fin 3) (hij : i ≠ j) :
    Kmat i j.castSucc * (cR j.castSucc * Dcol (fun l => x l - v l) j.castSucc /
        Dcol x j.castSucc ^ 2) * Real.exp (x i + v i) / rR i =
      cR j.castSucc / rR i *
        (ER (fun l => x l - x m) (fun l => v l - v m) i j *
          GR (fun l => x l - x m) (fun l => v l - v m) j) := by
  have hK : Kmat i j.castSucc = Real.exp (-LR) := by
    simp only [Kmat_apply, Fin.val_castSucc]
    rw [if_neg]; push_neg
    exact ⟨by omega, fun h => hij (Fin.ext h.symm)⟩
  have e1 : etaR (fun l => x l - x m) j = etaR x j := etaR_shift x (x m) j
  have e2 : etaR (fun l => (x l - x m) - (v l - v m)) j = etaR (fun l => x l - v l) j :=
    etaR_fun_shift (fun l => x l - v l) (x m - v m) _ (fun l => by ring) j
  rw [hK, Dcol_anchor, Dcol_anchor]
  simp only [GR, ER, leakR, e1, e2]
  have p1 : 0 < 1 + etaR x j := by unfold etaR leakR; positivity
  have p2 : 0 < 1 + etaR (fun l => x l - v l) j := by unfold etaR leakR; positivity
  have hr := (rR_pos i).ne'
  rw [show x i - x m - (x j - x m) + (v i - v m - (v j - v m)) - LR =
      (x i + v i) + (x j - v j) - 2 * x j + (-LR) by ring]
  simp only [Real.exp_add, Real.exp_sub, show (2 : ℝ) * x j = x j + x j by ring]
  field_simp
  try ring

lemma term_weak (i : Fin 3) :
    Kmat i 3 * (cR 3 * Dcol (fun l => x l - v l) 3 / Dcol x 3 ^ 2) * Real.exp (x i + v i) / rR i =
      hR / rR i * PR (fun l => x l - x m) (fun l => v l - v m) i := by
  have hK : Kmat i 3 = 1 := by simp [Kmat_apply]
  rw [hK, Dcol_weak, Dcol_weak]
  simp only [PR, BR, ZR, cR, Matrix.cons_val]
  have hr := (rR_pos i).ne'
  simp only [Real.exp_sub, Real.exp_add]
  field_simp
  try ring

end terms

lemma rowDen_split (x v : Fin 3 → ℝ) (i : Fin 3) :
    rowDen Kmat (fun j => qcol x j ^ 2 / qcol (fun l => x l - v l) j) i * Real.exp (x i + v i) / rR i =
      Kmat i 0 * (cR 0 * Dcol (fun l => x l - v l) 0 / Dcol x 0 ^ 2) * Real.exp (x i + v i) / rR i +
      Kmat i 1 * (cR 1 * Dcol (fun l => x l - v l) 1 / Dcol x 1 ^ 2) * Real.exp (x i + v i) / rR i +
      Kmat i 2 * (cR 2 * Dcol (fun l => x l - v l) 2 / Dcol x 2 ^ 2) * Real.exp (x i + v i) / rR i +
      Kmat i 3 * (cR 3 * Dcol (fun l => x l - v l) 3 / Dcol x 3 ^ 2) * Real.exp (x i + v i) / rR i := by
  simp only [rowDen, Fin.sum_univ_four, qq]
  ring

/-- The BDRS row load in the referenced form. -/
lemma rowDen_ref0 (x v : Fin 3 → ℝ) (m : Fin 3) :
    rowDen Kmat (fun j => qcol x j ^ 2 / qcol (fun l => x l - v l) j) 0 *
        Real.exp (x 0 + v 0) / rR 0 =
      PhiR (fun l => x l - x m) (fun l => v l - v m) 0 := by
  rw [rowDen_split]
  erw [term_diag x v m 0, term_off x v m 0 1 (by decide), term_off x v m 0 2 (by decide), term_weak x v m 0]
  simp only [PhiR, oAi_0, oBi_0]; ring

lemma rowDen_ref1 (x v : Fin 3 → ℝ) (m : Fin 3) :
    rowDen Kmat (fun j => qcol x j ^ 2 / qcol (fun l => x l - v l) j) 1 *
        Real.exp (x 1 + v 1) / rR 1 =
      PhiR (fun l => x l - x m) (fun l => v l - v m) 1 := by
  rw [rowDen_split]
  erw [term_off x v m 1 0 (by decide), term_diag x v m 1, term_off x v m 1 2 (by decide), term_weak x v m 1]
  simp only [PhiR, oAi_1, oBi_1]; ring

lemma rowDen_ref2 (x v : Fin 3 → ℝ) (m : Fin 3) :
    rowDen Kmat (fun j => qcol x j ^ 2 / qcol (fun l => x l - v l) j) 2 *
        Real.exp (x 2 + v 2) / rR 2 =
      PhiR (fun l => x l - x m) (fun l => v l - v m) 2 := by
  rw [rowDen_split]
  erw [term_off x v m 2 0 (by decide), term_off x v m 2 1 (by decide), term_diag x v m 2, term_weak x v m 2]
  simp only [PhiR, oAi_2, oBi_2]; ring

theorem rowDen_referenced (x v : Fin 3 → ℝ) (m i : Fin 3) :
    rowDen Kmat (fun j => qcol x j ^ 2 / qcol (fun l => x l - v l) j) i *
        Real.exp (x i + v i) / rR i =
      PhiR (fun l => x l - x m) (fun l => v l - v m) i := by
  fin_cases i
  · exact rowDen_ref0 x v m
  · exact rowDen_ref1 x v m
  · exact rowDen_ref2 x v m

/-- `rowNext` in the referenced form. -/
lemma rowNext_referenced (x v : Fin 3 → ℝ) (m i : Fin 3) :
    rowNext x (fun l => x l - v l) i =
      x i + v i - Real.log (PhiR (fun l => x l - x m) (fun l => v l - v m) i) := by
  have hR := rowDen_q_pos x (fun l => x l - v l) i
  have hid := rowDen_referenced x v m i
  have hPhi : 0 < PhiR (fun l => x l - x m) (fun l => v l - v m) i := by
    rw [← hid]; exact div_pos (mul_pos hR (Real.exp_pos _)) (rR_pos i)
  unfold rowNext
  rw [← hid, Real.log_div (rR_pos i).ne' hR.ne', Real.log_div (mul_pos hR (Real.exp_pos _)).ne'
    (rR_pos i).ne', Real.log_mul hR.ne' (Real.exp_pos _).ne', Real.log_exp]
  ring

/-- The referenced row load along a reduced state. -/
def PhiS (σ : E4) (m i : Fin 3) : ℝ :=
  PhiR (fun l => xOf σ l - xOf σ m) (fun l => vOf σ l - vOf σ m) i
def AccS (σ : E4) (m i : Fin 3) : ℝ := -Real.log (1 - (1 - PhiS σ m i))

/-- The exact step in referenced form, for any reference row `m`. -/
lemma stepR_referenced (σ : E4) (m : Fin 3) :
    stepR σ = ![σ 0 + (σ 2 + (AccS σ m 0 - AccS σ m 2)), σ 1 + (σ 3 + (AccS σ m 1 - AccS σ m 2)),
      σ 2 + (AccS σ m 0 - AccS σ m 2), σ 3 + (AccS σ m 1 - AccS σ m 2)] := by
  have h := fun i => rowNext_referenced (xOf σ) (vOf σ) m i
  funext k
  simp only [stepR, h, AccS, PhiS, sub_sub_cancel]
  fin_cases k <;> simp [xOf, vOf] <;> ring

end
end BDRS.A34
