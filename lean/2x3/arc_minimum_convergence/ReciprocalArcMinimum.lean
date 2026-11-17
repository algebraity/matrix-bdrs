import OriginalArcMinimum

namespace BDRS.ArcMinimum
open BDRS.Cycle Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0

def reciprocalMass (eta : ℝ) (i : Fin 3) : ℝ :=
  if i=1 then eta/(2+eta) else 1/(2+eta)
def reciprocalBeta (M : ℝ) (i : Fin 3) : ℝ :=
  if i=0 then 0 else if i=1 then 1/(M+1) else 1
def reciprocalRatios (M : ℝ) (i : Fin 3) : ℝ :=
  if i=0 then 1/M else if i=1 then 1 else M

lemma reciprocalMass_pos {eta : ℝ} (he : 0<eta) (i : Fin 3) :
    0<reciprocalMass eta i := by
  unfold reciprocalMass
  split_ifs
  · exact div_pos he (by linarith)
  · exact div_pos (by norm_num) (by linarith)

lemma reciprocalMass_sum {eta : ℝ} (he : 0<eta) : ∑ i,reciprocalMass eta i=1 := by
  rw [Fin.sum_univ_three]
  norm_num [reciprocalMass]
  field_simp [ne_of_gt (show 0<2+eta by linarith)]
  <;>ring

lemma reciprocalBeta_bounds {M : ℝ} (hM : 1<M) (i : Fin 3) :
    0≤reciprocalBeta M i ∧ reciprocalBeta M i≤1 := by
  have hs0 : 0<1/(M+1) := div_pos (by norm_num) (by linarith)
  have hs1 : 1/(M+1)<1 := (div_lt_one (by linarith : 0<M+1)).2 (by linarith)
  unfold reciprocalBeta
  split_ifs <;>constructor <;>linarith

def reciprocalModel {M eta : ℝ} (hM : 1<M) (he : 0<eta) (e : Fin 3 ≃ Fin 3) :
    GlobalArc.Model (Fin 3) where
  c j:=reciprocalMass eta (e j)
  beta j:=reciprocalBeta M (e j)
  c_pos j:=reciprocalMass_pos he (e j)
  mass:=by rw [e.sum_comp];exact reciprocalMass_sum he
  beta_nonneg j:=(reciprocalBeta_bounds hM (e j)).1
  beta_le_one j:=(reciprocalBeta_bounds hM (e j)).2
  zeroIndex:=e.symm 0
  oneIndex:=e.symm 2
  beta_zero:=by simp [reciprocalBeta]
  beta_one:=by norm_num [reciprocalBeta]

def reciprocalSupport {M eta : ℝ} (hM : 1<M) (he : 0<eta) (e : Fin 3 ≃ Fin 3) :
    ThreeSupport (reciprocalModel hM he e) where
  middle:=1/(M+1)
  middle_pos:=div_pos (by norm_num) (by linarith)
  middle_lt_one:=(div_lt_one (by linarith : 0<M+1)).2 (by linarith)
  cls:=e
  cls_surjective:=e.surjective
  beta_eq:=fun _=>rfl

def reciprocalRows {M : ℝ} (hM : 1<M) : GlobalArc.RowParameters where
  low:=1/M
  width:=M-1/M
  rho:=1
  low_pos:=div_pos (by norm_num) (by linarith)
  width_pos:=by
    have hM0 : 0<M :=by linarith
    apply sub_pos.2
    exact (div_lt_iff₀ hM0).2 (by nlinarith)
  rho_pos:=by norm_num

lemma reciprocal_physical_ratios {M eta : ℝ} (hM : 1<M) (he : 0<eta)
    (e : Fin 3 ≃ Fin 3) (j : Fin 3) :
    (reciprocalModel hM he e).physicalRatios (reciprocalRows hM) j=reciprocalRatios M (e j) := by
  change 1/M+(M-1/M)*reciprocalBeta M (e j)=reciprocalRatios M (e j)
  generalize hi:e j=i
  fin_cases i <;>norm_num [reciprocalBeta,reciprocalRatios]
  all_goals field_simp [ne_of_gt (show 0<M by linarith),
    ne_of_gt (show 0<M+1 by linarith)] <;>ring

lemma reciprocal_support_mass {M eta : ℝ} (hM : 1<M) (he : 0<eta)
    (e : Fin 3 ≃ Fin 3) (i : Fin 3) :
    (reciprocalSupport hM he e).mass i=reciprocalMass eta i := by
  change (∑ j,if e j=i then reciprocalMass eta (e j) else 0)=reciprocalMass eta i
  rw [e.sum_comp (fun j=>if j=i then reciprocalMass eta j else 0)]
  simp

