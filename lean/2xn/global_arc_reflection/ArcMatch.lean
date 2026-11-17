import ArcDifferentiation

namespace BDRS.GlobalArc
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

def extrapWeight (x y : ℝ) (j : J) : ℝ := P.c j*P.L y j/(P.L x j)^2
def N (x y : ℝ) : ℝ := ∑ j,P.extrapWeight x y j
def rawNumerator (x y : ℝ) : ℝ := ∑ j,P.extrapWeight x y j*P.beta j
def rawMean (x y : ℝ) : ℝ := P.rawNumerator x y/P.N x y
def tiltNormalizer (x y R : ℝ) : ℝ := ∑ j,P.extrapWeight x y j*P.L R j
def tilt (x y R : ℝ) (j : J) : ℝ :=
  P.extrapWeight x y j*P.L R j/P.tiltNormalizer x y R

lemma extrapWeight_pos {x y : ℝ} (hx : -1<x) (hy : -1<y) (j : J) :
    0<P.extrapWeight x y j := by
  exact div_pos (mul_pos (P.c_pos j) (P.L_pos hy j)) (sq_pos_of_pos (P.L_pos hx j))

lemma N_pos {x y : ℝ} (hx : -1<x) (hy : -1<y) : 0<P.N x y := by
  have hh:=Finset.single_le_sum (fun j _=>(P.extrapWeight_pos hx hy j).le)
    (Finset.mem_univ P.zeroIndex)
  exact lt_of_lt_of_le (P.extrapWeight_pos hx hy _) hh

lemma rawMean_bounds {x y : ℝ} (hx : -1<x) (hy : -1<y) :
    0<P.rawMean x y ∧ P.rawMean x y<1 := by
  have hp:=Finset.single_le_sum (fun j _=>
    mul_nonneg (P.extrapWeight_pos hx hy j).le (P.beta_nonneg j))
      (Finset.mem_univ P.oneIndex)
  have hnum : 0<P.rawNumerator x y := by
    have hcell : 0<P.extrapWeight x y P.oneIndex*P.beta P.oneIndex := by
      simpa only [P.beta_one,mul_one] using P.extrapWeight_pos hx hy P.oneIndex
    exact lt_of_lt_of_le hcell hp
  have he : P.N x y-P.rawNumerator x y=
      ∑ j,P.extrapWeight x y j*(1-P.beta j) := by
    unfold N rawNumerator
    simp only [mul_sub,mul_one,Finset.sum_sub_distrib]
  have hp:=Finset.single_le_sum (fun j _=>mul_nonneg
    (P.extrapWeight_pos hx hy j).le (sub_nonneg.2 (P.beta_le_one j)))
      (Finset.mem_univ P.zeroIndex)
  have hrest : 0<P.N x y-P.rawNumerator x y := by
    rw [he]
    have hcell : 0<P.extrapWeight x y P.zeroIndex*(1-P.beta P.zeroIndex) := by
      simpa only [P.beta_zero,sub_zero,mul_one] using P.extrapWeight_pos hx hy P.zeroIndex
    exact lt_of_lt_of_le hcell hp
  exact ⟨div_pos hnum (P.N_pos hx hy),
    (div_lt_one (P.N_pos hx hy)).2 (by linarith)⟩

lemma N_affine (x y : ℝ) : P.N x y=P.A x+y*P.B x := by
  unfold N extrapWeight A B L
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma rawNumerator_affine (x y : ℝ) :
    P.rawNumerator x y=P.B x+y*P.C x := by
  unfold rawNumerator extrapWeight B C L
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma rawMean_lag_derivative {x y : ℝ} (hx : -1<x) (hy : -1<y) :
    HasDerivAt (P.rawMean x) (P.G x/(P.N x y)^2) y := by
  have hn : HasDerivAt (P.N x) (P.B x) y := by
    have hfun : P.N x=(fun v=>P.A x+v*P.B x) := funext (P.N_affine x)
    rw [hfun]
    simpa only [id_eq,one_mul] using
      ((hasDerivAt_id y).mul_const (P.B x)).const_add (P.A x)
  have hp : HasDerivAt (P.rawNumerator x) (P.C x) y := by
    have hfun : P.rawNumerator x=(fun v=>P.B x+v*P.C x) := funext (P.rawNumerator_affine x)
    rw [hfun]
    simpa only [id_eq,one_mul] using
      ((hasDerivAt_id y).mul_const (P.C x)).const_add (P.B x)
  convert hp.div hn (ne_of_gt (P.N_pos hx hy)) using 1
  · rfl
  · rw [P.G_determinant hx,P.N_affine,P.rawNumerator_affine]
    ring

