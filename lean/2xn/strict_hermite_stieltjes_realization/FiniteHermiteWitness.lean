import HermitePeriodicWitness

namespace BDRS.StrictHermite
open Matrix BDRS.Cycle Filter
open scoped BigOperators ComplexOrder Topology
noncomputable section
set_option maxHeartbeats 0

def phaseIndex {p : ℕ} (hp : 0<p) (n : ℕ) : Fin p := ⟨n%p,Nat.mod_lt n hp⟩

lemma phaseIndex_period {p : ℕ} (hp : 0<p) (n : ℕ) :
    phaseIndex hp (n+p)=phaseIndex hp n := by
  apply Fin.ext
  simp [phaseIndex]

lemma phaseIndex_val_add {p : ℕ} (hp : 0<p) (n k : ℕ) :
    phaseIndex hp ((phaseIndex hp n).val+k)=phaseIndex hp (n+k) := by
  apply Fin.ext
  simp [phaseIndex,Nat.add_mod]

lemma phaseIndex_val {p : ℕ} (hp : 0<p) (i : Fin p) : phaseIndex hp i.val=i := by
  apply Fin.ext
  exact Nat.mod_eq_of_lt i.isLt

/-- Finite cyclic equations, with no infinite recurrence premise or initial-slice assumption. -/
theorem finite_strict_hermite_witness {p : ℕ} (hp : 0<p) {R rho : ℝ}
    {x q d : Fin p → ℝ} (hR : 0<R) (hrho : 0<rho)
    (hx : Function.Injective x) (hxp : ∀ i, 0<x i)
    (hB : (hermiteB R x q d).PosDef) (hG : Matrix.PosDef (loewner1 x q d))
    (hphase : ∀ i : Fin p,
      (x (phaseIndex hp (i.val+2))-rho*x i+2*rho*x (phaseIndex hp (i.val+1)))*
        q (phaseIndex hp (i.val+1))+
      (x i-x (phaseIndex hp (i.val+1)))*
        (x (phaseIndex hp (i.val+2))+rho*x (phaseIndex hp (i.val+1)))*
          d (phaseIndex hp (i.val+1))=rho*R)
    (hnonconstant : ∃ i j : Fin p, i≠j) :
    ∃ (S : Finset (Option (Fin p))) (c : S → ℝ)
      (M : Fin 2 → S → ℝ) (r : Fin 2 → ℝ) (v : S → ℝ),
      S.Nonempty ∧ S.card≤p+1 ∧
      (∀ j, 0<c j) ∧ (∑ j,c j)=R ∧
      (∀ i j, 0<M i j) ∧ (∀ i, 0<r i) ∧ (∀ j, 0<v j) ∧
      (∑ i,r i)=R ∧ r 0/r 1=rho ∧
      ¬ ∃ L : Fin 2 → S → ℝ,
        Tendsto (fun n => ((bdrsStep r c)^[n] (M,v)).1) atTop (𝓝 L) := by
  have hnat : ∀ n,
      (x (phaseIndex hp (n+2))-rho*x (phaseIndex hp n)+
        2*rho*x (phaseIndex hp (n+1)))*q (phaseIndex hp (n+1))+
      (x (phaseIndex hp n)-x (phaseIndex hp (n+1)))*
        (x (phaseIndex hp (n+2))+rho*x (phaseIndex hp (n+1)))*
          d (phaseIndex hp (n+1))=rho*R := by
    intro n
    simpa only [phaseIndex_val_add] using hphase (phaseIndex hp n)
  have hnc : ∃ n m, phaseIndex hp n≠phaseIndex hp m := by
    obtain ⟨i,j,hij⟩ := hnonconstant
    exact ⟨i.val,j.val,by simpa only [phaseIndex_val] using hij⟩
  simpa only [Fintype.card_fin] using strict_hermite_periodic_word_realization
    hR hrho hx hxp hB hG (phaseIndex hp) hp hnat (phaseIndex_period hp) hnc

#print axioms finite_strict_hermite_witness
end
end BDRS.StrictHermite
