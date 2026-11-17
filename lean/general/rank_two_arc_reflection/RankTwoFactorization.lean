import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Basic.Real.Basic

namespace BDRS.RankTwoArc
open Matrix
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 100000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Attained nonnegative row coefficients, with strictly positive physical entries. -/
structure PositiveFactor (K : Matrix I J ℝ) where
  A : I → ℝ
  B : I → ℝ
  d : J → ℝ
  k : J → ℝ
  A_nonneg : ∀ i,0≤A i
  B_nonneg : ∀ i,0≤B i
  row_pos : ∀ i,0<A i+B i
  d_pos : ∀ j,0<d j
  k_pos : ∀ j,0<k j
  identity : ∀ i j,K i j=d j*(A i+B i*k j)
  pureA : I
  pureB : I
  atA : B pureA=0 ∧ 0<A pureA
  atB : A pureB=0 ∧ 0<B pureB
  nonconstant : ∃ i j,k i≠k j

def normalizedRows (K : Matrix I J ℝ) (j0 : J) : Matrix I J ℝ :=
  fun i j=>K i j/K i j0

lemma normalizedRows_rank [DecidableEq I] (K : Matrix I J ℝ) (j0 : J) :
    (normalizedRows K j0).rank≤K.rank :=by
  have he : normalizedRows K j0=Matrix.diagonal (fun i=>(K i j0)⁻¹)*K :=by
    ext i j
    rw [Matrix.diagonal_mul]
    simp only [normalizedRows,div_eq_mul_inv]
    ring
  rw [he]
  exact Matrix.rank_mul_le_right _ _

lemma three_minor_zero {K : Matrix I J ℝ} (h : K.rank≤2)
    (i : Fin 3 → I) (j : Fin 3 → J) : (K.submatrix i j).det=0 :=by
  by_contra hn
  have hr:=Matrix.rank_submatrix_le K i j
  have he:=Matrix.rank_of_det_ne_zero hn
  have hh : (K.submatrix i j).rank≤2 :=hr.trans h
  rw [he] at hh
  norm_num at hh

/-- The only hypotheses are the ordinary rank bound and positivity of the original matrix. -/
theorem positive_factor_or_rank_one {K : Matrix I J ℝ}
    (hK : ∀ i j,0<K i j) (hrank : K.rank≤2) :
    (∃ s : I → ℝ,∃ d : J → ℝ,(∀ i,0<s i) ∧ (∀ j,0<d j) ∧
      (∀ i j,K i j=s i*d j)) ∨ Nonempty (PositiveFactor K) :=by
  classical
  let j0 : J:=Classical.arbitrary J
  let i0 : I:=Classical.arbitrary I
  let N:=normalizedRows K j0
  have hN : ∀ i j,0<N i j :=fun i j=>div_pos (hK i j) (hK i j0)
  have hzero : ∀ i,N i j0=1 :=fun i=>div_self (ne_of_gt (hK i j0))
  by_cases heq : ∀ i j,N i j=N i0 j
  · left
    refine ⟨fun i=>K i j0,N i0,fun i=>hK i j0,hN i0,?_⟩
    intro i j
    have hh:=heq i j
    change K i j/K i j0=N i0 j at hh
    exact (div_eq_iff (ne_of_gt (hK i j0))).1 hh |>.trans (by ring)
  · right
    push_neg at heq
    obtain ⟨i1,j1,hneq⟩:=heq
    obtain ⟨p,_,hmin⟩:=Finset.exists_min_image Finset.univ (fun i=>N i j1) Finset.univ_nonempty
    obtain ⟨q,_,hmax⟩:=Finset.exists_max_image Finset.univ (fun i=>N i j1) Finset.univ_nonempty
    have hlo (i : I) : N p j1≤N i j1 :=hmin i (Finset.mem_univ i)
    have hhi (i : I) : N i j1≤N q j1 :=hmax i (Finset.mem_univ i)
    have hlt : N p j1<N q j1 :=by
      by_contra hh
      have hpq : N p j1=N q j1 :=le_antisymm (hlo q) (le_of_not_gt hh)
      have h1 : N i1 j1=N p j1 :=le_antisymm (by rw [hpq];exact hhi i1) (hlo i1)
      have h0 : N i0 j1=N p j1 :=le_antisymm (by rw [hpq];exact hhi i0) (hlo i0)
      exact hneq (h1.trans h0.symm)
    let delta:=N q j1-N p j1
    have hd : 0<delta :=sub_pos.2 hlt
    let theta : I → ℝ:=fun i=>(N i j1-N p j1)/delta
    have ht0 : ∀ i,0≤theta i :=fun i=>div_nonneg (sub_nonneg.2 (hlo i)) hd.le
    have ht1 : ∀ i,theta i≤1 :=by
      intro i
      exact (div_le_one hd).2 (by dsimp [delta];linarith [hhi i])
    have htp : theta p=0 :=by simp [theta]
    have htq : theta q=1 :=div_self (ne_of_gt hd)
    have hnrank : N.rank≤2 :=(normalizedRows_rank K j0).trans hrank
    have haff : ∀ i j,N i j=(1-theta i)*N p j+theta i*N q j :=by
      intro i j
      have hm:=three_minor_zero hnrank ![p,q,i] ![j0,j1,j]
      rw [Matrix.det_fin_three] at hm
      simp only [Matrix.submatrix_apply,Matrix.cons_val_zero,Matrix.cons_val_one,
        Matrix.cons_val_two,Matrix.head_cons,Matrix.tail_cons] at hm
      simp only [hzero] at hm
      dsimp [theta]
      field_simp [ne_of_gt hd]
      dsimp [delta] at *
      nlinarith
    refine ⟨{
      A:=fun i=>K i j0*(1-theta i)
      B:=fun i=>K i j0*theta i
      d:=N p
      k:=fun j=>N q j/N p j
      A_nonneg:=fun i=>mul_nonneg (hK i j0).le (sub_nonneg.2 (ht1 i))
      B_nonneg:=fun i=>mul_nonneg (hK i j0).le (ht0 i)
      row_pos:=by intro i;nlinarith [hK i j0]
      d_pos:=hN p
      k_pos:=fun j=>div_pos (hN q j) (hN p j)
      identity:=by
        intro i j
        have hh:=haff i j
        change K i j/K i j0=_ at hh
        have hm:=(div_eq_iff (ne_of_gt (hK i j0))).1 hh
        rw [hm]
        field_simp [ne_of_gt (hN p j)]
        <;>ring
      pureA:=p
      pureB:=q
      atA:=by constructor; simp [htp]; simpa [htp] using hK p j0
      atB:=by constructor; simp [htq]; simpa [htq] using hK q j0
      nonconstant:=by
        refine ⟨j0,j1,?_⟩
        simp only [hzero,div_self (by norm_num : (1:ℝ)≠0)]
        have hh : 1<N q j1/N p j1 :=(one_lt_div (hN p j1)).2 hlt
        exact ne_of_lt hh }⟩

#print axioms three_minor_zero
#print axioms positive_factor_or_rank_one
end
end BDRS.RankTwoArc