lemma rawMean_self {x : ℝ} (hx : -1<x) : P.rawMean x x=P.M x := by
  unfold rawMean M
  rw [P.N_affine,P.rawNumerator_affine,←P.H_eq_A_add_tB hx,←P.Q_eq_B_add_tC hx]

lemma rawMean_strictMonoOn {x : ℝ} (hx : -1<x) :
    StrictMonoOn (P.rawMean x) (Set.Ioi (-1)) := by
  apply strictMonoOn_of_deriv_pos (convex_Ioi (-1))
  · intro y hy
    exact (P.rawMean_lag_derivative hx hy).continuousAt.continuousWithinAt
  · intro y hy
    have hy' : -1<y := Set.mem_Ioi.1 (interior_subset hy)
    rw [(P.rawMean_lag_derivative hx hy').deriv]
    exact div_pos (P.G_pos hx) (sq_pos_of_pos (P.N_pos hx hy'))

lemma tiltNormalizer_pos {x y R : ℝ} (hx : -1<x) (hy : -1<y) (hR : -1<R) :
    0<P.tiltNormalizer x y R := by
  have hh:=Finset.single_le_sum (fun j _=>
    (mul_pos (P.extrapWeight_pos hx hy j) (P.L_pos hR j)).le)
      (Finset.mem_univ P.zeroIndex)
  exact lt_of_lt_of_le (mul_pos (P.extrapWeight_pos hx hy _) (P.L_pos hR _)) hh

lemma tiltNormalizer_affine (x y R : ℝ) :
    P.tiltNormalizer x y R=P.N x y+R*P.rawNumerator x y := by
  unfold tiltNormalizer N rawNumerator
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  dsimp [L]
  ring

lemma tiltNormalizer_matched {x y R : ℝ} (hx : -1<x) (hy : -1<y) (hR : -1<R)
    (hmatch : P.M R=P.rawMean x y) :
    P.tiltNormalizer x y R=P.N x y/P.H R := by
  have hH:=P.H_pos hR
  have hN:=P.N_pos hx hy
  have hm : P.Q R*P.N x y=P.rawNumerator x y*P.H R := by
    exact (div_eq_div_iff (ne_of_gt hH) (ne_of_gt hN)).1 hmatch
  apply (eq_div_iff (ne_of_gt hH)).2
  rw [P.tiltNormalizer_affine]
  have hunit:=P.H_add_tQ hR
  have hscaled:=congrArg (fun z : ℝ=>z*P.N x y) hunit
  nlinarith

lemma tilt_pos {x y R : ℝ} (hx : -1<x) (hy : -1<y) (hR : -1<R) (j : J) :
    0<P.tilt x y R j :=
  div_pos (mul_pos (P.extrapWeight_pos hx hy j) (P.L_pos hR j))
    (P.tiltNormalizer_pos hx hy hR)

lemma tilt_mass {x y R : ℝ} (hx : -1<x) (hy : -1<y) (hR : -1<R) :
    (∑ j,P.tilt x y R j)=1 := by
  unfold tilt
  rw [←Finset.sum_div]
  exact div_self (ne_of_gt (P.tiltNormalizer_pos hx hy hR))

lemma tilt_mean {x y R : ℝ} (hx : -1<x) (hy : -1<y) (hR : -1<R)
    (hmatch : P.M R=P.rawMean x y) :
    (∑ j,P.tilt x y R j*P.u R j)=P.Q R := by
  have hD:=P.tiltNormalizer_pos hx hy hR
  have hpoint : ∀ j,P.tilt x y R j*P.u R j=
      (P.extrapWeight x y j*P.beta j)/P.tiltNormalizer x y R := by
    intro j
    unfold tilt u
    field_simp [ne_of_gt hD,ne_of_gt (P.L_pos hR j)]
  simp_rw [hpoint]
  rw [←Finset.sum_div,P.tiltNormalizer_matched hx hy hR hmatch]
  have hN:=P.N_pos hx hy
  have hH:=P.H_pos hR
  have hm : P.Q R*P.N x y=P.rawNumerator x y*P.H R :=
    (div_eq_div_iff (ne_of_gt hH) (ne_of_gt hN)).1 hmatch
  change P.rawNumerator x y/(P.N x y/P.H R)=P.Q R
  field_simp [ne_of_gt hH,ne_of_gt hN]
  nlinarith

#print axioms rawMean_bounds
#print axioms rawMean_lag_derivative
#print axioms tiltNormalizer_matched
#print axioms tilt_mass
#print axioms tilt_mean
end Model
end
end BDRS.GlobalArc