lemma reciprocal_balance {M eta : ℝ} (hM : 1<M) (he : 0<eta) (e : Fin 3 ≃ Fin 3) :
    (∑ j,(reciprocalModel hM he e).c j*
      ((reciprocalModel hM he e).physicalRatios (reciprocalRows hM) j*1)/
        (1+(reciprocalModel hM he e).physicalRatios (reciprocalRows hM) j*1))=
      (reciprocalRows hM).rho/(1+(reciprocalRows hM).rho) := by
  simp_rw [reciprocal_physical_ratios hM he e]
  change (∑ j,reciprocalMass eta (e j)*(reciprocalRatios M (e j)*1)/
      (1+reciprocalRatios M (e j)*1))=(1:ℝ)/(1+1)
  rw [e.sum_comp (fun j=>reciprocalMass eta j*(reciprocalRatios M j*1)/
    (1+reciprocalRatios M j*1))]
  rw [Fin.sum_univ_three]
  norm_num [reciprocalMass,reciprocalRatios]
  field_simp [ne_of_gt (show 0<M by linarith),ne_of_gt (show 0<M+1 by linarith),
    ne_of_gt (show 0<2+eta by linarith)]
  <;>ring

lemma reciprocal_alignment {M eta : ℝ} (hM : 1<M) (he : 0<eta) (e : Fin 3 ≃ Fin 3) :
    (1+((reciprocalRows hM).low+(reciprocalRows hM).width)*1)/
        (1+(reciprocalRows hM).low*1)=
      (reciprocalSupport hM he e).mass 2*(1-(reciprocalSupport hM he e).middle)/
        ((reciprocalSupport hM he e).mass 0*(reciprocalSupport hM he e).middle) := by
  rw [reciprocal_support_mass hM he e 2,reciprocal_support_mass hM he e 0]
  change (1+(1/M+(M-1/M))*1)/(1+(1/M)*1)=
    reciprocalMass eta 2*(1-1/(M+1))/(reciprocalMass eta 0*(1/(M+1)))
  norm_num [reciprocalMass]
  field_simp [ne_of_gt (show 0<M by linarith),ne_of_gt (show 0<M+1 by linarith),
    ne_of_gt (show 0<2+eta by linarith)]
  <;>ring

lemma reciprocal_rate {M : ℝ} (hM : 1<M) :
    (reciprocalRows hM).rate=1-1/M^2 := by
  have h0 : 0<M :=by linarith
  have hp : 0<M+1/M :=add_pos h0 (div_pos (by norm_num) h0)
  have h1 : (reciprocalRows hM).a+(reciprocalRows hM).width=M+1/M := by
    dsimp [GlobalArc.RowParameters.a,reciprocalRows]
    ring
  have h2 : (reciprocalRows hM).a+(1+(reciprocalRows hM).rho)*(reciprocalRows hM).width=2*M := by
    dsimp [GlobalArc.RowParameters.a,reciprocalRows]
    ring
  have h3 : (reciprocalRows hM).a+(reciprocalRows hM).rho*(reciprocalRows hM).width=M+1/M := by
    dsimp [GlobalArc.RowParameters.a,reciprocalRows]
    ring
  rw [GlobalArc.RowParameters.rate,GlobalArc.RowParameters.numeratorGap,
    GlobalArc.RowParameters.Dmax,h1,h2,h3]
  dsimp [GlobalArc.RowParameters.a,reciprocalRows]
  field_simp [ne_of_gt h0,ne_of_gt hp]
  <;>ring

/-- Arbitrary contrast, arbitrary positive original start and original column gauges. -/
theorem reciprocal_original_converges {M eta : ℝ} (hM : 1<M) (he : 0<eta)
    (e : Fin 3 ≃ Fin 3) {K : Fin 2 → Fin 3 → ℝ} {v : Fin 3 → ℝ}
    (hK : ∀ i j,0<K i j) (hv : ∀ j,0<v j)
    (hk : ∀ j,K 0 j/K 1 j=reciprocalRatios M (e j)) :
    ∃ a : Fin 2 → ℝ,∃ b : Fin 3 → ℝ,
      (∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n=>((bdrsStep (fun _ : Fin 2=>(1:ℝ)/2)
        (fun j=>reciprocalMass eta (e j)))^[n] (K,v)).1)
        atTop (𝓝 (fun i j=>a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=(1:ℝ)/2) ∧
      (∀ j,∑ i,a i*K i j*b j=reciprocalMass eta (e j)) := by
  let P:=reciprocalModel hM he e
  let T:=reciprocalSupport hM he e
  let R:=reciprocalRows hM
  have hcSum : (∑ j,reciprocalMass eta (e j))=1 :=by
    rw [e.sum_comp]
    exact reciprocalMass_sum he
  apply original_converges (star:=1) P T R hK (by intro i;norm_num)
    (fun j=>reciprocalMass_pos he (e j))
    (by rw [Fin.sum_univ_two,hcSum];norm_num) hv
  · intro j
    rw [hcSum]
    simp [P,reciprocalModel]
  · intro j
    rw [hk j]
    exact (reciprocal_physical_ratios hM he e j).symm
  · norm_num [R,reciprocalRows]
  · norm_num
  · exact reciprocal_balance hM he e
  · exact reciprocal_alignment hM he e

#print axioms reciprocal_balance
#print axioms reciprocal_alignment
#print axioms reciprocal_rate
#print axioms reciprocal_original_converges
end
end BDRS.ArcMinimum
