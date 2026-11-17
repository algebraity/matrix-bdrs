import MixedScalarConvergence

namespace BDRS.RankTwoArc
open BDRS.GlobalArc BDRS.Cycle BDRS.ProjectiveReduction Set Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 100000
variable {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]
variable [Nonempty I] [Nonempty J]
namespace Rows
variable (R : Rows I) (P : GlobalArc.Model J)

def actualScalar (d : J → ℝ) (Q : ℕ → J → ℝ) (n : ℕ) : ℝ:=
  R.phi (R.columnMean (R.ratios P) (fun j=>d j*extrap Q n j))
def actualScale (C : ℝ) (d : J → ℝ) (Q : ℕ → J → ℝ) (n : ℕ) : ℝ:=
  ((∑ j,d j*extrap Q n j)/R.U (R.columnMean (R.ratios P) (fun j=>d j*extrap Q n j)))*C

theorem original_profile_recurrence {d c : J → ℝ} {C : ℝ} {Q : ℕ → J → ℝ}
    (hd : ∀ j,0<d j) (hC : 0<C) (hc : ∀ j,c j=C*P.c j)
    (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn (R.physicalMatrix d (R.ratios P)) R.r c (extrap Q n) j=Q (n+2) j) :
    (∀ n,0<R.actualScalar P d Q n) ∧
    (∀ n,0<R.actualScale P C d Q n) ∧
    (∀ n j,Q (n+2) j=R.actualScale P C d Q n*
      R.columnProfile d (R.ratios P) P.c (R.actualScalar P d Q n) j) ∧
    (∀ n,R.actualScalar P d Q (n+2)=
      R.scalarMap P (R.actualScalar P d Q (n+1)) (R.actualScalar P d Q n)) :=by
  have he : ∀ n j,0<extrap Q n j :=fun n j=>div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)
  have hm : ∀ n,0<R.columnMean (R.ratios P) (fun j=>d j*extrap Q n j) :=
    fun n=>R.columnMean_pos (R.ratios_pos P) (fun j=>mul_pos (hd j) (he n j))
  have hx : ∀ n,0<R.actualScalar P d Q n :=fun n=>R.phi_pos (hm n)
  have hs : ∀ n,0<R.actualScale P C d Q n :=by
    intro n
    exact mul_pos (div_pos
      (Finset.sum_pos (fun j _=>mul_pos (hd j) (he n j)) Finset.univ_nonempty)
      (R.U_pos (hm n))) hC
  have himage : ∀ n j,Q (n+2) j=R.actualScale P C d Q n*
      R.columnProfile d (R.ratios P) P.c (R.actualScalar P d Q n) j :=by
    intro n j
    rw [←hrec n j,R.physical_sinkhorn_profile hd (R.ratios_pos P) (he n) j]
    unfold columnProfile actualScalar actualScale
    rw [hc]
    ring
  refine ⟨hx,hs,himage,?_⟩
  intro n
  have hgauge : (fun j=>d j*extrap Q (n+2) j)=
      (fun j=>((R.actualScale P C d Q (n+1))^2/R.actualScale P C d Q n)*
        ((P.c j/(1+R.ratios P j*R.actualScalar P d Q (n+1)))^2/
          (P.c j/(1+R.ratios P j*R.actualScalar P d Q n)))) :=by
    funext j
    unfold extrap
    rw [show n+2+1=n+1+2 by omega,himage,himage]
    unfold columnProfile
    have hx1 : 0<1+R.ratios P j*R.actualScalar P d Q (n+1) :=by
      nlinarith [mul_pos (R.ratios_pos P j) (hx (n+1))]
    have hx0 : 0<1+R.ratios P j*R.actualScalar P d Q n :=by
      nlinarith [mul_pos (R.ratios_pos P j) (hx n)]
    field_simp [ne_of_gt (hd j),ne_of_gt (P.c_pos j),ne_of_gt (hs n),ne_of_gt hx1,ne_of_gt hx0]
    <;>ring
  change R.phi (R.columnMean (R.ratios P) (fun j=>d j*extrap Q (n+2) j))=_
  rw [hgauge,R.columnMean_homogeneous _ _
    (ne_of_gt (div_pos (sq_pos_of_pos (hs (n+1))) (hs n)))]
  rw [R.physicalMean_profile P (hx (n+1)) (hx n)]
  rfl

