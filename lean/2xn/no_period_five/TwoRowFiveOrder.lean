import TwoRowReciprocal
import FiveCycleOrder

namespace BDRS.TwoRow
open scoped BigOperators
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

lemma scalar_five_cycle_minmax {k c : J → ℝ} {rho a b u d e : ℝ}
    (hk : ∀ j, 0<k j) (hc : ∀ j, 0<c j) (hrho : 0<rho)
    (ha : 0<a) (hb : 0<b) (hu : 0<u) (hd : 0<d) (he : 0<e)
    (hminb : a≤b) (hminu : a≤u) (hmind : a≤d) (hmine : a≤e)
    (hmaxa : a≤d) (hmaxb : b≤d) (hmaxu : u≤d) (hmaxe : e≤d)
    (hr0 : b=scalarMap k c rho a e) (hr1 : u=scalarMap k c rho b a)
    (hr2 : d=scalarMap k c rho u b) (hr3 : e=scalarMap k c rho d u) (hr4 : a=scalarMap k c rho e d) :
    a=b ∧ a=u ∧ a=d ∧ a=e := by
  obtain ⟨s,hs,hfix,hbelow,habove⟩ := scalarMap_diagonal_squeeze hk hc hrho
  exact BDRS.FiveCycleOrder.five_cycle_minmax_constant (F:=scalarMap k c rho) hs ha hb hu hd he
    (fun _ _ _ hx hy hle => scalarMap_previous_antitone hk hc hrho hx hy hle)
    (fun _ _ _ hx hy hlt => scalarMap_previous_product_strict hk hc hrho hx hy hlt)
    hfix hbelow habove
    (fun _ _ hx hy hle => scalarMap_diagonal_monotone hk hc hrho hx hy hle)
    hminb hminu hmind hmine hmaxa hmaxb hmaxu hmaxe hr0 hr1 hr2 hr3 hr4

