import ObjectiveCalculus
import Mathlib.Topology.Order.Compact

namespace BDRS.BalancedForce
noncomputable section
set_option maxHeartbeats 0

abbrev ScalarTriple := ℝ × ℝ × ℝ
def compactDomain (a Hbar Ycap : ℝ) : Set ScalarTriple :=
  {p | 0≤p.1 ∧ p.1≤Hbar ∧ 0≤p.2.1 ∧ p.2.1≤p.1 ∧ p.2.1≤p.2.2 ∧ p.2.2≤Ycap ∧
    logistic p.1=a*logistic p.2.1+(1-a)*logistic p.2.2}
def tripleObjective (a : ℝ) (p : ScalarTriple) : ℝ := objective a p.1 p.2.1 p.2.2
def coerciveConstant (a Hbar : ℝ) : ℝ := 2*J a Hbar+Hbar^2
def capHeight (a Hbar : ℝ) : ℝ := Hbar+coerciveConstant a Hbar+1

lemma compactDomain_closed (a Hbar Ycap : ℝ) : IsClosed (compactDomain a Hbar Ycap) := by
  have hH : Continuous (fun p : ScalarTriple=>p.1) :=continuous_fst
  have hG : Continuous (fun p : ScalarTriple=>p.2.1) :=continuous_snd.fst
  have hY : Continuous (fun p : ScalarTriple=>p.2.2) :=continuous_snd.snd
  exact (isClosed_le continuous_const hH).inter
    ((isClosed_le hH continuous_const).inter
      ((isClosed_le continuous_const hG).inter
        ((isClosed_le hG hH).inter
          ((isClosed_le hG hY).inter
            ((isClosed_le hY continuous_const).inter
              (isClosed_eq (logistic_continuous.comp hH)
                (((logistic_continuous.comp hG).const_mul a).add
                  ((logistic_continuous.comp hY).const_mul (1-a)))))))))

lemma compactDomain_compact (a Hbar Ycap : ℝ) : IsCompact (compactDomain a Hbar Ycap) := by
  have hb : IsCompact (Set.Icc (0:ℝ) Hbar ×ˢ (Set.Icc (0:ℝ) Hbar ×ˢ Set.Icc (0:ℝ) Ycap)) :=
    isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  apply hb.of_isClosed_subset (compactDomain_closed a Hbar Ycap)
  intro p hp
  exact ⟨⟨hp.1,hp.2.1⟩,⟨⟨hp.2.2.1,le_trans hp.2.2.2.1 hp.2.1⟩,
    ⟨le_trans hp.2.2.1 hp.2.2.2.2.1,hp.2.2.2.2.2.1⟩⟩⟩

lemma tripleObjective_continuous {a : ℝ} (ha : 0<a) (ha1 : a<1) :
    Continuous (tripleObjective a) := by
  have hH : Continuous (fun p : ScalarTriple=>p.1) :=continuous_fst
  have hG : Continuous (fun p : ScalarTriple=>p.2.1) :=continuous_snd.fst
  have hY : Continuous (fun p : ScalarTriple=>p.2.2) :=continuous_snd.snd
  exact (((((hY.sub hG).pow 2).add ((hG.const_mul 2).mul hH)).sub (hH.pow 2)).sub
    (((J_continuous ha ha1).comp hH).const_mul 2))

lemma coerciveConstant_nonneg {a Hbar : ℝ} (ha : 0<a) (ha1 : a<1) (hH : 0≤Hbar) :
    0≤coerciveConstant a Hbar := by
  unfold coerciveConstant
  nlinarith [J_nonneg ha ha1 hH,sq_nonneg Hbar]

