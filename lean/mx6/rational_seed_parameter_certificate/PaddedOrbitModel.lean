import OrbitModelBridge

namespace BDRS.RationalRoot
open BDRS.OrbitBlocksSix
open scoped BigOperators Fin.NatCast
noncomputable section
variable {L : Type*} [Fintype L]

lemma periodLength_le_six (p : Fin 4) : periodLength p≤6 := by
  fin_cases p <;> norm_num [periodLength]

/-- A finite exact sum identity. Padding is used only in the private Newton model. -/
lemma sum_padded_six (p : Fin 4) (f : Fin 6 → ℝ) :
    (∑ i : Fin (periodLength p), f (i.val:Fin 6))=
      ∑ s : Fin 6, if s.val<periodLength p then f s else 0 := by
  fin_cases p
  · change (∑ i : Fin 1, f (i.val:Fin 6))=_
    norm_num [periodLength,Fin.sum_univ_succ]
  · change (∑ i : Fin 2, f (i.val:Fin 6))=_
    norm_num [periodLength,Fin.sum_univ_succ]
  · change (∑ i : Fin 3, f (i.val:Fin 6))=_
    norm_num [periodLength,Fin.sum_univ_succ]
  · change (∑ i : Fin 6, f (i.val:Fin 6))=_
    norm_num [periodLength,Fin.sum_univ_succ]

def paddedIndex (periods : L → Fin 4) (i : L × Fin 6) (j : Fin 6) : Fin 6 :=
  ((((j.val:Fin (periodLength (periods i.1)))-(i.2.val:Fin (periodLength (periods i.1)))).val):Fin 6)
def paddedRaw (periods : L → Fin 4) (center : L → Fin 6 → ℝ) (z : Fin 6 → ℝ)
    (i : L × Fin 6) (j : Fin 6) : ℝ := center i.1 (paddedIndex periods i j)*z j
def paddedP (periods : L → Fin 4) (center : L → Fin 6 → ℝ) (z : Fin 6 → ℝ)
    (i : L × Fin 6) : Fin 6 → ℝ := normalizeRow (paddedRaw periods center z i)
def paddedCs (periods : L → Fin 4) (controls : L → Fin 6 → Option (Fin 6))
    (i : L × Fin 6) (j : Fin 6) : Option (Fin 6) := controls i.1 (paddedIndex periods i j)
def paddedB (periods : L → Fin 4) (bw : L → ℝ) (i : L × Fin 6) : ℝ :=
  if i.2.val<periodLength (periods i.1) then bw i.1/(periodLength (periods i.1):ℝ) else 0

lemma paddedIndex_value (periods : L → Fin 4) (i : L × Fin 6) (j : Fin 6) :
    paddedIndex periods i j=
      ((((periodLength (periods i.1)-(i.2.val%periodLength (periods i.1)))+
        j.val%periodLength (periods i.1))%periodLength (periods i.1):ℕ):Fin 6) := by
  unfold paddedIndex
  rw [Fin.val_sub]
  simp only [Fin.val_natCast]

lemma paddedRaw_positive {periods : L → Fin 4} {center : L → Fin 6 → ℝ} {z : Fin 6 → ℝ}
    (hc : ∀ l j, 0<center l j) (hz : ∀ j, 0<z j) : ∀ i j, 0<paddedRaw periods center z i j :=
  fun i j => mul_pos (hc _ _) (hz j)

lemma paddedP_nonnegative {periods : L → Fin 4} {center : L → Fin 6 → ℝ} {z : Fin 6 → ℝ}
    (hc : ∀ l j, 0<center l j) (hz : ∀ j, 0<z j) : ∀ i j, 0≤paddedP periods center z i j :=
  fun i j => normalizeRow_nonneg (paddedRaw_positive hc hz i) j
lemma paddedP_sum {periods : L → Fin 4} {center : L → Fin 6 → ℝ} {z : Fin 6 → ℝ}
    (hc : ∀ l j, 0<center l j) (hz : ∀ j, 0<z j) : ∀ i, ∑ j, paddedP periods center z i j=1 :=
  fun i => normalizeRow_sum (paddedRaw_positive hc hz i)
lemma paddedB_nonnegative {periods : L → Fin 4} {bw : L → ℝ}
    (hb : ∀ l, 0≤bw l) : ∀ i, 0≤paddedB periods bw i := by
  intro i
  unfold paddedB
  split_ifs
  · exact div_nonneg (hb _) (by positivity)
  · exact le_rfl
