import A34Const

/-! # Soundness of the step evaluator `stepEnc` for the true BDRS step -/

namespace BDRS.A34
noncomputable section
open Iv
attribute [local irreducible] U

section
variable {z : E4} {d w : Fin 3 → Dl} {df wf : Fin 3 → E4 → ℝ}

lemma dmem_leak {a : Dl} {f : E4 → ℝ} (ha : DMem a f z) :
    DMem (Dl.leak a) (fun x => leakR (f x)) z :=
  dmem_exp (dmem_sub ha (dmem_const mem_L z))

lemma dmem_eta (hd : ∀ l, DMem (d l) (df l) z) (j : Fin 3) :
    DMem (Dl.eta d j) (fun x => etaR (fun l => df l x) j) z :=
  dmem_add (dmem_leak (dmem_sub (hd _) (hd _))) (dmem_leak (dmem_sub (hd _) (hd _)))

lemma dmem_one' : DMem Dl.one' (fun _ => (1 : ℝ)) z := dmem_const mem_one z

lemma dmem_G (hd : ∀ l, DMem (d l) (df l) z) (hw : ∀ l, DMem (w l) (wf l) z) (j : Fin 3) :
    DMem (Dl.G d w j) (fun x => GR (fun l => df l x) (fun l => wf l x) j) z := by
  have h1 := dmem_eta hd j
  have h2 := dmem_eta (fun l => dmem_sub (hd l) (hw l)) j
  exact dmem_div (dmem_add dmem_one' h2) (dmem_mul (dmem_add dmem_one' h1) (dmem_add dmem_one' h1))

lemma dmem_ex1 (m : Fin 3) (hd : ∀ l, DMem (d l) (df l) z) (hdm : df m = fun _ => 0) (l : Fin 3) :
    DMem (Dl.ex1 m d l) (fun x => Real.exp (df l x)) z := by
  unfold Dl.ex1
  split_ifs with h
  · subst h; rw [hdm]; simpa using (dmem_one' (z := z))
  · exact dmem_exp (hd l)

lemma dmem_ewn1 (m : Fin 3) (hw : ∀ l, DMem (w l) (wf l) z) (hwm : wf m = fun _ => 0) (l : Fin 3) :
    DMem (Dl.ewn1 m w l) (fun x => 1 / Real.exp (wf l x)) z := by
  unfold Dl.ewn1
  split_ifs with h
  · subst h; rw [hwm]; simpa using (dmem_one' (z := z))
  · exact dmem_div dmem_one' (dmem_exp (hw l))

variable (m : Fin 3) (hd : ∀ l, DMem (d l) (df l) z) (hw : ∀ l, DMem (w l) (wf l) z)
  (hdm : df m = fun _ => 0) (hwm : wf m = fun _ => 0)
include hd hw hdm hwm

lemma dmem_Z : DMem (Dl.Z m d) (fun x => ZR (fun l => df l x)) z :=
  dmem_add (dmem_add (dmem_ex1 m hd hdm 0) (dmem_ex1 m hd hdm 1)) (dmem_ex1 m hd hdm 2)

lemma dmem_B : DMem (Dl.B m d w) (fun x => BR (fun l => df l x) (fun l => wf l x)) z :=
  dmem_add (dmem_add (dmem_mul (dmem_ex1 m hd hdm 0) (dmem_ewn1 m hw hwm 0))
    (dmem_mul (dmem_ex1 m hd hdm 1) (dmem_ewn1 m hw hwm 1)))
    (dmem_mul (dmem_ex1 m hd hdm 2) (dmem_ewn1 m hw hwm 2))

lemma dmem_P (i : Fin 3) : DMem (Dl.P m d w i) (fun x => PR (fun l => df l x) (fun l => wf l x) i) z := by
  have hZ := dmem_Z m hd hw hdm hwm
  exact dmem_div (dmem_mul (dmem_mul (dmem_ex1 m hd hdm i) (dmem_ex1 m hw hwm i))
    (dmem_B m hd hw hdm hwm)) (dmem_mul hZ hZ)

omit hdm hwm in
lemma dmem_Ei (i j : Fin 3) :
    DMem (Dl.Ei d w i j) (fun x => ER (fun l => df l x) (fun l => wf l x) i j) z :=
  dmem_leak (dmem_add (dmem_sub (hd i) (hd j)) (dmem_sub (hw i) (hw j)))

omit hdm hwm in
lemma dmem_leakTerms (i : Fin 3) : DMem (Dl.leakTerms d w i)
    (fun x => cR (oAi i).castSucc / rR i * (ER (fun l => df l x) (fun l => wf l x) i (oAi i) *
        GR (fun l => df l x) (fun l => wf l x) (oAi i)) +
      cR (oBi i).castSucc / rR i * (ER (fun l => df l x) (fun l => wf l x) i (oBi i) *
        GR (fun l => df l x) (fun l => wf l x) (oBi i))) z :=
  dmem_add (dmem_smul (mem_cr _ _) (dmem_mul (dmem_Ei hd hw _ _) (dmem_G hd hw _)))
    (dmem_smul (mem_cr _ _) (dmem_mul (dmem_Ei hd hw _ _) (dmem_G hd hw _)))

lemma dmem_Phi (i : Fin 3) :
    DMem (Dl.Phi m d w i) (fun x => PhiR (fun l => df l x) (fun l => wf l x) i) z :=
  dmem_add (dmem_add (dmem_smul (mem_cr i i) (dmem_G hd hw i))
    (dmem_smul (mem_hr i) (dmem_P m hd hw hdm hwm i))) (dmem_leakTerms hd hw i)

lemma dmem_accel (i : Fin 3) : DMem (Dl.accel m d w i)
    (fun x => -Real.log (1 - (1 - PhiR (fun l => df l x) (fun l => wf l x) i))) z :=
  dmem_neglog (dmem_sub dmem_one' (dmem_Phi m hd hw hdm hwm i))
end

def Enc.get (e : Enc) : Fin 4 → Dl := fun k => match k with
  | 0 => e.y0 | 1 => e.y1 | 2 => e.v0 | 3 => e.v1

/-- `e` encloses the four functions `f` (values and partials) at `z`. -/
def EncMem (e : Enc) (f : Fin 4 → E4 → ℝ) (z : E4) : Prop := ∀ k, DMem (e.get k) (f k) z

lemma dmem_rel (m : Fin 3) {x0 x1 : Dl} {f0 f1 : E4 → ℝ} {z : E4}
    (h0 : DMem x0 f0 z) (h1 : DMem x1 f1 z) (l : Fin 3) :
    DMem (Dl.rel m x0 x1 l) (fun x => ![f0 x, f1 x, 0] l - ![f0 x, f1 x, 0] m) z := by
  have hz : DMem (Dl.const Iv.zero) (fun _ => (0 : ℝ)) z := dmem_const mem_zero z
  fin_cases m <;> fin_cases l <;> simp [Dl.rel] <;>
    first
    | exact hz
    | exact dmem_sub h0 h1
    | exact dmem_sub h1 h0
    | simpa using h0
    | simpa using h1
    | simpa using dmem_neg h0
    | simpa using dmem_neg h1
    | simpa using dmem_sub h0 hz
    | simpa using dmem_sub hz h0
    | simpa using dmem_sub h1 hz
    | simpa using dmem_sub hz h1

theorem stepEnc_sound (m : Fin 3) {e : Enc} {f : Fin 4 → E4 → ℝ} {z : E4} (he : EncMem e f z) :
    EncMem (stepEnc m e) (fun k x => stepR (fun j => f j x) k) z := by
  have hy0 := he 0
  have hy1 := he 1
  have hv0 := he 2
  have hv1 := he 3
  set df : Fin 3 → E4 → ℝ := fun l x => ![f 0 x, f 1 x, 0] l - ![f 0 x, f 1 x, 0] m
  set wf : Fin 3 → E4 → ℝ := fun l x => ![f 2 x, f 3 x, 0] l - ![f 2 x, f 3 x, 0] m
  have hd : ∀ l, DMem (Dl.rel m e.y0 e.y1 l) (df l) z := dmem_rel m hy0 hy1
  have hw : ∀ l, DMem (Dl.rel m e.v0 e.v1 l) (wf l) z := dmem_rel m hv0 hv1
  have hdm : df m = fun _ => 0 := by funext x; simp [df]
  have hwm : wf m = fun _ => 0 := by funext x; simp [wf]
  have hA := fun i => dmem_accel m hd hw hdm hwm i
  have hfun : ∀ x, (fun l => df l x) = (fun l => xOf (fun j => f j x) l - xOf (fun j => f j x) m) := by
    intro x; funext l; simp [df, xOf]
  have hfunw : ∀ x, (fun l => wf l x) = (fun l => vOf (fun j => f j x) l - vOf (fun j => f j x) m) := by
    intro x; funext l; simp [wf, vOf]
  have hacc : ∀ i, (fun x => -Real.log (1 - (1 - PhiR (fun l => df l x) (fun l => wf l x) i))) =
      fun x => AccS (fun j => f j x) m i := by
    intro i; funext x; simp only [AccS, PhiS, hfun, hfunw]
  simp only [hacc] at hA
  have ha0 := dmem_sub (hA 0) (hA 2)
  have ha1 := dmem_sub (hA 1) (hA 2)
  have hn0 := dmem_add hv0 ha0
  have hn1 := dmem_add hv1 ha1
  intro k
  have hs : ∀ x, stepR (fun j => f j x) = _ := fun x => stepR_referenced (fun j => f j x) m
  fin_cases k
  · show DMem (Dl.add e.y0 (Dl.add e.v0 (Dl.sub (Dl.accel m _ _ 0) (Dl.accel m _ _ 2)))) _ z
    simp only [hs]; exact dmem_add hy0 hn0
  · show DMem (Dl.add e.y1 (Dl.add e.v1 (Dl.sub (Dl.accel m _ _ 1) (Dl.accel m _ _ 2)))) _ z
    simp only [hs]; exact dmem_add hy1 hn1
  · show DMem (Dl.add e.v0 (Dl.sub (Dl.accel m _ _ 0) (Dl.accel m _ _ 2))) _ z
    simp only [hs]; exact hn0
  · show DMem (Dl.add e.v1 (Dl.sub (Dl.accel m _ _ 1) (Dl.accel m _ _ 2))) _ z
    simp only [hs]; exact hn1

end
end BDRS.A34