lemma negative_below_cap {a Hbar H G Y : ℝ} (ha : 0<a) (ha1 : a<1)
    (hH0 : 0≤H) (hHH : H≤Hbar) (hG0 : 0≤G) (hGH : G≤H) (hGY : G≤Y)
    (hneg : objective a H G Y<0) : Y<capHeight a Hbar := by
  have hHbar : 0≤Hbar :=le_trans hH0 hHH
  have hJ:=J_monotone_nonneg ha ha1 hH0 hHbar hHH
  have hHs : H^2≤Hbar^2 :=by
    have hh:=mul_nonneg (sub_nonneg.2 hHH) (show 0≤Hbar+H by linarith)
    nlinarith
  have hK:=coerciveConstant_nonneg ha ha1 hHbar
  have hdiff : (Y-G)^2<coerciveConstant a Hbar := by
    unfold objective at hneg
    unfold coerciveConstant
    nlinarith [mul_nonneg hG0 hH0]
  have hsmall : Y-G<coerciveConstant a Hbar+1 := by
    by_contra hbad
    have hlarge : coerciveConstant a Hbar+1≤Y-G :=le_of_not_gt hbad
    have hh:=mul_nonneg
      (show 0≤Y-G-(coerciveConstant a Hbar+1) by linarith)
      (show 0≤Y-G+(coerciveConstant a Hbar+1) by linarith)
    nlinarith
  unfold capHeight
  linarith

lemma negative_domain_Hpos {a Hbar Ycap : ℝ} {p : ScalarTriple}
    (ha1 : a<1) (hp : p∈compactDomain a Hbar Ycap) (hneg : tripleObjective a p<0) : 0<p.1 := by
  by_contra hbad
  have hH : p.1=0 :=by linarith [hp.1]
  have hG : p.2.1=0 :=by linarith [hp.2.2.1,hp.2.2.2.1]
  have hY:=second_of_mean ha1 hp.2.2.2.2.2.2
  rw [hH,hG,second_self ha1] at hY
  unfold tripleObjective objective at hneg
  rw [hH,hG,←hY,J_zero] at hneg
  norm_num at hneg

lemma negative_domain_G_lt_H {a Hbar Ycap : ℝ} {p : ScalarTriple}
    (ha : 0<a) (ha1 : a<1) (hp : p∈compactDomain a Hbar Ycap)
    (hneg : tripleObjective a p<0) : p.2.1<p.1 := by
  have hH:=negative_domain_Hpos ha1 hp hneg
  by_contra hbad
  have hGH : p.2.1=p.1 :=by linarith [hp.2.2.2.1]
  have hY:=second_of_mean ha1 hp.2.2.2.2.2.2
  rw [hGH,second_self ha1] at hY
  have hupper:=J_strict_upper ha ha1 hH
  unfold tripleObjective objective at hneg
  rw [hGH,←hY] at hneg
  nlinarith

theorem exists_negative_compact_minimum {a H G Y : ℝ} (ha : 0<a) (ha1 : a<1)
    (hH : 0<H) (hG : 0≤G) (hGH : G≤H) (hGY : G≤Y)
    (hm : logistic H=a*logistic G+(1-a)*logistic Y) (hneg : objective a H G Y<0) :
    ∃ p∈compactDomain a H (capHeight a H),
      IsMinOn (tripleObjective a) (compactDomain a H (capHeight a H)) p ∧ tripleObjective a p<0 := by
  have hcap:=negative_below_cap ha ha1 hH.le le_rfl hG hGH hGY hneg
  have hmem : (H,G,Y)∈compactDomain a H (capHeight a H) :=
    ⟨hH.le,le_rfl,hG,hGH,hGY,hcap.le,hm⟩
  obtain ⟨p,hp,hmin⟩:=(compactDomain_compact a H (capHeight a H)).exists_isMinOn
    ⟨(H,G,Y),hmem⟩ (tripleObjective_continuous ha ha1).continuousOn
  refine ⟨p,hp,hmin,?_⟩
  exact lt_of_le_of_lt (hmin hmem) hneg

#print axioms compactDomain_compact
#print axioms negative_below_cap
#print axioms exists_negative_compact_minimum
end
end BDRS.BalancedForce
