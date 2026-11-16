import InputBoxes

namespace BDRS.ColumnOverlap
open BDRS.Cycle BDRS.PosteriorOverlap
open Set
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def columnWeight (c : J → ℝ) (lower upper : J → J → ℝ) (h : J) : ℝ :=
  c h/(∑ j, c j*(upper j h/lower j h)^2)

lemma columnWeight_pos {c : J → ℝ} {lower upper : J → J → ℝ}
    (hc : ∀ j, 0 < c j) (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h) (h : J) :
    0 < columnWeight c lower upper h := by
  apply div_pos (hc h)
  exact Finset.sum_pos (fun j _ => mul_pos (hc j) (sq_pos_of_pos (div_pos (hhipos j h) (hlopos j h)))) Finset.univ_nonempty

lemma lower_le_upper {K : I → J → ℝ} {lower upper : J → J → ℝ}
    (hK : ∀ i j, 0 < K i j)
    (hlo : ∀ i j h, lower j h*K i h ≤ K i j)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h) (j h : J) : lower j h ≤ upper j h := by
  let i := Classical.arbitrary I
  have h1 := hlo i j h
  have h2 := hhi i j h
  have hp := hK i h
  nlinarith

lemma columnWeight_sum_le_one {c : J → ℝ} {lower upper : J → J → ℝ}
    (hc : ∀ j, 0 < c j) (hlopos : ∀ j h, 0 < lower j h)
    (horder : ∀ j h, lower j h ≤ upper j h) :
    (∑ h, columnWeight c lower upper h) ≤ 1 := by
  let R := ∑ j, c j
  have hR : 0 < R := Finset.sum_pos (fun j _ => hc j) Finset.univ_nonempty
  have hden : ∀ h, R ≤ ∑ j, c j*(upper j h/lower j h)^2 := by
    intro h
    apply Finset.sum_le_sum
    intro j _
    have hrat : 1 ≤ upper j h/lower j h := (le_div_iff₀ (hlopos j h)).2 (by simpa using horder j h)
    have hs : 1 ≤ (upper j h/lower j h)^2 := by nlinarith
    have hh := mul_le_mul_of_nonneg_left hs (hc j).le
    nlinarith
  have hweights : ∀ h, columnWeight c lower upper h ≤ c h/R := by
    intro h
    apply (div_le_div_iff₀ (hR.trans_le (hden h)) hR).2
    have hh := mul_le_mul_of_nonneg_left (hden h) (hc h).le
    nlinarith
  have hsum : (∑ h, columnWeight c lower upper h) ≤ ∑ h, c h/R :=
    Finset.sum_le_sum (fun h _ => hweights h)
  rw [←Finset.sum_div] at hsum
  have hquot : (∑ h, c h)/R = 1 := div_self (ne_of_gt hR)
  rwa [hquot] at hsum

lemma input_exp_ratio_bound {c w : J → ℝ} {lower upper : J → J → ℝ} (j0 j h : J)
    (hc : ∀ j, 0 < c j) (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hw : w ∈ inputBox j0 (imageLo c upper) (imageHi c lower)) :
    Real.exp (w j)/Real.exp (w h) ≤ (c j/c h)*upper j h/(lower j h)^2 := by
  have hb := (hw.2 j h).2
  have hcp : 0 < c j/c h := div_pos (hc j) (hc h)
  have hUp := hhipos j h
  have hLo := hlopos j h
  have hprod : 0 < (c j/c h)*upper j h := mul_pos hcp hUp
  have hT : 0 < (c j/c h)*upper j h/(lower j h)^2 := div_pos hprod (sq_pos_of_pos hLo)
  have hlog : w j-w h ≤ Real.log ((c j/c h)*upper j h/(lower j h)^2) := by
    rw [Real.log_div (ne_of_gt hprod) (pow_ne_zero 2 (ne_of_gt hLo)),
      Real.log_mul (ne_of_gt hcp) (ne_of_gt hUp),Real.log_pow]
    dsimp [imageLo,imageHi] at hb
    norm_num at *
    linarith
  have he := Real.exp_le_exp.2 hlog
  rw [Real.exp_sub,Real.exp_log hT] at he
  exact he

lemma rowProb_column_lower {K : I → J → ℝ} {c w : J → ℝ} {lower upper : J → J → ℝ}
    (j0 : J) (hK : ∀ i j, 0 < K i j) (hc : ∀ j, 0 < c j)
    (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h)
    (hw : w ∈ inputBox j0 (imageLo c upper) (imageHi c lower)) (i : I) (h : J) :
    columnWeight c lower upper h ≤ rowProb K (fun j => Real.exp (w j)) i h := by
  have hden : 0 < ∑ j, c j*(upper j h/lower j h)^2 := Finset.sum_pos
    (fun j _ => mul_pos (hc j) (sq_pos_of_pos (div_pos (hhipos j h) (hlopos j h)))) Finset.univ_nonempty
  have hz : ∀ j, 0 < Real.exp (w j) := fun j => Real.exp_pos _
  have hp : ∀ j, c h*(K i j*Real.exp (w j)) ≤
      c j*(upper j h/lower j h)^2*(K i h*Real.exp (w h)) := by
    intro j
    have hM : K i j/K i h ≤ upper j h := (div_le_iff₀ (hK i h)).2 (hhi i j h)
    have hZ := input_exp_ratio_bound j0 j h hc hlopos hhipos hw
    have hprod := mul_le_mul hM hZ (div_pos (hz j) (hz h)).le (hhipos j h).le
    have hh := mul_le_mul_of_nonneg_left hprod (hc h).le
    have hleft : c h*(K i j/K i h*(Real.exp (w j)/Real.exp (w h))) =
        c h*(K i j*Real.exp (w j))/(K i h*Real.exp (w h)) := by ring
    have hright : c h*(upper j h*((c j/c h)*upper j h/(lower j h)^2)) =
        c j*(upper j h/lower j h)^2 := by
      field_simp [ne_of_gt (hc h),ne_of_gt (hlopos j h)]
      <;> ring
    rw [hleft,hright] at hh
    exact (div_le_iff₀ (mul_pos (hK i h) (hz h))).1 hh
  have hcross : c h*rowDen K (fun j => Real.exp (w j)) i ≤
      (K i h*Real.exp (w h))*(∑ j, c j*(upper j h/lower j h)^2) := by
    calc
      c h*rowDen K (fun j => Real.exp (w j)) i = ∑ j, c h*(K i j*Real.exp (w j)) := by
        unfold rowDen
        rw [Finset.mul_sum]
      _ ≤ ∑ j, c j*(upper j h/lower j h)^2*(K i h*Real.exp (w h)) :=
        Finset.sum_le_sum (fun j _ => hp j)
      _ = _ := by rw [←Finset.sum_mul]; ring
  exact (div_le_div_iff₀ hden (rowDen_pos hK hz i)).2 hcross

#print axioms rowProb_column_lower
end
end BDRS.ColumnOverlap
