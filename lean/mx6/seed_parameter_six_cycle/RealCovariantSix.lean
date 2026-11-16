import RotatingData

namespace BDRS.RealRotatingSix
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [Nonempty I]

def input (q : C6 → ℝ) (K : I → C6 → ℝ) (i : I) (j : C6) : ℝ := K i j*Q q 1 j
def phase (q : C6 → ℝ) (K : I → C6 → ℝ) (r : I → ℝ) (n : ℕ) : I → C6 → ℝ :=
  (explicitState K r (alpha q) (Q q) n).1

lemma row_mass_of_balance {q : C6 → ℝ} {K : I → C6 → ℝ} {r : I → ℝ}
    (hq : ∀ j, 0<q j) (hK : ∀ i j, 0<K i j)
    (hbalance : ∀ j, z q j*colDen K r (z q) j=target q j) : (∑ i, r i)=1 := by
  calc
    (∑ i, r i)=∑ j, z q j*colDen K r (z q) j :=
      (marginal_mass_identity (fun i => ne_of_gt (rowDen_pos hK (z_pos hq) i))).symm
    _ = ∑ j, target q j := Finset.sum_congr rfl (fun j _ => hbalance j)
    _ = 1 := target_mass hq

lemma base_sinkhorn {q : C6 → ℝ} {K : I → C6 → ℝ} {r : I → ℝ}
    (hq : ∀ j, 0<q j) (hbalance : ∀ j, z q j*colDen K r (z q) j=target q j) (j : C6) :
    sinkhorn K r c (z q) j=alpha q*q j := by
  have hD : colDen K r (z q) j=target q j/z q j := by
    apply (eq_div_iff (ne_of_gt (z_pos hq j))).2
    nlinarith [hbalance j]
  unfold sinkhorn
  rw [hD,target_relation hq]
  field_simp [ne_of_gt (c_pos j),ne_of_gt (alpha_pos hq),ne_of_gt (hq j)]

lemma rowDen_rot {K : I → C6 → ℝ} (per : C6 → I ≃ I)
    (hcov : ∀ k i j, K i j=K (per k i) (j-k)) (v : C6 → ℝ) (k : C6) (i : I) :
    rowDen K (rot k v) i=rowDen K v (per k i) := by
  unfold rowDen
  apply Fintype.sum_equiv (Equiv.subRight k)
  intro j
  change K i j*v (j-k)=K (per k i) (j-k)*v (j-k)
  rw [hcov]

lemma colDen_rot {K : I → C6 → ℝ} {r : I → ℝ} (per : C6 → I ≃ I)
    (hcov : ∀ k i j, K i j=K (per k i) (j-k)) (hrcov : ∀ k i, r (per k i)=r i)
    (v : C6 → ℝ) (k j : C6) : colDen K r (rot k v) j=colDen K r v (j-k) := by
  unfold colDen
  apply Fintype.sum_equiv (per k)
  intro i
  rw [rowDen_rot per hcov,hrcov,hcov]

lemma sinkhorn_Q {q : C6 → ℝ} {K : I → C6 → ℝ} {r : I → ℝ}
    (hq : ∀ j, 0<q j) (per : C6 → I ≃ I)
    (hcov : ∀ k i j, K i j=K (per k i) (j-k)) (hrcov : ∀ k i, r (per k i)=r i)
    (hbalance : ∀ j, z q j*colDen K r (z q) j=target q j) (n : ℕ) (j : C6) :
    sinkhorn K r c (extrap (Q q) n) j=alpha q*Q q (n+2) j := by
  rw [extrap_Q,Q_two]
  unfold sinkhorn
  rw [colDen_rot per hcov hrcov]
  exact base_sinkhorn hq hbalance (j-(n:C6))

lemma phase_period (q : C6 → ℝ) (K : I → C6 → ℝ) (r : I → ℝ) (n : ℕ) :
    phase q K r (n+6)=phase q K r n := by
  unfold phase explicitState
  have hn : n+6+2=n+2+6 := by omega
  rw [hn,Q_period,extrap_period]

lemma phases_injective {q : C6 → ℝ} {K : I → C6 → ℝ} {r : I → ℝ}
    (hq : ∀ j, 0<q j) (hrot : Function.Injective (fun k : C6 => rot k q))
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) :
    Function.Injective (fun n : Fin 6 => phase q K r n.val) := by
  intro n m h
  let pn : I → ℝ := fun i => alpha q*r i/rowDen K (extrap (Q q) n.val) i
  let pm : I → ℝ := fun i => alpha q*r i/rowDen K (extrap (Q q) m.val) i
  have he : ∀ t j, 0<extrap (Q q) t j := fun t j => div_pos (sq_pos_of_pos (Q_pos hq (t+1) j)) (Q_pos hq t j)
  have hpn : ∀ i, 0<pn i := fun i => div_pos (mul_pos (alpha_pos hq) (hr i)) (rowDen_pos hK (he n.val) i)
  have heq : ∀ i j, pn i*K i j*Q q (n.val+2) j=pm i*K i j*Q q (m.val+2) j := by
    intro i j
    have hh := congrFun (congrFun h i) j
    dsimp only [phase,explicitState] at hh
    dsimp only [pn,pm]
    convert hh using 1 <;> ring
  exact normalized_q_phases_injective hq hrot (normalized_factor_unique (0:C6) hK hpn
    (Q_pos hq (n.val+2)) (Q_pos hq (m.val+2)) heq)

