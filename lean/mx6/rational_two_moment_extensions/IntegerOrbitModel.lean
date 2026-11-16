import ScalarTransport
import MomentCrossRatios

namespace BDRS.TwoMomentSix
open BDRS.Cycle BDRS.RealRotatingSix Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def IntegerSixCounterexample {R : Type*} [Fintype R] (q : C6 → ℝ) : Prop :=
  ∃ M : R → C6 → ℕ, ∃ r : R → ℝ,
    (∀ i j, 0 < M i j) ∧ (∀ i, 0 < r i) ∧ (∀ i, RationalReal (r i)) ∧ (∑ i, r i=1) ∧
    (∀ j, 0 < c j) ∧ (∑ j, c j=1) ∧
    (∀ j, 0 < initialV q j) ∧ (∀ j, RationalReal (initialV q j)) ∧
    ActualSixFailure q r (fun i j => (M i j:ℝ)) ∧
    (∀ i h, i≠h → ∃ j, (M i j:ℝ)*(M h 0:ℝ)-(M i 0:ℝ)*(M h j:ℝ)≠0) ∧
    (∀ i l j h, (M i j:ℝ)*(M l h:ℝ)/((M i h:ℝ)*(M l j:ℝ))≤(2:ℝ)^64) ∧
    (∃ i l j h, (M i j:ℝ)*(M l h:ℝ)/((M i h:ℝ)*(M l j:ℝ))=(2:ℝ)^64)

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

lemma transport_input_crossratio {q : C6 → ℝ} {K : I → C6 → ℝ} {a : ℝ}
    (e : I ≃ J) (ha : 0 < a) (hq : ∀ j, 0 < q j) (hK : ∀ i j, 0 < K i j)
    (i l : J) (j h : C6) :
    input q (transportKernel e a K) i j*input q (transportKernel e a K) l h/
      (input q (transportKernel e a K) i h*input q (transportKernel e a K) l j)=
      K (e.symm i) j*K (e.symm l) h/(K (e.symm i) h*K (e.symm l) j) := by
  rw [input_crossratio_eq (K:=transportKernel e a K) hq (fun i j => mul_pos ha (hK _ j))]
  unfold transportKernel
  field_simp [ne_of_gt ha,ne_of_gt (hK (e.symm i) h),ne_of_gt (hK (e.symm l) j)]
  <;> ring

/-- An exact rational covariant witness with separated rows and sharp
contrast64 becomes a literal positive-natural matrix on any equivalent row type. -/
theorem integer_counterexample_of_data {q : C6 → ℝ} {K : I → C6 → ℝ} {r : I → ℝ}
    (e : I ≃ J) (hq : ∀ j, 0 < q j) (hqr : ∀ j, RationalReal (q j))
    (hrot : Function.Injective (fun k : C6 => rot k q))
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrr : ∀ i, RationalReal (r i))
    (hMrat : ∀ i j, RationalReal (input q K i j))
    (per : C6 → I ≃ I) (hcov : ∀ k i j, K i j=K (per k i) (j-k))
    (hrcov : ∀ k i, r (per k i)=r i)
    (hbalance : ∀ j, z q j*colDen K r (z q) j=target q j)
    (hsep : ∀ i h, i≠h → ∃ j, K i j*K h 0-K i 0*K h j≠0)
    (hbound : ∀ i l j h, K i j*K l h/(K i h*K l j)≤(2:ℝ)^64)
    (hattain : ∃ i l j h, K i j*K l h/(K i h*K l j)=(2:ℝ)^64) :
    IntegerSixCounterexample (R:=J) q := by
  let f : J × C6 → ℝ := fun ij => input q K (e.symm ij.1) ij.2
  have hfpos : ∀ ij, 0 < f ij := fun ij => mul_pos (hK _ _) (Q_pos hq 1 _)
  obtain ⟨A,hA,g,hg⟩ := integer_common_scale f (fun ij => hMrat _ _) hfpos
  have ha : (0:ℝ) < (A:ℝ) := by exact_mod_cast hA
  let M : J → C6 → ℕ := fun i j => g (i,j)
  let rnew : J → ℝ := transportMass e r
  have hMpoint (i : J) (j : C6) : (M i j:ℝ)=input q (transportKernel e (A:ℝ) K) i j := by
    calc
      (M i j:ℝ)=(A:ℝ)*input q K (e.symm i) j := (hg (i,j)).2
      _ = input q (transportKernel e (A:ℝ) K) i j := (transport_input e _ _ _ _ _).symm
  have hMeq : (fun i j => (M i j:ℝ))=input q (transportKernel e (A:ℝ) K) := by
    funext i j
    exact hMpoint i j
  have hcert := scalar_transport_counterexample e ha hq hrot hK hr per hcov hrcov hbalance
  have hfail := actual_failure_of_certified hcert
  rw [←hMeq] at hfail
  refine ⟨M,rnew,(fun i j => (hg (i,j)).1),(fun i => hr _),(fun i => hrr _),
    hcert.2.2.2.2.1,c_pos,column_mass,
    (fun j => div_pos (Q_pos hq 1 j) (Q_pos hq 0 j)),?_,hfail,?_,?_,?_⟩
  · intro j
    exact rr_div (hqr _) (hqr _)
  · intro i h hih
    have hi : e.symm i≠e.symm h := fun hh => hih (e.symm.injective hh)
    obtain ⟨j,hj⟩ := input_row_separation hq hsep (e.symm i) (e.symm h) hi
    refine ⟨j,?_⟩
    simp_rw [hMpoint,transport_input]
    have hid : (A:ℝ)*input q K (e.symm i) j*((A:ℝ)*input q K (e.symm h) 0)-
        (A:ℝ)*input q K (e.symm i) 0*((A:ℝ)*input q K (e.symm h) j)=
        (A:ℝ)^2*(input q K (e.symm i) j*input q K (e.symm h) 0-
          input q K (e.symm i) 0*input q K (e.symm h) j) := by ring
    rw [hid]
    exact mul_ne_zero (ne_of_gt (sq_pos_of_pos ha)) hj
  · intro i l j h
    simp_rw [hMpoint]
    rw [transport_input_crossratio e ha hq hK]
    exact hbound _ _ _ _
  · obtain ⟨i,l,j,h,hattain⟩ := hattain
    refine ⟨e i,e l,j,h,?_⟩
    simp_rw [hMpoint]
    rw [transport_input_crossratio e ha hq hK,e.symm_apply_apply,e.symm_apply_apply]
    exact hattain

#print axioms integer_counterexample_of_data
end
end BDRS.TwoMomentSix
