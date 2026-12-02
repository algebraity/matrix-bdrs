import WeightedFiniteTrace

namespace BDRS.WeightedDiagonalDominant
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

def historyW (c : I → ℝ) (b : ℝ) (Q : ℕ → I → ℝ) (n : ℕ) : ℝ :=
  responseWeight c b (extrap Q n)
def historyP (c : I → ℝ) (b : ℝ) (Q : ℕ → I → ℝ) (n : ℕ) : I → ℝ :=
  density c (rowReciprocal c b (extrap Q n))
def historyZ (c : I → ℝ) (Q : ℕ → I → ℝ) (n : ℕ) : I → ℝ :=
  density c (extrap Q (n+1))
def historyR (Q : ℕ → I → ℝ) (n : ℕ) (i : I) : ℝ :=Q (n+2) i/Q (n+1) i
def historyA (c : I → ℝ) (b : ℝ) (Q : ℕ → I → ℝ) (n : ℕ) : ℝ :=
  mean c (fun i=>rowDen (kernel c b) (extrap Q n) i/Q (n+1) i)
def historyGamma (c : I → ℝ) (b : ℝ) (Q : ℕ → I → ℝ) (n : ℕ) : ℝ :=
  Real.log (historyA c b Q n)-mean c (fun i=>Real.log (historyR Q n i))

lemma bare_pos {Q : ℕ → I → ℝ} (hQ : ∀ n i,0<Q n i) (n : ℕ) (i : I) :
    0<extrap Q n i :=div_pos (sq_pos_of_pos (hQ (n+1) i)) (hQ n i)
lemma historyW_pos {c : I → ℝ} {b : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hQ : ∀ n i,0<Q n i) (n : ℕ) : 0<historyW c b Q n :=
  responseWeight_pos hc hb (bare_pos hQ n)
lemma historyP_pos {c : I → ℝ} {b : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hQ : ∀ n i,0<Q n i) (n : ℕ) (i : I) :
    0<historyP c b Q n i :=density_pos hc (rowReciprocal_pos hc hb (bare_pos hQ n)) i
lemma historyP_mean {c : I → ℝ} {b : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hQ : ∀ n i,0<Q n i) (n : ℕ) :
    mean c (historyP c b Q n)=1 :=density_mean hc (rowReciprocal_pos hc hb (bare_pos hQ n))
lemma historyZ_pos {c : I → ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hQ : ∀ n i,0<Q n i) (n : ℕ) (i : I) :
    0<historyZ c Q n i :=density_pos hc (bare_pos hQ (n+1)) i
lemma historyZ_mean {c : I → ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hQ : ∀ n i,0<Q n i) (n : ℕ) :
    mean c (historyZ c Q n)=1 :=density_mean hc (bare_pos hQ (n+1))
lemma historyR_pos {Q : ℕ → I → ℝ} (hQ : ∀ n i,0<Q n i) (n : ℕ) (i : I) :
    0<historyR Q n i :=div_pos (hQ (n+2) i) (hQ (n+1) i)
lemma historyA_pos {c : I → ℝ} {b : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hQ : ∀ n i,0<Q n i) (n : ℕ) : 0<historyA c b Q n :=
  mean_pos hc (fun i=>div_pos (rowDen_pos (kernel_pos hc hb) (bare_pos hQ n) i) (hQ (n+1) i))

lemma history_produced {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hC : 0<C) (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (n : ℕ) (i : I) : Q (n+2) i=1/(historyW c b Q n*(1+b*historyP c b Q n i)) := by
  rw [←hrec n i,weighted_response hc hb hC (bare_pos hQ n)]
  apply congrArg (fun x : ℝ=>1/x)
  change responseWeight c b (extrap Q n)+b*rowReciprocal c b (extrap Q n) i=
    responseWeight c b (extrap Q n)*(1+b*(rowReciprocal c b (extrap Q n) i/responseWeight c b (extrap Q n)))
  have hW : responseWeight c b (extrap Q n)≠0:=ne_of_gt (historyW_pos hc hb hQ n)
  field_simp [hW]
  <;> ring

lemma historyP_inverse {c : I → ℝ} {b : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hQ : ∀ n i,0<Q n i) (n : ℕ) (i : I) :
    1/historyP c b Q n i=rowDen (kernel c b) (extrap Q n) i*historyW c b Q n := by
  simp only [historyP,density,historyW,responseWeight,rowReciprocal]
  field_simp [ne_of_gt (rowDen_pos (kernel_pos hc hb) (bare_pos hQ n) i),
    ne_of_gt (mean_pos hc (rowReciprocal_pos hc hb (bare_pos hQ n)))]

lemma historyA_as_ratio {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hC : 0<C) (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (n : ℕ) : historyA c b Q n=mean c (fun i=>historyR Q n i*(b+1/historyP c b Q n i)) := by
  apply mean_congr
  intro i
  rw [historyP_inverse hc hb hQ]
  have hD:=rowDen_pos (kernel_pos hc hb) (bare_pos hQ n) i
  have hW:=historyW_pos hc hb hQ n
  have hden : 0<historyW c b Q n+b*rowReciprocal c b (extrap Q n) i :=
    add_pos_of_pos_of_nonneg hW (mul_nonneg hb (rowReciprocal_pos hc hb (bare_pos hQ n) i).le)
  unfold historyR
  rw [←hrec n i,weighted_response hc hb hC (bare_pos hQ n)]
  unfold rowReciprocal historyW at *
  field_simp [ne_of_gt hD,ne_of_gt hden,ne_of_gt (hQ (n+1) i)]
  <;> ring

lemma history_next_ratio {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hb : 0≤b) (hC : 0<C) (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (n : ℕ) (i : I) : historyR Q (n+1) i/historyR Q n i=1/responseRatio c b (historyZ c Q n) i := by
  let rho:=responseRatio c b (historyZ c Q n) i
  have hrho : 0<rho:=responseRatio_pos hc hb (historyZ_pos hc hQ n) i
  have hn : n+1+2=n+3 :=by omega
  have hout : Q (n+3) i=extrap Q (n+1) i/rho := by
    rw [←hn,←hrec (n+1) i]
    exact response_input_ratio hc hb hC (bare_pos hQ (n+1)) i
  change (Q (n+1+2) i/Q (n+1+1) i)/(Q (n+2) i/Q (n+1) i)=1/rho
  rw [hn,show n+1+1=n+2 by omega,hout]
  unfold extrap
  field_simp [ne_of_gt hrho,ne_of_gt (hQ (n+2) i),ne_of_gt (hQ (n+1) i)]

#print axioms history_produced
#print axioms historyA_as_ratio
#print axioms history_next_ratio
end
end BDRS.WeightedDiagonalDominant