def CertifiedKernel (q : C6 → ℝ) (K : I → C6 → ℝ) (r : I → ℝ) : Prop :=
    (∀ i j, 0 < input q K i j) ∧ (∀ i, 0<r i) ∧ (∀ j, 0<c j) ∧ (∀ j, 0 < initialV q j) ∧
    (∑ i, r i=1) ∧ (∑ j, c j=1) ∧
    (∀ n, ((bdrsStep r c)^[n+1] (input q K,initialV q)).1=phase q K r n) ∧
    (∀ n, phase q K r (n+6)=phase q K r n) ∧ Function.Injective (fun n : Fin 6 => phase q K r n.val) ∧
    ¬ ∃ X : I → C6 → ℝ, Tendsto (fun n => ((bdrsStep r c)^[n] (input q K,initialV q)).1) atTop (𝓝 X)

/-- Arbitrary positive real q and covariant kernels satisfying the six balances produce actual valid-start failure. -/
theorem positive_covariant_counterexample {q : C6 → ℝ} {K : I → C6 → ℝ} {r : I → ℝ}
    (hq : ∀ j, 0<q j) (hrot : Function.Injective (fun k : C6 => rot k q))
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (per : C6 → I ≃ I)
    (hcov : ∀ k i j, K i j=K (per k i) (j-k)) (hrcov : ∀ k i, r (per k i)=r i)
    (hbalance : ∀ j, z q j*colDen K r (z q) j=target q j) : CertifiedKernel q K r := by
  have hs : ∀ n j, sinkhorn K r c (extrap (Q q) n) j=alpha q*Q q (n+2) j :=
    sinkhorn_Q hq per hcov hrcov hbalance
  have hseed : seed K (Q q)=(input q K,initialV q) := rfl
  have horbit : ∀ n, (bdrsStep r c)^[n+1] (input q K,initialV q)=explicitState K r (alpha q) (Q q) n := by
    intro n
    have h := explicit_orbit (K:=K) (r:=r) (c:=c) (α:=alpha q) (Q:=Q q)
      hK hr (alpha_pos hq) (Q_pos hq) hs n
    rw [hseed] at h
    exact h
  have hmat : ∀ n, ((bdrsStep r c)^[n+1] (input q K,initialV q)).1=phase q K r n :=
    fun n => congrArg Prod.fst (horbit n)
  refine ⟨fun i j => mul_pos (hK i j) (Q_pos hq 1 j),hr,c_pos,
    fun j => div_pos (Q_pos hq 1 j) (Q_pos hq 0 j),row_mass_of_balance hq hK hbalance,column_mass,
    hmat,phase_period q K r,phases_injective hq hrot hK hr,?_⟩
  have hneq : phase q K r 0≠phase q K r 1 := by
    intro h
    have hh : (0:Fin 6)=(1:Fin 6) := phases_injective hq hrot hK hr h
    norm_num at hh
  rintro ⟨X,hX⟩
  have ht := hX.comp (tendsto_add_atTop_nat 1)
  have ht' : Tendsto (phase q K r) atTop (𝓝 X) := by simpa only [Function.comp_def,hmat] using ht
  exact periodic_six_not_convergent (phase_period q K r) hneq ⟨X,ht'⟩

theorem input_row_separation {q : C6 → ℝ} {K : I → C6 → ℝ} (hq : ∀ j, 0<q j)
    (hsep : ∀ i h, i≠h → ∃ j, K i j*K h 0-K i 0*K h j≠0) :
    ∀ i h, i≠h → ∃ j, input q K i j*input q K h 0-input q K i 0*input q K h j≠0 := by
  intro i h hih
  obtain ⟨j,hj⟩ := hsep i h hih
  refine ⟨j,?_⟩
  have hid : input q K i j*input q K h 0-input q K i 0*input q K h j=
      (Q q 1 j*Q q 1 0)*(K i j*K h 0-K i 0*K h j) := by unfold input; ring
  rw [hid]
  exact mul_ne_zero (ne_of_gt (mul_pos (Q_pos hq 1 j) (Q_pos hq 1 0))) hj

#print axioms positive_covariant_counterexample
#print axioms input_row_separation
end
end BDRS.RealRotatingSix
