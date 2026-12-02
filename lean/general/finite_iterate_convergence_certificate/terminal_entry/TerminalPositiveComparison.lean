import TerminalBasePolynomial

namespace BDRS.CalibrationTerminal
open BDRS.Cycle Set
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 350000

lemma positive_quotient_relative {a b c d q : ℝ}
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d) (hq : 0<q)
    (hac : a≤q*c ∧ c≤q*a) (hbd : b≤q*d ∧ d≤q*b) :
    (c/d)/q^2≤a/b ∧ a/b≤q^2*(c/d) := by
  have hup : a*d≤q^2*c*b := by
    calc
      a*d≤(q*c)*(q*b) := mul_le_mul hac.1 hbd.2 hd.le (by positivity)
      _ = _ := by ring
  have hlo : c*b≤q^2*a*d := by
    calc
      c*b≤(q*a)*(q*d) := mul_le_mul hac.2 hbd.1 hb.le (by positivity)
      _ = _ := by ring
  have hu : a/b≤(q^2*c)/d := (div_le_div_iff₀ hb hd).2 hup
  have hl : c/d≤(q^2*a)/b := (div_le_div_iff₀ hd hb).2 hlo
  constructor
  · apply (div_le_iff₀ (sq_pos_of_pos hq)).2
    convert hl using 1 <;> ring
  · convert hu using 1 <;> ring

lemma rowDen_relative_le {K : Col → Col → ℝ} {z w : Col → ℝ} {q : ℝ}
    (hK : ∀ i j,0<K i j) (hzw : ∀ j,z j≤q*w j) (i : Col) :
    rowDen K z i≤q*rowDen K w i := by
  unfold rowDen
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j _
  nlinarith [mul_le_mul_of_nonneg_left (hzw j) (hK i j).le]