/-- Unconditional SAME-original convergence for the actual positive mixed-row factor model. -/
theorem original_factor_model_converges {d c v : J → ℝ} {C : ℝ}
    (hd : ∀ j,0<d j) (hC : 0<C) (hc : ∀ j,c j=C*P.c j)
    (hmass : ∑ i,R.r i=∑ j,c j) (hv : ∀ j,0<v j) :
    ∃ a : I → ℝ,∃ b : J → ℝ,(∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n=>((bdrsStep R.r c)^[n] (R.physicalMatrix d (R.ratios P),v)).1)
        atTop (𝓝 (fun i j=>a i*R.physicalMatrix d (R.ratios P) i j*b j)) ∧
      (∀ i,∑ j,a i*R.physicalMatrix d (R.ratios P) i j*b j=R.r i) ∧
      (∀ j,∑ i,a i*R.physicalMatrix d (R.ratios P) i j*b j=c j) :=by
  have hK:=R.physicalMatrix_pos hd (R.ratios_pos P)
  have hcpos : ∀ j,0<c j :=fun j=>by rw [hc];exact mul_pos hC (P.c_pos j)
  obtain ⟨Q,hQ,hrec,hseed⟩:=original_has_recurrence hK R.r_pos hcpos hv
  obtain ⟨hx,hs,himage,hscalar⟩:=R.original_profile_recurrence P hd hC hc hQ hrec
  have hlimit:=R.scalar_history_converges P hx hscalar
  let j0 : J:=Classical.arbitrary J
  let b : J → ℝ:=BDRS.ProjectiveReduction.normalize j0 (R.columnProfile d (R.ratios P) P.c (R.fixedScalar P))
  have hp : ∀ j,0<R.columnProfile d (R.ratios P) P.c (R.fixedScalar P) j :=
    R.columnProfile_pos hd (R.ratios_pos P) P.c_pos (R.fixedScalar_pos P)
  have hb : ∀ j,0<b j :=fun j=>div_pos (hp j) (hp j0)
  have hprofile (j : J) : Tendsto
      (fun n=>R.columnProfile d (R.ratios P) P.c (R.actualScalar P d Q n) j)
      atTop (𝓝 (R.columnProfile d (R.ratios P) P.c (R.fixedScalar P) j)) :=by
    exact tendsto_const_nhds.div
      (tendsto_const_nhds.mul (tendsto_const_nhds.add (tendsto_const_nhds.mul hlimit)))
      (ne_of_gt (mul_pos (hd j) (by nlinarith [mul_pos (R.ratios_pos P j) (R.fixedScalar_pos P)])))
  have hnorm : Tendsto (fun n=>BDRS.ProjectiveReduction.normalize j0 (Q n)) atTop (𝓝 b) :=by
    apply (tendsto_add_atTop_iff_nat (f:=fun n=>BDRS.ProjectiveReduction.normalize j0 (Q n)) 2).1
    apply tendsto_pi_nhds.2
    intro j
    have hl:=(hprofile j).div (hprofile j0) (ne_of_gt (hp j0))
    have heq : ∀ n,BDRS.ProjectiveReduction.normalize j0 (Q (n+2)) j=
        R.columnProfile d (R.ratios P) P.c (R.actualScalar P d Q n) j/
          R.columnProfile d (R.ratios P) P.c (R.actualScalar P d Q n) j0 :=by
      intro n
      unfold BDRS.ProjectiveReduction.normalize
      rw [himage,himage]
      exact mul_div_mul_left _ _ (ne_of_gt (hs n))
    change Tendsto (fun n=>BDRS.ProjectiveReduction.normalize j0 (Q (n+2)) j) atTop (𝓝 (b j))
    simp_rw [heq]
    dsimp only [b,BDRS.ProjectiveReduction.normalize]
    exact hl
  have hresult:=R1_original j0 hK R.r_pos hcpos hmass hQ hb hnorm hrec
  let a : I → ℝ:=fun i=>R.r i/rowDen (R.physicalMatrix d (R.ratios P)) b i
  have ha : ∀ i,0<a i :=fun i=>div_pos (R.r_pos i) (rowDen_pos hK hb i)
  have houtput : scaledOutput (R.physicalMatrix d (R.ratios P)) R.r c b=
      (fun i j=>a i*R.physicalMatrix d (R.ratios P) i j*b j) :=by
    funext i j
    unfold scaledOutput
    rw [hresult.1 j]
    dsimp [a]
    ring
  refine ⟨a,b,ha,hb,?_,?_,?_⟩
  · simpa only [hseed,houtput] using hresult.2.1
  · simpa only [houtput] using hresult.2.2.1
  · simpa only [houtput] using hresult.2.2.2

#print axioms original_profile_recurrence
#print axioms original_factor_model_converges
end Rows
end
end BDRS.RankTwoArc
