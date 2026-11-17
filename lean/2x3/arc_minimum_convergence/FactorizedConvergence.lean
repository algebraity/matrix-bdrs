import DampedPullback

namespace BDRS.ArcMinimum
open Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 0

/-- The two-image effective input retains the complete given history. -/
theorem factorized_history_converges {sigma mu : ℝ → ℝ} {E : ℝ → ℝ → ℝ}
    {b s : ℝ} {q : ℕ → ℝ}
    (hb0 : 0<b) (hb1 : b<1) (hmu : Continuous mu)
    (hmu0 : ∀ t,0≤mu t) (hmub : ∀ t,mu t≤b)
    (hsigma : ∀ t,HasDerivAt sigma (mu t) t) (hfix : sigma s=s)
    (hE : ∀ x y,∃ theta : ℝ,0≤theta ∧ theta≤1 ∧ E x y=x+theta*(x-y))
    (hrec : ∀ n,q (n+2)=sigma (E (q (n+1)) (q n))) :
    Tendsto q atTop (𝓝 s) := by
  let a : ℕ → ℝ:=fun n=>E (q (n+1)) (q n)
  have ha : ∀ n,sigma (a n)=q (n+2) := fun n=>(hrec n).symm
  choose theta htheta0 htheta1 hthetaE using
    (fun n : ℕ=>hE (q (n+3)) (q (n+2)))
  have har : ∀ n,a (n+2)=sigma (a (n+1))+
      theta n*(sigma (a (n+1))-sigma (a n)) := by
    intro n
    rw [ha (n+1),ha n]
    simpa only [a,Nat.add_assoc] using hthetaE n
  have ht:=converges_from_derivatives hb0 hb1 hmu hmu0 hmub hsigma hfix
    (fun n=>⟨htheta0 n,htheta1 n⟩) har
  apply (tendsto_add_atTop_iff_nat 3).1
  simpa only [ha,Nat.add_assoc] using ht

#print axioms factorized_history_converges
end
end BDRS.ArcMinimum
