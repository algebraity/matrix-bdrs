import CompactDomain
import ExteriorImprovement

namespace BDRS.BalancedForce
open Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 0

lemma compact_minimum_compare {a Hbar Ycap : ℝ} {p : ScalarTriple}
    (ha1 : a<1) (hp : p∈compactDomain a Hbar Ycap)
    (hmin : IsMinOn (tripleObjective a) (compactDomain a Hbar Ycap) p)
    {H G : ℝ} (hnew : (H,G,secondLogit a H G)∈compactDomain a Hbar Ycap) :
    chartObjective a p.1 p.2.1≤chartObjective a H G := by
  have hh:=hmin hnew
  have he : tripleObjective a p=chartObjective a p.1 p.2.1 :=
    objective_eq_chart ha1 hp.2.2.2.2.2.2
  rw [he] at hh
  exact hh

lemma negative_minimum_Gpos {a Hbar : ℝ} {p : ScalarTriple}
    (ha : 0<a) (ha1 : a<1) (hp : p∈compactDomain a Hbar (capHeight a Hbar))
    (hmin : IsMinOn (tripleObjective a) (compactDomain a Hbar (capHeight a Hbar)) p)
    (hneg : tripleObjective a p<0) : 0<p.2.1 := by
  have hH:=negative_domain_Hpos ha1 hp hneg
  have hGH:=negative_domain_G_lt_H ha ha1 hp hneg
  have hf:=feasible_of_mean ha1 hp.2.2.2.2.2.2
  have hy:=second_gt_H ha ha1 hf hGH
  have hYeq:=second_of_mean ha1 hp.2.2.2.2.2.2
  have hcap : secondLogit a p.1 p.2.1<capHeight a Hbar := by
    rw [hYeq]
    exact negative_below_cap ha ha1 hp.1 hp.2.1 hp.2.2.1 hp.2.2.2.1 hp.2.2.2.2.1 hneg
  by_contra hbad
  have hG0 : p.2.1=0 :=by linarith [hp.2.2.1]
  have hyCont:=(second_G_derivative ha1 hf).continuousAt
  have hU : {g | Feasible a p.1 g ∧ g<p.1 ∧ p.1<secondLogit a p.1 g ∧
      secondLogit a p.1 g<capHeight a Hbar}∈𝓝 p.2.1 := by
    filter_upwards [feasible_G_nhds hf,Iio_mem_nhds hGH,
      hyCont.eventually (Ioi_mem_nhds hy),hyCont.eventually (Iio_mem_nhds hcap)] with g hgf hgh hgy hgc
    exact ⟨hgf,hgh,hgy,hgc⟩
  have hd : 2*stationary a p.1 p.2.1<0 := by
    have hh:=stationary_exterior_left ha ha1 hH hf (by rw [hG0])
    linarith
  obtain ⟨g,hg,hgprev,hdecrease⟩:=exists_right_improves (chartObjective_G_derivative ha1 hf) hd hU
  have hg0 : 0<g :=by linarith
  have hnew : (p.1,g,secondLogit a p.1 g)∈compactDomain a Hbar (capHeight a Hbar) :=
    ⟨hp.1,hp.2.1,hg0.le,hg.2.1.le,(lt_trans hg.2.1 hg.2.2.1).le,hg.2.2.2.le,
      (mixture_identity ha1 hg.1).symm⟩
  have hh:=compact_minimum_compare ha1 hp hmin hnew
  linarith

lemma negative_minimum_stationary {a Hbar : ℝ} {p : ScalarTriple}
    (ha : 0<a) (ha1 : a<1) (hp : p∈compactDomain a Hbar (capHeight a Hbar))
    (hmin : IsMinOn (tripleObjective a) (compactDomain a Hbar (capHeight a Hbar)) p)
    (hneg : tripleObjective a p<0) : stationary a p.1 p.2.1=0 := by
  have hG:=negative_minimum_Gpos ha ha1 hp hmin hneg
  have hGH:=negative_domain_G_lt_H ha ha1 hp hneg
  have hf:=feasible_of_mean ha1 hp.2.2.2.2.2.2
  have hy:=second_gt_H ha ha1 hf hGH
  have hYeq:=second_of_mean ha1 hp.2.2.2.2.2.2
  have hcap : secondLogit a p.1 p.2.1<capHeight a Hbar := by
    rw [hYeq]
    exact negative_below_cap ha ha1 hp.1 hp.2.1 hp.2.2.1 hp.2.2.2.1 hp.2.2.2.2.1 hneg
  have hyCont:=(second_G_derivative ha1 hf).continuousAt
  have hlocal : IsLocalMin (chartObjective a p.1) p.2.1 := by
    filter_upwards [feasible_G_nhds hf,Ioi_mem_nhds hG,Iio_mem_nhds hGH,
      hyCont.eventually (Ioi_mem_nhds hy),hyCont.eventually (Iio_mem_nhds hcap)] with g hgf hg0 hgh hgy hgc
    have hnew : (p.1,g,secondLogit a p.1 g)∈compactDomain a Hbar (capHeight a Hbar) :=
      ⟨hp.1,hp.2.1,hg0.le,hgh.le,(lt_trans hgh hgy).le,hgc.le,
        (mixture_identity ha1 hgf).symm⟩
    exact compact_minimum_compare ha1 hp hmin hnew
  have hh:=hlocal.hasDerivAt_eq_zero (chartObjective_G_derivative ha1 hf)
  linarith

