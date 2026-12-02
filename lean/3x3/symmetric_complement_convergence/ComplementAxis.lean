import ComplementAxisScalar
import ComplementSynchronization
import ComplementFiveLabels
import UniformAbsorber
import PhysicalPairSmooth

namespace BDRS.SymmetricComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 800000

lemma ordinary_axis_ratio {a : ℝ} {z : Index → ℝ} (ha1 : a<1)
    (hz : ∀ j,0<z j) {i j k : Index}
    (hij : i≠j) (hik : i≠k) (hjk : j≠k) (hcommon : z i=z j) :
    ordinary a z k/ordinary a z i=
      (axisA a+axisB a*(z k/z i))/(axisD a+axisE a*(z k/z i)) := by
  let w : Index → ℝ := fun h => z h/z i
  let h : ℝ := w k
  let s : ℝ := 1-a
  have hs : 0<s := by dsimp [s]; linarith
  have hs' : 0<1-a := by linarith
  have hw : ∀ l,0<w l := fun l => div_pos (hz l) (hz i)
  have hwi : w i=1 := div_self (ne_of_gt (hz i))
  have hwj : w j=1 := by dsimp [w]; rw [←hcommon]; exact div_self (ne_of_gt (hz i))
  have hmi : rowDen (kernel a) w i=s+1+h := by
    rw [rowDen_three a w hij hik hjk,hwi,hwj]
    dsimp [s,h]
    ring
  have hmj : rowDen (kernel a) w j=s+1+h := by
    rw [rowDen_three a w hij.symm hjk hik,hwi,hwj]
    dsimp [s,h]
    ring
  have hmk : rowDen (kernel a) w k=2+s*h := by
    rw [rowDen_three a w hik.symm hjk.symm hij,hwi,hwj]
    dsimp [s,h]
    ring
  have hpos : 0<h := hw k
  have hden : (1-a)*(s+1+h)*(s+1+h)+(2+s*h)*(s+1+h)+(2+s*h)*(s+1+h)≠0 := by
    apply ne_of_gt
    positivity
  have hMobden : axisD a+axisE a*h≠0 := by
    apply ne_of_gt
    dsimp [axisD,axisE]
    positivity
  have hratio : ordinary a w k/ordinary a w i=
      (axisA a+axisB a*h)/(axisD a+axisE a*h) := by
    rw [ordinary_ratio_three ha1 hw hik.symm hjk.symm hij,hmi,hmj,hmk,hwi]
    change 1+a^2*(h-1)*(s+1+h)/
      ((1-a)*(s+1+h)*(s+1+h)+(2+s*h)*(s+1+h)+(2+s*h)*(s+1+h))=_
    dsimp [axisA,axisB,axisD,axisE,s] at hden hMobden ⊢
    field_simp [hden,hMobden]
    ring
  have hn := ordinary_ratio_normalize ha1 hz i k i
  change ordinary a w k/ordinary a w i=ordinary a z k/ordinary a z i at hn
  rw [hn] at hratio
  exact hratio

lemma ordinary_axis_logGap {a : ℝ} {z : Index → ℝ} (ha1 : a<1)
    (hz : ∀ j,0<z j) {i j k : Index}
    (hij : i≠j) (hik : i≠k) (hjk : j≠k) (hcommon : z i=z j) :
    logGap (ordinary a z) k i=axisSigma a (logGap z k i) := by
  unfold logGap axisSigma mobiusSigma
  rw [Real.exp_log (div_pos (hz k) (hz i)),ordinary_axis_ratio ha1 hz hij hik hjk hcommon]

lemma anchoredLog_difference {q : Index → ℝ} (hq : ∀ j,0<q j) (i j : Index) :
    ((anchoredLog 0 q : Index → ℝ) i)-((anchoredLog 0 q : Index → ℝ) j)=logGap q i j := by
  change Real.log (q i/q 0)-Real.log (q j/q 0)=Real.log (q i/q j)
  rw [Real.log_div (ne_of_gt (hq i)) (ne_of_gt (hq 0)),
    Real.log_div (ne_of_gt (hq j)) (ne_of_gt (hq 0)),
    Real.log_div (ne_of_gt (hq i)) (ne_of_gt (hq j))]
  ring

