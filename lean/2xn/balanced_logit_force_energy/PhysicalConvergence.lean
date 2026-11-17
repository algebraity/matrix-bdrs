import PhysicalEnergy
import CompactDescent
import PhysicalOneSided

namespace BDRS.BalancedForce
open BDRS.TwoRow BDRS.TwoRow.Bernoulli Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [Nonempty I]

def pairMap (k c : I → ℝ) (p : ℝ × ℝ) : ℝ × ℝ := (logOutput k c p.1 p.2,p.1)

lemma pairMap_continuous {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) :
    Continuous (pairMap k c) := by
  have hh:=BDRS.TwoRow.OneSided.logMap_continuous hk hc (by norm_num : (0:ℝ)<1)
  exact hh.prodMk continuous_fst

lemma pairEnergy_continuous {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (star : ℝ) :
    Continuous (fun p : ℝ × ℝ=>pairEnergy k c star p.1 p.2) := by
  have hp : Continuous (potential k c star) :=
    continuous_iff_continuousAt.2 (fun t=>(potential_derivative hk hc hcs star t).continuousAt)
  exact (hp.comp continuous_fst).add (((continuous_fst.sub continuous_snd).pow 2).div_const 2)

theorem log_history_converges {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hne : ∃ i j,k i≠k j) {star : ℝ}
    (hstar : force k c star=0) {t : ℕ → ℝ}
    (hrec : ∀ n,t (n+2)=logOutput k c (t (n+1)) (t n)) : Tendsto t atTop (𝓝 star) := by
  obtain ⟨a,b,ha,hb,hbounds⟩:=BDRS.TwoRow.OneSided.scalarMap_uniform_bounds hk hc
    (by norm_num : (0:ℝ)<1)
  have hlogbounds : ∀ n,Real.log a≤t (n+2) ∧ t (n+2)≤Real.log b := by
    intro n
    rw [hrec n]
    have hh:=hbounds (Real.exp (t (n+1))) (Real.exp (t n)) (Real.exp_pos _) (Real.exp_pos _)
    exact ⟨Real.log_le_log ha hh.1,
      Real.log_le_log (scalarMap_pos hk hc (by norm_num : (0:ℝ)<1) (Real.exp_pos _) (Real.exp_pos _)) hh.2⟩
  let S : Set (ℝ × ℝ):=Set.Icc (Real.log a) (Real.log b) ×ˢ Set.Icc (Real.log a) (Real.log b)
  have hS : IsCompact S :=isCompact_Icc.prod isCompact_Icc
  let z : ℕ → ℝ × ℝ:=fun n=>(t (n+3),t (n+2))
  have hz : ∀ n,z n∈S :=by
    intro n
    change (Real.log a≤t (n+3) ∧ t (n+3)≤Real.log b) ∧
      (Real.log a≤t (n+2) ∧ t (n+2)≤Real.log b)
    exact ⟨by simpa only [Nat.add_assoc] using hlogbounds (n+1),hlogbounds n⟩
  have hzr : ∀ n,z (n+1)=pairMap k c (z n) :=by
    intro n
    apply Prod.ext
    · dsimp [z,pairMap]
      simpa only [Nat.add_assoc] using hrec (n+2)
    · rfl
  have hlimit : Tendsto z atTop (𝓝 (star,star)) :=
    compact_descent_converges hS (pairEnergy_continuous hk hc hcs star) (pairMap_continuous hk hc) hz hzr
      (fun p _=>pairEnergy_nonneg hk hc hcs hstar p.1 p.2)
      (fun p _=>pairEnergy_nonincrease hk hc hcs hne hstar p.1 p.2)
      (fun p _ hp=>pairEnergy_strict hk hc hcs hne hstar hp)
  have ht : Tendsto (fun n=>t (n+3)) atTop (𝓝 star) :=by
    simpa only [Function.comp_def,z] using continuous_fst.continuousAt.tendsto.comp hlimit
  exact (tendsto_add_atTop_iff_nat 3).1 ht

theorem scalar_history_converges {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) {X : ℕ → ℝ} (hX : ∀ n,0<X n)
    (hrec : ∀ n,X (n+2)=scalarMap k c 1 (X (n+1)) (X n)) :
    ∃ s : ℝ,0<s ∧ Tendsto X atTop (𝓝 s) := by
  classical
  by_cases hconst : ∀ i j,k i=k j
  · let i0 : I:=Classical.arbitrary I
    have ht : ∀ n,X (n+2)=1/k i0 :=by
      intro n
      rw [hrec n]
      exact scalarMap_constant_ratios hk hc (hX (n+1)) (hX n) hconst i0
    refine ⟨1/k i0,div_pos (by norm_num) (hk i0),?_⟩
    apply (tendsto_add_atTop_iff_nat 2).1
    have he : (fun n=>X (n+2))=(fun _ : ℕ=>(1:ℝ)/k i0) :=funext ht
    rw [he]
    exact tendsto_const_nhds
  · push_neg at hconst
    obtain ⟨star,hstar⟩:=exists_force_zero hk hc hcs
    let t : ℕ → ℝ:=fun n=>Real.log (X n)
    have htr : ∀ n,t (n+2)=logOutput k c (t (n+1)) (t n) :=by
      intro n
      simpa only [t,logOutput,Real.exp_log (hX (n+1)),Real.exp_log (hX n)] using
        congrArg Real.log (hrec n)
    have ht:=log_history_converges hk hc hcs hconst hstar htr
    have hh:=Real.continuous_exp.continuousAt.tendsto.comp ht
    refine ⟨Real.exp star,Real.exp_pos star,?_⟩
    convert hh using 1
    funext n
    exact (Real.exp_log (hX n)).symm

#print axioms log_history_converges
#print axioms scalar_history_converges
end
end BDRS.BalancedForce