lemma column_input_relative_le {K : Col → Col → ℝ} {z w : Col → ℝ} {q : ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (hw : ∀ j,0<w j)
    (hwz : ∀ j,w j≤q*z j) (j : Col) :
    colDen K (fun _ => 1) z j≤q*colDen K (fun _ => 1) w j := by
  unfold colDen
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  have hr := rowDen_relative_le hK hwz i
  have hi : 1/rowDen K z i≤q/rowDen K w i :=
    (div_le_div_iff₀ (rowDen_pos hK hz i) (rowDen_pos hK hw i)).2 (by simpa using hr)
  have hh := mul_le_mul_of_nonneg_left hi (hK i j).le
  convert hh using 1 <;> ring

lemma quotient_input_relative {K : Col → Col → ℝ} {z w : Col → ℝ} {q : ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (hw : ∀ j,0<w j) (hq : 0<q)
    (hzw : ∀ j,z j≤q*w j ∧ w j≤q*z j) :
    (colDen K (fun _ => 1) w 0/colDen K (fun _ => 1) w 2)/q^2≤
      colDen K (fun _ => 1) z 0/colDen K (fun _ => 1) z 2 ∧
    colDen K (fun _ => 1) z 0/colDen K (fun _ => 1) z 2≤
      q^2*(colDen K (fun _ => 1) w 0/colDen K (fun _ => 1) w 2) := by
  have h1 : ∀ i : Col,0<(1:ℝ) := fun _ => by norm_num
  apply positive_quotient_relative (colDen_pos hK h1 hz 0) (colDen_pos hK h1 hz 2)
    (colDen_pos hK h1 hw 0) (colDen_pos hK h1 hw 2) hq
  · exact ⟨column_input_relative_le hK hz hw (fun j => (hzw j).2) 0,
      column_input_relative_le hK hw hz (fun j => (hzw j).1) 0⟩
  · exact ⟨column_input_relative_le hK hz hw (fun j => (hzw j).2) 2,
      column_input_relative_le hK hw hz (fun j => (hzw j).1) 2⟩

lemma rowDen_kernel_ordered {K L : Col → Col → ℝ} {z : Col → ℝ} {q : ℝ}
    (hz : ∀ j,0<z j) (hKL : ∀ i j,L i j≤K i j ∧ K i j≤q*L i j) (i : Col) :
    rowDen L z i≤rowDen K z i ∧ rowDen K z i≤q*rowDen L z i := by
  constructor
  · exact Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_right (hKL i j).1 (hz j).le)
  · unfold rowDen
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro j _
    nlinarith [mul_le_mul_of_nonneg_right (hKL i j).2 (hz j).le]

lemma column_kernel_relative {K L : Col → Col → ℝ} {z : Col → ℝ} {q : ℝ}
    (hK : ∀ i j,0<K i j) (hL : ∀ i j,0<L i j) (hz : ∀ j,0<z j) (hq : 0<q)
    (hKL : ∀ i j,L i j≤K i j ∧ K i j≤q*L i j) (j : Col) :
    colDen K (fun _ => 1) z j≤q*colDen L (fun _ => 1) z j ∧
      colDen L (fun _ => 1) z j≤q*colDen K (fun _ => 1) z j := by
  have ht (i : Col) := rowDen_kernel_ordered hz hKL i
  have hup (i : Col) : K i j/rowDen K z i≤(q*L i j)/rowDen L z i := by
    apply (div_le_div_iff₀ (rowDen_pos hK hz i) (rowDen_pos hL hz i)).2
    calc
      K i j*rowDen L z i≤(q*L i j)*rowDen L z i :=
        mul_le_mul_of_nonneg_right (hKL i j).2 (rowDen_pos hL hz i).le
      _ ≤(q*L i j)*rowDen K z i :=
        mul_le_mul_of_nonneg_left (ht i).1 (mul_nonneg hq.le (hL i j).le)
  have hlo (i : Col) : L i j/rowDen L z i≤(q*K i j)/rowDen K z i := by
    apply (div_le_div_iff₀ (rowDen_pos hL hz i) (rowDen_pos hK hz i)).2
    calc
      L i j*rowDen K z i≤L i j*(q*rowDen L z i) :=
        mul_le_mul_of_nonneg_left (ht i).2 (hL i j).le
      _ ≤(q*K i j)*rowDen L z i := by
        nlinarith [mul_le_mul_of_nonneg_right (hKL i j).1
          (mul_nonneg hq.le (rowDen_pos hL hz i).le)]
  constructor <;> unfold colDen <;> rw [Finset.mul_sum]
  · apply Finset.sum_le_sum
    intro i _
    convert hup i using 1 <;> ring
  · apply Finset.sum_le_sum
    intro i _
    convert hlo i using 1 <;> ring

lemma quotient_kernel_relative {K L : Col → Col → ℝ} {z : Col → ℝ} {q : ℝ}
    (hK : ∀ i j,0<K i j) (hL : ∀ i j,0<L i j) (hz : ∀ j,0<z j) (hq : 0<q)
    (hKL : ∀ i j,L i j≤K i j ∧ K i j≤q*L i j) :
    (colDen L (fun _ => 1) z 0/colDen L (fun _ => 1) z 2)/q^2≤
      colDen K (fun _ => 1) z 0/colDen K (fun _ => 1) z 2 ∧
    colDen K (fun _ => 1) z 0/colDen K (fun _ => 1) z 2≤
      q^2*(colDen L (fun _ => 1) z 0/colDen L (fun _ => 1) z 2) := by
  have h1 : ∀ i : Col,0<(1:ℝ) := fun _ => by norm_num
  exact positive_quotient_relative (colDen_pos hK h1 hz 0) (colDen_pos hK h1 hz 2)
    (colDen_pos hL h1 hz 0) (colDen_pos hL h1 hz 2) hq
    (column_kernel_relative hK hL hz hq hKL 0) (column_kernel_relative hK hL hz hq hKL 2)

#print axioms quotient_input_relative
#print axioms quotient_kernel_relative
end
end BDRS.CalibrationTerminal