lemma three_label_cases {i j k : Index} (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (l : Index) : l=i ∨ l=j ∨ l=k := by
  by_cases hi : l=i
  · exact Or.inl hi
  by_cases hj : l=j
  · exact Or.inr (Or.inl hj)
  exact Or.inr (Or.inr (three_label_remaining hik.symm hjk.symm hij hi hj))

/-- Every EXACT two-class axis pair is attracted to the SAME actual fixed
pair. Its scalar recurrence and every scalar convergence hypothesis are derived. -/
theorem exact_axis_attracted {a : ℝ} (ha0 : 0<a) (ha1 : a<1)
    (p : PairState Index 0) {i j : Index} (hij : i≠j)
    (hcur : (p.1:Index → ℝ) i=(p.1:Index → ℝ) j)
    (hprev : (p.2:Index → ℝ) i=(p.2:Index → ℝ) j) :
    Tendsto (fun n => (logPairMap (kernel a) ones ones 0)^[n] p) atTop (𝓝 0) := by
  obtain ⟨Q,hQ,hrec,hseed⟩ := every_pair_has_positive_history 0 (kernel_pos ha1)
    ones_pos ones_pos p
  have hout (n : ℕ) : ordinary a (extrap Q n)=Q (n+2) := funext (hrec n)
  have hcAnchor : anchoredLog 0 (Q 1)=p.1 := congrArg Prod.fst hseed
  have hpAnchor : anchoredLog 0 (Q 0)=p.2 := congrArg Prod.snd hseed
  have heq0 : Q 0 i=Q 0 j := by
    apply (logGap_zero_iff (hQ 0) i j).1
    rw [←anchoredLog_difference (hQ 0),hpAnchor]
    exact sub_eq_zero.2 hprev
  have heq1 : Q 1 i=Q 1 j := by
    apply (logGap_zero_iff (hQ 1) i j).1
    rw [←anchoredLog_difference (hQ 1),hcAnchor]
    exact sub_eq_zero.2 hcur
  have heqPair : ∀ n,Q n i=Q n j ∧ Q (n+1) i=Q (n+1) j := by
    intro n
    induction n with
    | zero => exact ⟨heq0,heq1⟩
    | succ n ih =>
      refine ⟨ih.2,?_⟩
      have hb : extrap Q n i=extrap Q n j := by
        change (Q (n+1) i)^2/Q n i=(Q (n+1) j)^2/Q n j
        rw [ih.1,ih.2]
      have hh := ordinary_eq_of_eq (a:=a) hb
      rw [hout n] at hh
      exact hh
  have heq (n : ℕ) : Q n i=Q n j := (heqPair n).1
  obtain ⟨k,hik,hjk⟩ := third_exists hij
  let t : ℕ → ℝ := fun n => logGap (Q n) k i
  have htRec : ∀ n,t (n+2)=axisSigma a (2*t (n+1)-t n) := by
    intro n
    have hb : extrap Q n i=extrap Q n j := by
      change (Q (n+1) i)^2/Q n i=(Q (n+1) j)^2/Q n j
      rw [heq n,heq (n+1)]
    change logGap (Q (n+2)) k i=axisSigma a (2*logGap (Q (n+1)) k i-logGap (Q n) k i)
    rw [←hout n,ordinary_axis_logGap ha1 (extrap_pos hQ n) hij hik hjk hb,logGap_extrap hQ]
  have ht : Tendsto t atTop (𝓝 0) := axis_scalar_orbit_converges ha0 ha1 htRec
  have hcoeff (n : ℕ) (l : Index) :
      logGap (Q n) l i=(if l=k then (1:ℝ) else 0)*t n := by
    rcases three_label_cases hij hik hjk l with hl|hl|hl
    · subst l
      have hz := (logGap_zero_iff (hQ n) i i).2 rfl
      rw [hz,if_neg hik]
      ring
    · subst l
      have hz := (logGap_zero_iff (hQ n) j i).2 (heq n).symm
      rw [hz,if_neg hjk]
      ring
    · subst l
      simp [t]
  have heval (n : ℕ) (l : Index) : (anchoredLog 0 (Q n):Index → ℝ) l=
      (if l=k then (1:ℝ) else 0)*t n-(if (0:Index)=k then (1:ℝ) else 0)*t n := by
    have hl := anchoredLog_difference (hQ n) l i
    have h0 := anchoredLog_difference (hQ n) 0 i
    have hanchor : (anchoredLog 0 (Q n):Index → ℝ) 0=0 := (anchoredLog 0 (Q n)).property
    rw [hcoeff n l] at hl
    rw [hcoeff n 0,hanchor] at h0
    linarith
  have hlogs : Tendsto (fun n => anchoredLog 0 (Q n)) atTop (𝓝 0) := by
    apply tendsto_subtype_rng.2
    apply tendsto_pi_nhds.2
    intro l
    have hh := (ht.const_mul (if l=k then (1:ℝ) else 0)).sub
      (ht.const_mul (if (0:Index)=k then (1:ℝ) else 0))
    have hh' : Tendsto (fun n => (if l=k then (1:ℝ) else 0)*t n-
        (if (0:Index)=k then (1:ℝ) else 0)*t n) atTop (𝓝 0) := by simpa using hh
    exact hh'.congr' (Eventually.of_forall (fun n => (heval n l).symm))
  have hpair := (hlogs.comp (tendsto_add_atTop_nat 1)).prodMk_nhds hlogs
  have hiter (n : ℕ) : (logPairMap (kernel a) ones ones 0)^[n] p=
      (anchoredLog 0 (Q (n+1)),anchoredLog 0 (Q n)) := by
    rw [←hseed]
    exact logPairMap_iterate_history 0 (kernel_pos ha1) ones_pos ones_pos hQ hrec n
  exact hpair.congr' (Eventually.of_forall (fun n => (hiter n).symm))

#print axioms ordinary_axis_logGap
#print axioms exact_axis_attracted
end
end BDRS.SymmetricComplement