lemma paddedB_sum (periods : L → Fin 4) (bw : L → ℝ) :
    (∑ i, paddedB periods bw i)=∑ l, bw l := by
  rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro l _
  change (∑ s : Fin 6, if s.val<periodLength (periods l) then bw l/(periodLength (periods l):ℝ) else 0)=bw l
  rw [←sum_padded_six (periods l) (fun _ => bw l/(periodLength (periods l):ℝ))]
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
  have hn : (periodLength (periods l):ℝ)≠0 := by exact_mod_cast NeZero.ne (periodLength (periods l))
  field_simp

lemma actual_shift_lt_six (periods : L → Fin 4) (i : Rows periods) : i.2.val<6 :=
  lt_of_lt_of_le i.2.isLt (periodLength_le_six (periods i.1))
lemma actual_shift_roundtrip (periods : L → Fin 4) (i : Rows periods) :
    (((i.2.val:Fin 6).val):Fin (periodLength (periods i.1)))=i.2 := by
  rw [Fin.val_cast_of_lt (actual_shift_lt_six periods i)]
  exact Fin.cast_val_eq_self _
lemma paddedIndex_actual (periods : L → Fin 4) (i : Rows periods) (j : Fin 6) :
    paddedIndex periods (i.1,(i.2.val:Fin 6)) j=
      ((((j.val:Fin (periodLength (periods i.1)))-i.2).val):Fin 6) := by
  unfold paddedIndex
  rw [actual_shift_roundtrip periods i]
lemma paddedP_actual (periods : L → Fin 4) (center : L → Fin 6 → ℝ) (z : Fin 6 → ℝ)
    (i : Rows periods) :
    paddedP periods center z (i.1,(i.2.val:Fin 6))=normalizeRow (blockRaw periods center z i) := by
  unfold paddedP paddedRaw blockRaw
  congr 1
  funext j
  rw [paddedIndex_actual]
lemma paddedCs_actual (periods : L → Fin 4) (controls : L → Fin 6 → Option (Fin 6))
    (i : Rows periods) :
    paddedCs periods controls (i.1,(i.2.val:Fin 6))=blockSeedControls periods controls i := by
  funext j
  unfold paddedCs blockSeedControls
  rw [paddedIndex_actual]

/-- Zero-mass padding changes no response; the final BDRS matrix retains only the actual positive rows. -/
theorem padded_model_eq {periods : L → Fin 4} {center : L → Fin 6 → ℝ}
    {controls : L → Fin 6 → Option (Fin 6)} {z t : Fin 6 → ℝ}
    (bw : L → ℝ) (cm : L → Option (Fin 6)) (target : Fin 6 → ℝ)
    (hc : ∀ l j, 0<center l j) (hz : ∀ j, 0<z j) (ht : ∀ h, 0<t h) (j : Fin 6) :
    model (paddedP periods center z) (paddedCs periods controls) (paddedB periods bw)
      (fun i => cm i.1) target t j=
      (∑ l, (bw l*factor (cm l) t)*response periods (blockSeeds periods center controls t) z l j)-target j := by
  rw [←normalized_block_model_eq bw cm target hc hz ht j]
  unfold model
  congr 1
  rw [Fintype.sum_prod_type,Fintype.sum_sigma]
  apply Finset.sum_congr rfl
  intro l _
  have hs := sum_padded_six (periods l) (fun s : Fin 6 =>
    (bw l/(periodLength (periods l):ℝ))*factor (cm l) t*
      posterior (paddedP periods center z (l,s)) (paddedCs periods controls (l,s)) t j)
  calc
    _ = ∑ s : Fin 6, if s.val<periodLength (periods l) then
        (bw l/(periodLength (periods l):ℝ))*factor (cm l) t*
          posterior (paddedP periods center z (l,s)) (paddedCs periods controls (l,s)) t j else 0 := by
      apply Finset.sum_congr rfl
      intro s _
      unfold paddedB
      split_ifs <;> simp
    _ = ∑ s : Fin (periodLength (periods l)),
        (bw l/(periodLength (periods l):ℝ))*factor (cm l) t*
          posterior (paddedP periods center z (l,(s.val:Fin 6)))
            (paddedCs periods controls (l,(s.val:Fin 6))) t j := hs.symm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro s _
      rw [paddedP_actual periods center z ⟨l,s⟩,paddedCs_actual periods controls ⟨l,s⟩]
      rfl

#print axioms padded_model_eq
end
end BDRS.RationalRoot
