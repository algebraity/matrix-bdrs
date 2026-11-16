import OrbitCounterexample
import RationalInputScale

namespace BDRS.TwoMomentSix
open BDRS.Cycle BDRS.RealRotatingSix Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def transportKernel (e : I ≃ J) (a : ℝ) (K : I → C6 → ℝ) (i : J) (j : C6) : ℝ := a*K (e.symm i) j
def transportMass (e : I ≃ J) (r : I → ℝ) (i : J) : ℝ := r (e.symm i)
def transportPerm (e : I ≃ J) (per : C6 → I ≃ I) (k : C6) : J ≃ J := e.symm.trans ((per k).trans e)

lemma transport_rowDen (e : I ≃ J) (a : ℝ) (K : I → C6 → ℝ) (z : C6 → ℝ) (i : J) :
    rowDen (transportKernel e a K) z i=a*rowDen K z (e.symm i) := by
  unfold rowDen transportKernel
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma transport_colDen {K : I → C6 → ℝ} {r : I → ℝ} {z : C6 → ℝ} {a : ℝ}
    (e : I ≃ J) (ha : 0 < a) (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) (j : C6) :
    colDen (transportKernel e a K) (transportMass e r) z j=colDen K r z j := by
  unfold colDen
  apply Fintype.sum_equiv e.symm
  intro i
  rw [transport_rowDen]
  dsimp only [transportKernel,transportMass]
  field_simp [ne_of_gt ha,ne_of_gt (rowDen_pos hK hz (e.symm i))]
  <;> ring

/-- Global kernel scaling and bijective row relabeling preserve the exact
balance and the valid-original six-cycle construction. -/
theorem scalar_transport_counterexample {q : C6 → ℝ} {K : I → C6 → ℝ} {r : I → ℝ}
    (e : I ≃ J) {a : ℝ} (ha : 0 < a)
    (hq : ∀ j, 0 < q j) (hrot : Function.Injective (fun k : C6 => rot k q))
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (per : C6 → I ≃ I)
    (hcov : ∀ k i j, K i j=K (per k i) (j-k)) (hrcov : ∀ k i, r (per k i)=r i)
    (hbalance : ∀ j, z q j*colDen K r (z q) j=target q j) :
    CertifiedKernel q (transportKernel e a K) (transportMass e r) := by
  apply positive_covariant_counterexample hq hrot
    (fun i j => mul_pos ha (hK _ j)) (fun i => hr _) (transportPerm e per)
  · intro k i j
    change a*K (e.symm i) j=a*K (e.symm (e (per k (e.symm i)))) (j-k)
    rw [e.symm_apply_apply,hcov]
  · intro k i
    change r (e.symm (e (per k (e.symm i))))=r (e.symm i)
    rw [e.symm_apply_apply,hrcov]
  · intro j
    change z q j*colDen (transportKernel e a K) (transportMass e r) (z q) j=target q j
    rw [transport_colDen (r:=r) (z:=z q) e ha hK (z_pos hq)]
    exact hbalance j

def ActualSixFailure {R : Type*} [Fintype R] (q : C6 → ℝ) (r : R → ℝ) (M : R → C6 → ℝ) : Prop :=
    (∀ n : ℕ, ((bdrsStep r c)^[n+7] (M,initialV q)).1=((bdrsStep r c)^[n+1] (M,initialV q)).1) ∧
    Function.Injective (fun k : Fin 6 => ((bdrsStep r c)^[k.val+1] (M,initialV q)).1) ∧
    ¬ ∃ X : R → C6 → ℝ, Tendsto (fun n => ((bdrsStep r c)^[n] (M,initialV q)).1) atTop (𝓝 X)

theorem actual_failure_of_certified {q : C6 → ℝ} {K : I → C6 → ℝ} {r : I → ℝ}
    (h : CertifiedKernel q K r) : ActualSixFailure q r (input q K) := by
  rcases h with ⟨hK,hr,hc,hv,hm,hcm,hmat,hperiod,hinj,hnot⟩
  refine ⟨?_,?_,hnot⟩
  · intro n
    have hn : n+7=(n+6)+1 := by omega
    rw [hn,hmat,hmat,hperiod]
  · intro n m hh
    apply hinj
    simpa only [hmat] using hh

lemma transport_input (e : I ≃ J) (a : ℝ) (q : C6 → ℝ) (K : I → C6 → ℝ) (i : J) (j : C6) :
    input q (transportKernel e a K) i j=a*input q K (e.symm i) j := by
  unfold input transportKernel
  ring

#print axioms scalar_transport_counterexample
#print axioms actual_failure_of_certified
end
end BDRS.TwoMomentSix
