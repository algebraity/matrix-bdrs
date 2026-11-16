import ProjectiveReduction

namespace BDRS.OrbitBlocksSix
open BDRS.Cycle
open scoped BigOperators Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
abbrev C6 := Fin 6
def periodLength (p : Fin 4) : ℕ := ![1,2,3,6] p
instance periodLength_neZero (p : Fin 4) : NeZero (periodLength p) := by
  constructor
  fin_cases p <;> norm_num [periodLength]

variable {L : Type*} [Fintype L]
abbrev Rows (period : L → Fin 4) := (l : L) × Fin (periodLength (period l))
def kernel (period : L → Fin 4) (s : (l : L) → Fin (periodLength (period l)) → ℝ)
    (i : Rows period) (j : C6) : ℝ := s i.1 ((j.val:Fin (periodLength (period i.1)))-i.2)
def rowMass (period : L → Fin 4) (w : L → ℝ) (i : Rows period) : ℝ :=
  w i.1/(periodLength (period i.1):ℝ)
def seedDen (period : L → Fin 4) (s : (l : L) → Fin (periodLength (period l)) → ℝ)
    (z : C6 → ℝ) (l : L) (i : Fin (periodLength (period l))) : ℝ :=
  ∑ j : C6, s l ((j.val:Fin (periodLength (period l)))-i)*z j
def response (period : L → Fin 4) (s : (l : L) → Fin (periodLength (period l)) → ℝ)
    (z : C6 → ℝ) (l : L) (j : C6) : ℝ :=
  (1/(periodLength (period l):ℝ))*∑ i : Fin (periodLength (period l)),
    s l ((j.val:Fin (periodLength (period l)))-i)*z j/seedDen period s z l i

def rowPerm (period : L → Fin 4) (k : C6) : Rows period ≃ Rows period :=
  Equiv.sigmaCongrRight (fun l => Equiv.subRight (k.val:Fin (periodLength (period l))))

lemma period_index (p : Fin 4) (k j : C6) (i : Fin (periodLength p)) :
    (j.val:Fin (periodLength p))-i=
      ((j-k).val:Fin (periodLength p))-(i-(k.val:Fin (periodLength p))) := by
  fin_cases p
  · change Fin 1 at i
    fin_cases k <;> fin_cases j <;> fin_cases i <;> decide
  · change Fin 2 at i
    fin_cases k <;> fin_cases j <;> fin_cases i <;> decide
  · change Fin 3 at i
    fin_cases k <;> fin_cases j <;> fin_cases i <;> decide
  · change Fin 6 at i
    fin_cases k <;> fin_cases j <;> fin_cases i <;> decide

lemma kernel_covariant (period : L → Fin 4) (s : (l : L) → Fin (periodLength (period l)) → ℝ)
    (k : C6) (i : Rows period) (j : C6) :
    kernel period s i j=kernel period s (rowPerm period k i) (j-k) := by
  rcases i with ⟨l,i⟩
  change s l ((j.val:Fin (periodLength (period l)))-i)=
    s l (((j-k).val:Fin (periodLength (period l)))-(i-(k.val:Fin (periodLength (period l)))))
  rw [period_index]

lemma mass_covariant (period : L → Fin 4) (w : L → ℝ) (k : C6) (i : Rows period) :
    rowMass period w (rowPerm period k i)=rowMass period w i := rfl

lemma kernel_pos {period : L → Fin 4} {s : (l : L) → Fin (periodLength (period l)) → ℝ}
    (hs : ∀ l j, 0<s l j) : ∀ i j, 0<kernel period s i j := fun i j => hs _ _
lemma rowMass_pos {period : L → Fin 4} {w : L → ℝ} (hw : ∀ l, 0<w l) : ∀ i, 0<rowMass period w i := by
  intro i
  apply div_pos (hw i.1)
  exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne (periodLength (period i.1)))

lemma rowDen_kernel (period : L → Fin 4) (s : (l : L) → Fin (periodLength (period l)) → ℝ)
    (z : C6 → ℝ) (l : L) (i : Fin (periodLength (period l))) :
    rowDen (kernel period s) z ⟨l,i⟩=seedDen period s z l i := rfl

/-- The interval certificate's actual block-average response is exactly the normalized matrix gradient. -/
theorem balance_identity (period : L → Fin 4) (s : (l : L) → Fin (periodLength (period l)) → ℝ)
    (w : L → ℝ) (z : C6 → ℝ) (j : C6) :
    z j*colDen (kernel period s) (rowMass period w) z j=
      ∑ l, w l*response period s z l j := by
  unfold colDen response
  simp only [Fintype.sum_sigma,rowDen_kernel,kernel,rowMass]
  simp_rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro l _
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem rowMass_sum (period : L → Fin 4) (w : L → ℝ) :
    (∑ i : Rows period, rowMass period w i)=∑ l, w l := by
  rw [Fintype.sum_sigma]
  apply Finset.sum_congr rfl
  intro l _
  simp only [rowMass,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
  have hlen : (periodLength (period l):ℝ)≠0 := by exact_mod_cast NeZero.ne (periodLength (period l))
  field_simp [hlen]

theorem card_rows (period : L → Fin 4) : Fintype.card (Rows period)=∑ l, periodLength (period l) := by
  simp [Rows,Fintype.card_sigma]

#print axioms balance_identity
#print axioms kernel_covariant
end
end BDRS.OrbitBlocksSix
