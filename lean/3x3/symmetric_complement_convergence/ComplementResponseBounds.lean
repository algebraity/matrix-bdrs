import ComplementResponse

namespace BDRS.SymmetricComplement
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 600000

def lowGap : ℝ := Real.log ((4:ℝ)/3)

lemma ordinary_ratio_normalize {a : ℝ} {z : Index → ℝ} (ha1 : a<1)
    (hz : ∀ j,0<z j) (anchor i j : Index) :
    ordinary a (fun h => z h/z anchor) i/ordinary a (fun h => z h/z anchor) j=
      ordinary a z i/ordinary a z j := by
  have hn (h : Index) : ordinary a (fun k => z k/z anchor) h=
      (1/z anchor)*ordinary a z h := by
    have hh := sinkhorn_homogeneous (c:=ones) (s:=1/z anchor)
      (ne_of_gt (div_pos (by norm_num : (0:ℝ)<1) (hz anchor)))
      (fun k => ne_of_gt (rowDen_pos (kernel_pos ha1) hz k))
      (fun k => ne_of_gt (colDen_pos (kernel_pos ha1) ones_pos hz k)) h
    simpa only [ordinary,div_eq_mul_inv,one_mul,mul_one,mul_comm] using hh
  rw [hn,hn]
  field_simp [ne_of_gt (hz anchor),ne_of_gt (ordinary_pos ha1 hz j)]

lemma ordinary_ratio_envelope_three {a : ℝ} {z : Index → ℝ} (ha0 : 0≤a)
    (ha1 : a<1) (hz : ∀ j,0<z j) {i j k : Index}
    (hij : i≠j) (hik : i≠k) (hjk : j≠k) (horder : z j≤z i) :
    ordinary a z i/ordinary a z j≤envelope (z i/z j) := by
  let w : Index → ℝ := fun h => z h/z j
  let R : ℝ := w i
  let t : ℝ := w k
  let s : ℝ := 1-a
  have hw : ∀ h,0<w h := fun h => div_pos (hz h) (hz j)
  have hwj : w j=1 := div_self (ne_of_gt (hz j))
  have hR : 1≤R := (le_div_iff₀ (hz j)).2 (by simpa using horder)
  have hs : 0≤s := by dsimp [s]; linarith
  have hs1 : s≤1 := by dsimp [s]; linarith
  have ht : 0<t := hw k
  have hmi : rowDen (kernel a) w i=s*R+1+t := by
    rw [rowDen_three a w hij hik hjk,hwj]
  have hmj : rowDen (kernel a) w j=R+s+t := by
    rw [rowDen_three a w hij.symm hjk hik,hwj]
    dsimp [s,R,t]
    ring
  have hmk : rowDen (kernel a) w k=R+1+s*t := by
    rw [rowDen_three a w hik.symm hjk.symm hij,hwj]
    dsimp [s,R,t]
    ring
  have hratio : ordinary a w i/ordinary a w j=
      1+(1-s)^2*(R-1)*(R+1+s*t)/pairDen s R t := by
    rw [ordinary_ratio_three ha1 hw hij hik hjk,hmi,hmj,hmk,hwj]
    dsimp [s,R,t,pairDen]
    ring
  have hh := pair_ratio_envelope hs hs1 hR ht
  rw [←hratio] at hh
  have hn := ordinary_ratio_normalize ha1 hz j i j
  change ordinary a w i/ordinary a w j=ordinary a z i/ordinary a z j at hn
  rw [hn] at hh
  exact hh

lemma third_exists {i j : Index} (hij : i≠j) : ∃ k : Index,i≠k ∧ j≠k := by
  fin_cases i <;> fin_cases j <;> simp_all <;> decide

lemma ordinary_ratio_envelope {a : ℝ} {z : Index → ℝ} (ha0 : 0≤a)
    (ha1 : a<1) (hz : ∀ j,0<z j) (i j : Index) (horder : z j≤z i) :
    ordinary a z i/ordinary a z j≤envelope (z i/z j) := by
  by_cases hij : i=j
  · subst j
    norm_num [ne_of_gt (hz i),ne_of_gt (ordinary_pos ha1 hz i),envelope]
  · obtain ⟨k,hik,hjk⟩ := third_exists hij
    exact ordinary_ratio_envelope_three ha0 ha1 hz hij hik hjk horder