theorem negative_compact_minimum_impossible {a Hbar : ℝ} {p : ScalarTriple}
    (ha : 0<a) (ha1 : a<1) (hp : p∈compactDomain a Hbar (capHeight a Hbar))
    (hmin : IsMinOn (tripleObjective a) (compactDomain a Hbar (capHeight a Hbar)) p)
    (hneg : tripleObjective a p<0) : False := by
  have hH:=negative_domain_Hpos ha1 hp hneg
  have hG:=negative_minimum_Gpos ha ha1 hp hmin hneg
  have hGH:=negative_domain_G_lt_H ha ha1 hp hneg
  have hf:=feasible_of_mean ha1 hp.2.2.2.2.2.2
  have hy:=second_gt_H ha ha1 hf hGH
  have hYeq:=second_of_mean ha1 hp.2.2.2.2.2.2
  have hcap : secondLogit a p.1 p.2.1<capHeight a Hbar := by
    rw [hYeq]
    exact negative_below_cap ha ha1 hp.1 hp.2.1 hp.2.2.1 hp.2.2.2.1 hp.2.2.2.2.1 hneg
  have hC:=negative_minimum_stationary ha ha1 hp hmin hneg
  have hd:=objective_H_positive_at_stationary ha ha1 hH hf hG hGH hC
  have hyCont:=(second_H_derivative ha1 hf).continuousAt
  have hdiff : ContinuousAt (fun h=>secondLogit a h p.2.1-h) p.1 :=
    hyCont.sub continuousAt_id
  have hU : {h | Feasible a h p.2.1 ∧ 0<h ∧ p.2.1<h ∧ h<secondLogit a h p.2.1 ∧
      secondLogit a h p.2.1<capHeight a Hbar}∈𝓝 p.1 := by
    filter_upwards [feasible_H_nhds hf,Ioi_mem_nhds hH,Ioi_mem_nhds hGH,
      hdiff.eventually (Ioi_mem_nhds (sub_pos.2 hy)),
      hyCont.eventually (Iio_mem_nhds hcap)] with h hfh hh0 hgh hhy hhc
    exact ⟨hfh,hh0,hgh,by linarith,hhc⟩
  obtain ⟨h,hh,hhprev,hdecrease⟩:=exists_left_improves (chartObjective_H_derivative ha ha1 hf) hd hU
  have hnew : (h,p.2.1,secondLogit a h p.2.1)∈compactDomain a Hbar (capHeight a Hbar) :=
    ⟨hh.2.1.le,le_trans hhprev.le hp.2.1,hp.2.2.1,hh.2.2.1.le,
      (lt_trans hh.2.2.1 hh.2.2.2.1).le,hh.2.2.2.2.le,(mixture_identity ha1 hh.1).symm⟩
  have hcompare:=compact_minimum_compare ha1 hp hmin hnew
  linarith

theorem chartObjective_nonneg {a H G : ℝ} (ha : 0<a) (ha1 : a<1) (hH : 0<H)
    (hf : Feasible a H G) : 0≤chartObjective a H G := by
  by_contra hbad
  obtain ⟨g,hgf,hg0,hgH,hneg⟩:=negative_ordered_chart ha ha1 hH hf (lt_of_not_ge hbad)
  have hy:=second_gt_H ha ha1 hgf hgH
  have hm:=(mixture_identity ha1 hgf).symm
  obtain ⟨p,hp,hmin,hnegp⟩:=exists_negative_compact_minimum ha ha1 hH hg0.le hgH.le
    (lt_trans hgH hy).le hm hneg
  exact negative_compact_minimum_impossible ha ha1 hp hmin hnegp

#print axioms negative_minimum_Gpos
#print axioms negative_minimum_stationary
#print axioms negative_compact_minimum_impossible
#print axioms chartObjective_nonneg
end
end BDRS.BalancedForce
