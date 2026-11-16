import OrderedSix
import TwoRowReciprocal

namespace BDRS.TwoRow.NoSix
open BDRS.TwoRow BDRS.TwoRow.Reciprocal
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

lemma scalarMap_constant {k mass : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j,0<k j) (hmass : ∀ j,0<mass j) (hx : 0<x) (hy : 0<y)
    (hconst : ∀ i j,k i=k j) (j0 : J) : scalarMap k mass rho x y=rho/k j0 := by
  have hD : denominator k mass x y=k j0*numerator k mass x y := by
    unfold denominator numerator
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    rw [hconst j j0]
    ring
  unfold scalarMap
  rw [hD]
  field_simp [ne_of_gt (hk j0),ne_of_gt (numerator_pos hk hmass hx hy)]

lemma strict_diagonal {k mass : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j,0<k j) (hmass : ∀ j,0<mass j) (hrho : 0<rho)
    (hne : ∃ i j,k i≠k j) (hx : 0<x) (hy : 0<y) (hxy : x<y) :
    scalarMap k mass rho x x<scalarMap k mass rho y y := by
  let u : J → ℝ := fun j => 1/k j
  have hu : ∀ j,0<u j := fun j => one_div_pos.2 (hk j)
  have hneu : ∃ i j,u i≠u j := by
    obtain ⟨i,j,hij⟩ := hne
    refine ⟨i,j,?_⟩
    intro hh
    exact hij (by simpa only [u,one_div,inv_inj] using hh)
  have hm : StrictMono (BDRS.TwoColumn.sigma mass u rho) :=
    strictMono_of_hasDerivAt_pos (fun _ => BDRS.TwoColumn.sigma_derivative hmass hu)
      (fun t => BDRS.TwoColumn.slope_pos hmass hu (Real.exp_pos t) hneu)
  have hh := hm (Real.log_lt_log hx hxy)
  apply (Real.log_lt_log_iff (scalarMap_pos hk hmass hrho hx hx)
    (scalarMap_pos hk hmass hrho hy hy)).1
  simpa only [log_scalarMap_diagonal hk hmass hrho hx,
    log_scalarMap_diagonal hk hmass hrho hy] using hh

/-- Physical data for one map at its normalized fixed point; no reciprocal field. -/
lemma physical_data_at_one {k mass : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hmass : ∀ j,0<mass j) (hrho : 0<rho)
    (hne : ∃ i j,k i≠k j) (hfix : scalarMap k mass rho 1 1=1) :
    BDRS.DualSixTemporalOrder.Data (scalarMap k mass rho) := by
  obtain ⟨s,hs,hsfix,hbelow,habove⟩ := scalarMap_diagonal_squeeze hk hmass hrho
  have heq : s=1 := by
    rcases lt_trichotomy s 1 with h | h | h
    · have hh := (habove 1 h).2
      rw [hfix] at hh
      linarith
    · exact h
    · have hh := (hbelow 1 (by norm_num) h).1
      rw [hfix] at hh
      linarith
  subst s
  refine {
    positive := fun _ _ hx hy => scalarMap_pos hk hmass hrho hx hy
    previous := fun _ _ _ hx hu huv => scalarMap_previous_antitone hk hmass hrho hx hu huv
    product := fun _ _ _ hx hu huv => scalarMap_previous_product_strict hk hmass hrho hx hu huv
    current := fun _ _ _ hy hu huv => scalarMap_current_monotone hk hmass hrho hy hu huv
    fixed := hfix
    below := ?_
    above := ?_
    diagonal := fun _ _ hx hy hxy => scalarMap_diagonal_monotone hk hmass hrho hx hy hxy }
  · intro x hx hx1
    have hh := strict_diagonal hk hmass hrho hne hx (by norm_num : (0:ℝ)<1) hx1
    rw [hfix] at hh
    exact ⟨(hbelow x hx hx1).1,hh⟩
  · intro x hx1
    have hx : 0<x := by linarith
    have hh := strict_diagonal hk hmass hrho hne (by norm_num : (0:ℝ)<1) hx hx1
    rw [hfix] at hh
    exact ⟨hh,(habove x hx1).2⟩

/-- Scaling states by s changes k to s*k and retains rho and the column masses. -/
lemma scalarMap_scale_knots {k mass : J → ℝ} {rho s x y : ℝ}
    (hk : ∀ j,0<k j) (hmass : ∀ j,0<mass j) (hs : 0<s) (hx : 0<x) (hy : 0<y) :
    scalarMap (fun j => s*k j) mass rho x y=scalarMap k mass rho (s*x) (s*y)/s := by
  have hN : numerator (fun j => s*k j) mass x y=numerator k mass (s*x) (s*y) := by
    unfold numerator
    apply Finset.sum_congr rfl
    intro j _
    congr 1 <;> ring
  have hD : denominator (fun j => s*k j) mass x y=s*denominator k mass (s*x) (s*y) := by
    unfold denominator
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    have hd : 1+(s*k j)*x=1+k j*(s*x) := by ring
    rw [hd]
    ring
  unfold scalarMap
  rw [hN,hD]
  field_simp [ne_of_gt hs,ne_of_gt (denominator_pos hk hmass (mul_pos hs hx) (mul_pos hs hy))]

#print axioms strict_diagonal
#print axioms physical_data_at_one
#print axioms scalarMap_scale_knots
end
end BDRS.TwoRow.NoSix