lemma ordinary_low_ratio_three {a : ℝ} {z : Index → ℝ} (ha0 : 0≤a)
    (ha1 : a<1) (hz : ∀ j,0<z j) {i j k : Index}
    (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (hmax : z j≤z i) (hmin : z k≤z j) :
    ordinary a z j/ordinary a z k≤(4:ℝ)/3 := by
  let w : Index → ℝ := fun h => z h/z j
  let u : ℝ := w i-1
  let t : ℝ := w k
  let s : ℝ := 1-a
  have hw : ∀ h,0<w h := fun h => div_pos (hz h) (hz j)
  have hwj : w j=1 := div_self (ne_of_gt (hz j))
  have hwi : 1≤w i := (le_div_iff₀ (hz j)).2 (by simpa using hmax)
  have hu : 0≤u := by dsimp [u]; linarith
  have ht : 0<t := hw k
  have ht1 : t≤1 := (div_le_one (hz j)).2 hmin
  have hs : 0≤s := by dsimp [s]; linarith
  have hs1 : s≤1 := by dsimp [s]; linarith
  have hmi : rowDen (kernel a) w i=1+s+t+s*u := by
    rw [rowDen_three a w hij hik hjk,hwj]
    dsimp [s,u,t]
    ring
  have hmj : rowDen (kernel a) w j=1+s+t+u := by
    rw [rowDen_three a w hij.symm hjk hik,hwj]
    dsimp [s,u,t]
    ring
  have hmk : rowDen (kernel a) w k=2+s*t+u := by
    rw [rowDen_three a w hik.symm hjk.symm hij,hwj]
    dsimp [s,u,t]
    ring
  have hratio : ordinary a w j/ordinary a w k=
      1+(1-s)^2*(1-t)*(1+s+t+s*u)/lowDen s u t := by
    rw [ordinary_ratio_three ha1 hw hjk hij.symm hik.symm,hmi,hmj,hmk,hwj]
    dsimp [s,u,t,lowDen]
    ring
  have hD : 0<lowDen s u t := by
    unfold lowDen
    positivity
  have hcomp := lowDen_comparison hs hs1 hu ht.le ht1
  have hfrac : (1-s)^2*(1-t)*(1+s+t+s*u)/lowDen s u t≤(1:ℝ)/3 := by
    apply (div_le_iff₀ hD).2
    linarith
  have hh : ordinary a w j/ordinary a w k≤(4:ℝ)/3 := by
    rw [hratio]
    linarith
  have hn := ordinary_ratio_normalize ha1 hz j j k
  change ordinary a w j/ordinary a w k=ordinary a z j/ordinary a z k at hn
  rwa [hn] at hh

lemma ordinary_low_log_three {a : ℝ} {z : Index → ℝ} (ha0 : 0<a)
    (ha1 : a<1) (hz : ∀ j,0<z j) {i j k : Index}
    (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (hmax : z j≤z i) (hmin : z k≤z j) :
    |Real.log (ordinary a z j/ordinary a z k)|≤lowGap := by
  have hj := ordinary_pos ha1 hz j
  have hk := ordinary_pos ha1 hz k
  have hratio := div_pos hj hk
  have horder := (ordinary_le_iff ha0 ha1 hz k j).2 hmin
  have hone : 1≤ordinary a z j/ordinary a z k :=
    (le_div_iff₀ hk).2 (by simpa using horder)
  have hlog : 0≤Real.log (ordinary a z j/ordinary a z k) :=
    (Real.log_nonneg_iff hratio).2 hone
  rw [abs_of_nonneg hlog]
  exact (Real.log_le_log_iff hratio (by norm_num : (0:ℝ)<4/3)).2
    (ordinary_low_ratio_three ha0.le ha1 hz hij hik hjk hmax hmin)

/-- The lower gap of EVERY actual produced output; the caller chooses ANY
maximum label, so ties do not impose a special convention. -/
lemma produced_low_gap {a : ℝ} {z : Index → ℝ} (ha0 : 0<a)
    (ha1 : a<1) (hz : ∀ j,0<z j) {top i j : Index}
    (hti : top≠i) (htj : top≠j) (hij : i≠j)
    (hmaxi : ordinary a z i≤ordinary a z top)
    (hmaxj : ordinary a z j≤ordinary a z top) :
    |Real.log (ordinary a z i/ordinary a z j)|≤lowGap := by
  have hzi := (ordinary_le_iff ha0 ha1 hz i top).1 hmaxi
  have hzj := (ordinary_le_iff ha0 ha1 hz j top).1 hmaxj
  rcases le_total (z j) (z i) with hji|hij'
  · exact ordinary_low_log_three ha0 ha1 hz hti htj hij hzi hji
  · have hh := ordinary_low_log_three ha0 ha1 hz htj hti hij.symm hzj hij'
    have hsym : |Real.log (ordinary a z i/ordinary a z j)|=
        |Real.log (ordinary a z j/ordinary a z i)| := by
      rw [Real.log_div (ne_of_gt (ordinary_pos ha1 hz i)) (ne_of_gt (ordinary_pos ha1 hz j)),
        Real.log_div (ne_of_gt (ordinary_pos ha1 hz j)) (ne_of_gt (ordinary_pos ha1 hz i))]
      exact abs_sub_comm _ _
    rwa [hsym]

#print axioms ordinary_ratio_envelope
#print axioms produced_low_gap
end
end BDRS.SymmetricComplement