lemma scalar_five_cycle_min {k c : J → ℝ} {rho a b u d e : ℝ}
    (hk : ∀ j, 0<k j) (hc : ∀ j, 0<c j) (hrho : 0<rho)
    (ha : 0<a) (hb : 0<b) (hu : 0<u) (hd : 0<d) (he : 0<e)
    (hminb : a≤b) (hminu : a≤u) (hmind : a≤d) (hmine : a≤e)
    (hr0 : b=scalarMap k c rho a e) (hr1 : u=scalarMap k c rho b a)
    (hr2 : d=scalarMap k c rho u b) (hr3 : e=scalarMap k c rho d u) (hr4 : a=scalarMap k c rho e d) :
    a=b ∧ a=u ∧ a=d ∧ a=e := by
  obtain ⟨s,hs,hfix,hbelow,habove⟩ := scalarMap_diagonal_squeeze hk hc hrho
  by_cases has : a=s
  · have hba : b=a := by
      have h := scalarMap_previous_antitone hk hc hrho ha ha hmine
      rw [←hr0,has,hfix] at h
      linarith
    have hua : u=a := by rw [hr1,hba,has,hfix]
    have hda : d=a := by rw [hr2,hua,hba,has,hfix]
    have hea : e=a := by rw [hr3,hda,hua,has,hfix]
    exact ⟨hba.symm,hua.symm,hda.symm,hea.symm⟩
  have halt : a<s := by
    by_contra h
    have hsa : s<a := lt_of_le_of_ne (le_of_not_gt h) (Ne.symm has)
    have hh := scalarMap_previous_antitone hk hc hrho ha ha hmine
    rw [←hr0] at hh
    have ht := (habove a hsa).2
    linarith
  have hbs : b≤s := by
    have h := scalarMap_previous_antitone hk hc hrho ha ha hmine
    rw [←hr0] at h
    exact h.trans (hbelow a ha halt).2
  let v : Fin 5 → ℝ := ![a,b,u,d,e]
  obtain ⟨i,_,hmax⟩ := Finset.exists_max_image Finset.univ v Finset.univ_nonempty
  have h0 := hmax 0 (Finset.mem_univ _)
  have h1 := hmax 1 (Finset.mem_univ _)
  have h2 := hmax 2 (Finset.mem_univ _)
  have h3 := hmax 3 (Finset.mem_univ _)
  have h4 := hmax 4 (Finset.mem_univ _)
  fin_cases i
  all_goals norm_num [v] at h0 h1 h2 h3 h4
  · exact ⟨le_antisymm hminb h1,le_antisymm hminu h2,le_antisymm hmind h3,le_antisymm hmine h4⟩
  · have hTu : scalarMap k c rho b b≤u := by
      have h := scalarMap_previous_antitone hk hc hrho hb ha hminb
      rwa [←hr1] at h
    rcases hbs.eq_or_lt with hbs | hbs
    · have hus : u=s := by
        rw [hbs,hfix] at hTu
        linarith
      have hds : d=s := by rw [hr2,hbs,hus,hfix]
      have hes : e=s := by rw [hr3,hds,hus,hfix]
      have has' : a=s := by rw [hr4,hes,hds,hfix]
      exact False.elim (has has')
    · have ht := (hbelow b hb hbs).1
      exact False.elim (by linarith)
  · have hinv : ∀ x y : ℝ, 0<x → 0<y → x≤y → 1/y≤1/x := by
      intro x y hx hy hxy
      apply (div_le_div_iff₀ hy hx).2
      nlinarith
    have hnew := scalar_five_cycle_minmax (k:=fun j => 1/k j) (c:=c) (rho:=1/rho)
      (a:=1/u) (b:=1/d) (u:=1/e) (d:=1/a) (e:=1/b)
      (fun j => one_div_pos.2 (hk j)) hc (one_div_pos.2 hrho)
      (one_div_pos.2 hu) (one_div_pos.2 hd) (one_div_pos.2 he) (one_div_pos.2 ha) (one_div_pos.2 hb)
      (hinv d u hd hu h3) (hinv e u he hu h4) (hinv a u ha hu hminu) (hinv b u hb hu h1)
      (hinv a u ha hu hminu) (hinv a d ha hd hmind) (hinv a e ha he hmine) (hinv a b ha hb hminb)
      (by rw [scalarMap_reciprocal hk hc hrho hu hb,←hr2])
      (by rw [scalarMap_reciprocal hk hc hrho hd hu,←hr3])
      (by rw [scalarMap_reciprocal hk hc hrho he hd,←hr4])
      (by rw [scalarMap_reciprocal hk hc hrho ha he,←hr0])
      (by rw [scalarMap_reciprocal hk hc hrho hb ha,←hr1])
    have hud : u=d := by simpa only [one_div,inv_inj] using hnew.1
    have hue : u=e := by simpa only [one_div,inv_inj] using hnew.2.1
    have hua : u=a := by simpa only [one_div,inv_inj] using hnew.2.2.1
    have hub : u=b := by simpa only [one_div,inv_inj] using hnew.2.2.2
    exact ⟨hua.symm.trans hub,hua.symm,hua.symm.trans hud,hua.symm.trans hue⟩
  · exact scalar_five_cycle_minmax hk hc hrho ha hb hu hd he
      hminb hminu hmind hmine h0 h1 h2 h4 hr0 hr1 hr2 hr3 hr4
  · have hT : scalarMap k c rho e e≤a := by
      have h := scalarMap_previous_antitone hk hc hrho he hd h3
      rwa [←hr4] at h
    rcases lt_trichotomy e s with hes | hes | hes
    · have ht := (hbelow e he hes).1
      exact False.elim (by linarith)
    · rw [hes,hfix] at hT
      exact False.elim (by linarith)
    · have ht := (habove e hes).1
      exact False.elim (by linarith)

theorem scalar_five_cycle_constant {k c : J → ℝ} {rho a b u d e : ℝ}
    (hk : ∀ j, 0<k j) (hc : ∀ j, 0<c j) (hrho : 0<rho)
    (ha : 0<a) (hb : 0<b) (hu : 0<u) (hd : 0<d) (he : 0<e)
    (hr0 : b=scalarMap k c rho a e) (hr1 : u=scalarMap k c rho b a)
    (hr2 : d=scalarMap k c rho u b) (hr3 : e=scalarMap k c rho d u) (hr4 : a=scalarMap k c rho e d) :
    a=b ∧ a=u ∧ a=d ∧ a=e := by
  let v : Fin 5 → ℝ := ![a,b,u,d,e]
  obtain ⟨i,_,hmin⟩ := Finset.exists_min_image Finset.univ v Finset.univ_nonempty
  have h0 := hmin 0 (Finset.mem_univ _)
  have h1 := hmin 1 (Finset.mem_univ _)
  have h2 := hmin 2 (Finset.mem_univ _)
  have h3 := hmin 3 (Finset.mem_univ _)
  have h4 := hmin 4 (Finset.mem_univ _)
  fin_cases i
  all_goals norm_num [v] at h0 h1 h2 h3 h4
  · exact scalar_five_cycle_min hk hc hrho ha hb hu hd he h1 h2 h3 h4 hr0 hr1 hr2 hr3 hr4
  · have h := scalar_five_cycle_min hk hc hrho hb hu hd he ha h2 h3 h4 h0 hr1 hr2 hr3 hr4 hr0
    exact ⟨h.2.2.2.symm,h.2.2.2.symm.trans h.1,h.2.2.2.symm.trans h.2.1,h.2.2.2.symm.trans h.2.2.1⟩
  · have h := scalar_five_cycle_min hk hc hrho hu hd he ha hb h3 h4 h0 h1 hr2 hr3 hr4 hr0 hr1
    exact ⟨h.2.2.1.symm.trans h.2.2.2,h.2.2.1.symm,h.2.2.1.symm.trans h.1,h.2.2.1.symm.trans h.2.1⟩
  · have h := scalar_five_cycle_min hk hc hrho hd he ha hb hu h4 h0 h1 h2 hr3 hr4 hr0 hr1 hr2
    exact ⟨h.2.1.symm.trans h.2.2.1,h.2.1.symm.trans h.2.2.2,h.2.1.symm,h.2.1.symm.trans h.1⟩
  · have h := scalar_five_cycle_min hk hc hrho he ha hb hu hd h0 h1 h2 h3 hr4 hr0 hr1 hr2 hr3
    exact ⟨h.1.symm.trans h.2.1,h.1.symm.trans h.2.2.1,h.1.symm.trans h.2.2.2,h.1.symm⟩

#print axioms scalar_five_cycle_constant
end
end BDRS.TwoRow
