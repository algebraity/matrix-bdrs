import ComplementParameters
import Mathlib.Data.Finset.Max

namespace BDRS.SymmetricComplement
noncomputable section
set_option maxHeartbeats 500000

def adjacentSmallPair (x : ℕ → Index → ℝ) (c : ℝ) (n : ℕ) : Prop :=
  ∃ i j : Index,i≠j ∧ |x n i-x n j|≤c ∧ |x (n+1) i-x (n+1) j|≤c

lemma two_other_labels (top : Index) :
    ∃ i j : Index,i≠j ∧ i≠top ∧ j≠top := by
  fin_cases top
  · exact ⟨1,2,by decide,by decide,by decide⟩
  · exact ⟨0,2,by decide,by decide,by decide⟩
  · exact ⟨0,1,by decide,by decide,by decide⟩

lemma three_label_remaining {i j k l : Index} (hij : i≠j) (hik : i≠k)
    (hjk : j≠k) (hlj : l≠j) (hlk : l≠k) : l=i := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;> simp_all

/-- The five-state argument uses only actual lower-pair bounds and strict
sign-forward laws. Tied maxima require no fixed tie convention. -/
theorem five_labels_small_pair (x : ℕ → Index → ℝ) {c : ℝ} (hc : 0≤c)
    (hlow : ∀ n : ℕ,n≤4 → ∀ top : Index,(∀ k,x n k≤x n top) →
      ∀ i j : Index,i≠top → j≠top → i≠j → |x n i-x n j|≤c)
    (hneg : ∀ n : ℕ,n≤2 → ∀ i j : Index,i≠j →
      2*(x (n+1) i-x (n+1) j)-(x n i-x n j)<0 →
        x (n+2) i-x (n+2) j<0)
    (hpos : ∀ n : ℕ,n≤2 → ∀ i j : Index,i≠j →
      0<2*(x (n+1) i-x (n+1) j)-(x n i-x n j) →
        0<x (n+2) i-x (n+2) j) :
    ∃ n : ℕ,n≤3 ∧ adjacentSmallPair x c n := by
  classical
  have hmax (n : ℕ) : ∃ top : Index,∀ k,x n k≤x n top := by
    obtain ⟨top,_,htop⟩ := Finset.exists_max_image Finset.univ (x n) Finset.univ_nonempty
    exact ⟨top,fun k => htop k (Finset.mem_univ k)⟩
  choose top htop using hmax
  by_contra h
  have hnone (n : ℕ) (hn : n≤3) : ¬adjacentSmallPair x c n :=
    fun hp => h ⟨n,hn,hp⟩
  have hne (n : ℕ) (hn : n≤3) : top n≠top (n+1) := by
    intro he
    obtain ⟨i,j,hij,hi,hj⟩ := two_other_labels (top n)
    have hfirst := hlow n (by omega) (top n) (htop n) i j hi hj hij
    have hmaxnext : ∀ k,x (n+1) k≤x (n+1) (top n) := by
      simpa only [he] using htop (n+1)
    have hsecond := hlow (n+1) (by omega) (top n) hmaxnext i j hi hj hij
    exact hnone n hn ⟨i,j,hij,hfirst,hsecond⟩
  have hskip (n : ℕ) (hn : n≤2) : top n≠top (n+2) := by
    intro he
    let A := top n
    let B := top (n+1)
    have hAB : A≠B := hne n (by omega)
    have h0 : x n B≤x n A := htop n B
    have h1 : x (n+1) A≤x (n+1) B := htop (n+1) A
    have h2 : x (n+2) B≤x (n+2) A := by
      dsimp [A]
      rw [he]
      exact htop (n+2) B
    have hbare : 0≤2*(x (n+1) A-x (n+1) B)-(x n A-x n B) := by
      by_contra hb
      have hh := hneg n hn A B hAB (lt_of_not_ge hb)
      linarith
    have hz0 : x n A-x n B=0 := by linarith
    have hz1 : x (n+1) A-x (n+1) B=0 := by linarith
    apply hnone n (by omega)
    exact ⟨A,B,hAB,by simpa only [hz0,abs_zero] using hc,
      by simpa only [hz1,abs_zero] using hc⟩
  have h01 : top 0≠top 1 := hne 0 (by omega)
  have h02 : top 0≠top 2 := hskip 0 (by omega)
  have h12 : top 1≠top 2 := hne 1 (by omega)
  have h30 : top 3=top 0 := three_label_remaining h01 h02 h12
    (hskip 1 (by omega)).symm (hne 2 (by omega)).symm
  have h41 : top 4=top 1 := three_label_remaining h01.symm h12 h02
    (by simpa only [h30] using (hne 3 (by omega)).symm)
    (hskip 2 (by omega)).symm
  let A := top 0
  let B := top 1
  have hAB : A≠B := h01
  have h0 : x 0 B≤x 0 A := htop 0 B
  have h1 : x 1 A≤x 1 B := htop 1 A
  have hbare : 2*(x 1 A-x 1 B)-(x 0 A-x 0 B)<0 := by
    by_contra hb
    have hge := le_of_not_gt hb
    have hz0 : x 0 A-x 0 B=0 := by linarith
    have hz1 : x 1 A-x 1 B=0 := by linarith
    apply hnone 0 (by omega)
    exact ⟨A,B,hAB,by simpa only [hz0,abs_zero] using hc,
      by simpa only [hz1,abs_zero] using hc⟩
  have hd2 : x 2 A-x 2 B<0 := by
    simpa using hneg 0 (by omega) A B hAB hbare
  have h3 : x 3 B≤x 3 A := by
    dsimp [A]
    rw [←h30]
    exact htop 3 B
  have h4 : x 4 A≤x 4 B := by
    dsimp [B]
    rw [←h41]
    exact htop 4 A
  have hb2 : 0<2*(x 3 A-x 3 B)-(x 2 A-x 2 B) := by linarith
  have hd4 : 0<x 4 A-x 4 B := by
    simpa using hpos 2 (by omega) A B hAB hb2
  linarith

#print axioms three_label_remaining
#print axioms five_labels_small_pair
end
end BDRS.SymmetricComplement
