import ReducedFourThreeTaylorPhase

namespace BDRS.ReducedFourThree
open Taylor
open scoped BigOperators

abbrev OptionalModel := Option Model
def OptionalModel.Sound (a : OptionalModel) (box : Domain) (u : ℝ) : Prop :=
  ∀ m, a = some m → m.Contains box u

def OptionalModel.zero : OptionalModel := some Model.zero
def OptionalModel.add (a b : OptionalModel) : OptionalModel :=
  match a, b with
  | some u, some v => some (u.add v)
  | _, _ => none
def OptionalModel.sub (a b : OptionalModel) : OptionalModel :=
  match a, b with
  | some u, some v => some (u.sub v)
  | _, _ => none
def OptionalModel.mul (k : ℕ) (a b : OptionalModel) : OptionalModel :=
  match a, b with
  | some u, some v => some (u.mul k v)
  | _, _ => none
def OptionalModel.div (k : ℕ) (a b : OptionalModel) : OptionalModel :=
  match a, b with
  | some u, some v => u.divide k v
  | _, _ => none
def OptionalModel.scaleBy (n d e : ℤ) (a : OptionalModel) : OptionalModel :=
  match a with
  | some u => some (u.scaleBy n d e)
  | none => none

private lemma some_sound {m : Model} {box : Domain} {u : ℝ} (h : m.Contains box u) :
    OptionalModel.Sound (some m) box u := by
  intro n hn
  injection hn with h'
  rwa [← h']

private lemma a_zero (box : Domain) : OptionalModel.zero.Sound box 0 :=
  some_sound (Model.zero_sound box)

private lemma a_add {a b : OptionalModel} {box : Domain} {u v : ℝ}
    (ha : a.Sound box u) (hb : b.Sound box v) : (a.add b).Sound box (u+v) := by
  cases a <;> cases b <;>
    first | exact fun _ hn => by contradiction | exact some_sound (Model.add_sound (ha _ rfl) (hb _ rfl))

private lemma a_sub {a b : OptionalModel} {box : Domain} {u v : ℝ}
    (ha : a.Sound box u) (hb : b.Sound box v) : (a.sub b).Sound box (u-v) := by
  cases a <;> cases b <;>
    first | exact fun _ hn => by contradiction | exact some_sound (Model.sub_sound (ha _ rfl) (hb _ rfl))

private lemma a_mul (k : ℕ) {a b : OptionalModel} {box : Domain} {u v : ℝ}
    (ha : a.Sound box u) (hb : b.Sound box v) : (a.mul k b).Sound box (u*v) := by
  cases a <;> cases b <;>
    first | exact fun _ hn => by contradiction | exact some_sound (Model.mul_sound k (ha _ rfl) (hb _ rfl))

private lemma a_div {k : ℕ} (hk : 2 ≤ k) {a b : OptionalModel} {box : Domain} {u v : ℝ}
    (ha : a.Sound box u) (hb : b.Sound box v) : (a.div k b).Sound box (u/(1+v)) := by
  cases a <;> cases b <;>
    first | exact fun _ hn => by contradiction | exact fun _ hm => Model.divide_sound hk (ha _ rfl) (hb _ rfl) hm

private lemma a_scale {a : OptionalModel} {box : Domain} {u c : ℝ}
    (ha : a.Sound box u) (n d e : ℤ) (hd : 0 < d) (he : 0 ≤ e)
    (hc : |c-(n : ℝ)/d| ≤ amount e) : (OptionalModel.scaleBy n d e a).Sound box (c*u) := by
  cases a <;>
    first | exact fun _ hn => by contradiction | exact some_sound (Model.scale_sound (ha _ rfl) n d e hd he hc)

def sumModels : {n : ℕ} → (Fin n → OptionalModel) → OptionalModel
  | 0, _ => OptionalModel.zero
  | _+1, a => (a 0).add (sumModels fun j => a j.succ)

private lemma a_sum {n : ℕ} {a : Fin n → OptionalModel} {box : Domain} {v : Fin n → ℝ}
    (h : ∀ j, (a j).Sound box (v j)) : (sumModels a).Sound box (∑ j, v j) := by
  induction n with
  | zero => simpa [sumModels] using a_zero box
  | succ n ih =>
    rw [Fin.sum_univ_succ]
    exact a_add (h 0) (ih fun j => h j.succ)

private def linearModel {n : ℕ} (a : Fin n → OptionalModel) (c : Fin n → ℤ) (d e : ℤ) :
    OptionalModel :=
  sumModels fun i => OptionalModel.scaleBy (c i) d e (a i)

private lemma a_linear {n : ℕ} {a : Fin n → OptionalModel} {box : Domain} {v c : Fin n → ℝ}
    (ha : ∀ j, (a j).Sound box (v j)) (num : Fin n → ℤ) (d e : ℤ)
    (hd : 0 < d) (he : 0 ≤ e) (hc : ∀ j, |c j-(num j : ℝ)/d| ≤ amount e) :
    (linearModel a num d e).Sound box (∑ j, c j*v j) :=
  a_sum fun j => a_scale (ha j) (num j) d e hd he (hc j)

noncomputable def rawLinear (v : Coordinates) (j : Cols) : ℝ := 2*rootCur v j-rootPrev v j
noncomputable def rawQuadratic (v : Coordinates) (j : Cols) : ℝ :=
  (rootCur v j-rootPrev v j)*(rootCur v j-rootPrev v j)/(1+rootPrev v j)
noncomputable def denLinear (p : Rows → Cols → ℝ) (v : Coordinates) (i : Rows) : ℝ :=
  ∑ j, p i j*rawLinear v j
noncomputable def denQuadratic (p : Rows → Cols → ℝ) (v : Coordinates) (i : Rows) : ℝ :=
  ∑ j, p i j*rawQuadratic v j
noncomputable def denDelta (p : Rows → Cols → ℝ) (v : Coordinates) (i : Rows) : ℝ :=
  denLinear p v i+denQuadratic p v i
noncomputable def inverseQuadratic (p : Rows → Cols → ℝ) (v : Coordinates) (i : Rows) : ℝ :=
  denDelta p v i*denDelta p v i/(1+denDelta p v i)-denQuadratic p v i
noncomputable def inverseDelta (p : Rows → Cols → ℝ) (v : Coordinates) (i : Rows) : ℝ :=
  inverseQuadratic p v i-denLinear p v i
def colDifference (w : Cols → Rows → ℝ) (j : Cols) (i : Rows) : ℝ := w 2 i-w j i
noncomputable def quotientDelta (p : Rows → Cols → ℝ) (a : Rows → ℝ) (v : Coordinates) : ℝ :=
  ∑ i, a i*inverseDelta p v i
noncomputable def phaseNonlinear (p : Rows → Cols → ℝ) (w : Cols → Rows → ℝ)
    (j : Cols) (v : Coordinates) : ℝ :=
  (∑ i, colDifference w j i*inverseQuadratic p v i) -
    quotientDelta p (colDifference w j) v * quotientDelta p (w j) v/
      (1+quotientDelta p (w j) v)
noncomputable def phaseLinear (p : Rows → Cols → ℝ) (w : Cols → Rows → ℝ)
    (j : Cols) (v : Coordinates) : ℝ :=
  ∑ i, colDifference w j i*(-denLinear p v i)

private lemma root_raw_split (v : Coordinates) (j : Cols) (h : 1+rootPrev v j ≠ 0) :
    rootRaw v j = 1+rawLinear v j+rawQuadratic v j := by
  unfold rootRaw rawLinear rawQuadratic
  field_simp
  ring

lemma rootStep_decompose {p : Rows → Cols → ℝ} {w : Cols → Rows → ℝ}
    (hp : ∀ i j, 0 < p i j) (hps : ∀ i, ∑ j, p i j = 1)
    (hw : ∀ j i, 0 < w j i) (hws : ∀ j, ∑ i, w j i = 1)
    {v : Coordinates} (hv : ∀ h, -1 < v h) (i : State) (hi : i.val < 2) :
    rootStep p w v i = phaseLinear p w ⟨i.val, by omega⟩ v +
      phaseNonlinear p w ⟨i.val, by omega⟩ v := by
  let j : Cols := ⟨i.val, by omega⟩
  have hprev (j : Cols) : 0 < 1+rootPrev v j := by
    unfold rootPrev
    split
    · linarith [hv (second ⟨j.val, ‹j.val < 2›⟩)]
    · norm_num
  have hcur (j : Cols) : 0 < 1+rootCur v j := by
    unfold rootCur
    split
    · linarith [hv (first ⟨j.val, ‹j.val < 2›⟩)]
    · norm_num
  have hden (i) : rootDen p v i = 1+denDelta p v i := by
    simp only [rootDen, denDelta, denLinear, denQuadratic,
      fun j => root_raw_split v j (hprev j).ne', mul_add, mul_one,
      Finset.sum_add_distrib, hps, add_assoc]
  have hdpos (i) : 0 < rootDen p v i :=
    Finset.sum_pos (fun j _ => mul_pos (hp i j)
      (div_pos (sq_pos_of_pos (hcur j)) (hprev j))) Finset.univ_nonempty
  have hmpos (j) : 0 < rootMix p w v j :=
    Finset.sum_pos (fun i _ => div_pos (hw j i) (hdpos i)) Finset.univ_nonempty
  have hinv (i) : 1/rootDen p v i = 1+inverseDelta p v i := by
    rw [hden i]
    have h : 1+denDelta p v i ≠ 0 := hden i ▸ (hdpos i).ne'
    unfold inverseDelta inverseQuadratic
    field_simp
    dsimp only [denDelta]
    ring
  have hmix (j) : rootMix p w v j = 1+quotientDelta p (w j) v := by
    unfold rootMix
    simp only [show ∀ i, w j i/rootDen p v i =
        w j i*(1/rootDen p v i) from fun i => by ring, hinv, mul_add, mul_one,
      Finset.sum_add_distrib, hws, quotientDelta]
  have hy : quotientDelta p (w 2) v-quotientDelta p (w j) v =
      phaseLinear p w j v+(∑ i, colDifference w j i*inverseQuadratic p v i) := by
    simp only [quotientDelta, phaseLinear, inverseDelta, colDifference, sub_mul, mul_sub,
      mul_neg, Finset.sum_sub_distrib, Finset.sum_neg_distrib]
    ring
  have hdiff : quotientDelta p (colDifference w j) v =
      quotientDelta p (w 2) v-quotientDelta p (w j) v := by
    simp [quotientDelta, colDifference, sub_mul, Finset.sum_sub_distrib]
  change rootStep p w v i = phaseLinear p w j v+phaseNonlinear p w j v
  simp only [rootStep, dite_eq_left hi, ← show (⟨i.val, _⟩ : Cols) = j from rfl]
  change rootMix p w v 2/rootMix p w v j-1 = _
  rw [hmix, hmix, phaseNonlinear, hdiff]
  have hne : 1+quotientDelta p (w j) v ≠ 0 := hmix j ▸ (hmpos j).ne'
  rw [← add_sub_assoc, ← hy]
  generalize quotientDelta p (w 2) v = a
  generalize quotientDelta p (w j) v = b at hne ⊢
  field_simp [hne]
  ring

private def wtDiff (t : Times) (j : Cols) (i : Rows) : ℤ :=
  (w96 t i 2 : ℤ)-(w96 t i j : ℤ)

def nonlinearModel (k : ℕ) (t : Times) (x : State → Model) (j : Cols) : OptionalModel :=
  let a : Cols → OptionalModel := fun h => if hh : h.val < 2 then some (x (first ⟨h.val,hh⟩)) else OptionalModel.zero
  let b : Cols → OptionalModel := fun h => if hh : h.val < 2 then some (x (second ⟨h.val,hh⟩)) else OptionalModel.zero
  let rawL : Cols → OptionalModel := fun h => (OptionalModel.scaleBy 2 1 0 (a h)).sub (b h)
  let rawQ : Cols → OptionalModel := fun h : Cols => if h.val < 2 then
    let d := (a h).sub (b h)
    (d.mul k d).div k (b h)
    else OptionalModel.zero
  let row := fun (y : Cols → OptionalModel) i =>
    linearModel y (fun h => p96 t i h) L96 posteriorError
  let d := fun i => (row rawL i).add (row rawQ i)
  let beta := fun i => (((d i).mul k (d i)).div k (d i)).sub (row rawQ i)
  let v := fun i => (beta i).sub (row rawL i)
  let z := linearModel v (fun i => w96 t i j) L96 posteriorError
  let y := linearModel v (wtDiff t j) L96 (2*posteriorError)
  (linearModel beta (wtDiff t j) L96 (2*posteriorError)).sub ((y.mul k z).div k z)

private def atIndex {n : ℕ} {α : Type} (a : Vector α n) (i : Fin n) : α := a[i.val]'i.isLt

private lemma atIndex_ofFn {n : ℕ} {α : Type} (f : Fin n → α) :
    atIndex (Vector.ofFn f) = f := by
  funext i
  simp [atIndex]

/-- Materialize intermediate models so each is evaluated once during replay. -/
private def nonlinearModelCached (k : ℕ) (t : Times) (x : State → Model) (j : Cols) : OptionalModel :=
  let a : Cols → OptionalModel := fun h => if hh : h.val < 2 then some (x (first ⟨h.val,hh⟩)) else OptionalModel.zero
  let b : Cols → OptionalModel := fun h => if hh : h.val < 2 then some (x (second ⟨h.val,hh⟩)) else OptionalModel.zero
  let rawL := Vector.ofFn fun h => (OptionalModel.scaleBy 2 1 0 (a h)).sub (b h)
  let rawQ := Vector.ofFn fun h : Cols => if h.val < 2 then
    let d := (a h).sub (b h)
    (d.mul k d).div k (b h)
    else OptionalModel.zero
  let row := fun (y : Cols → OptionalModel) (i : Rows) =>
    linearModel y (fun h => p96 t i h) L96 posteriorError
  let rowL := Vector.ofFn (row (atIndex rawL))
  let rowQ := Vector.ofFn (row (atIndex rawQ))
  let d := Vector.ofFn fun i => (atIndex rowL i).add (atIndex rowQ i)
  let beta := Vector.ofFn fun i =>
    let a := atIndex d i
    (((a.mul k a).div k a)).sub (atIndex rowQ i)
  let v := Vector.ofFn fun i => (atIndex beta i).sub (atIndex rowL i)
  let z := linearModel (atIndex v) (fun i => w96 t i j) L96 posteriorError
  let y := linearModel (atIndex v) (wtDiff t j) L96 (2*posteriorError)
  (linearModel (atIndex beta) (wtDiff t j) L96 (2*posteriorError)).sub ((y.mul k z).div k z)

private theorem nonlinearModel_compiled : @nonlinearModel = @nonlinearModelCached := by
  funext k t x j
  unfold nonlinearModel nonlinearModelCached
  simp only [atIndex_ofFn]

lemma nonlinearModel_sound {k : ℕ} (hk : 2 ≤ k) {u : Controls → ℝ}
    (hu : ∀ h, |u h-1| ≤ rootTol) (t : Times) {x : State → Model} {box : Domain}
    {v : Coordinates} (hx : ∀ i, (x i).Contains box (v i)) (j : Cols) :
    (nonlinearModel k t x j).Sound box (phaseNonlinear (rootRow u t) (rootCol u t) j v) := by
  have ha (h : Cols) : OptionalModel.Sound (if hh : h.val < 2 then some (x (first ⟨h.val,hh⟩))
      else OptionalModel.zero) box (rootCur v h) := by
    unfold rootCur
    split
    · exact some_sound (hx _)
    · exact a_zero _
  have hb (h : Cols) : OptionalModel.Sound (if hh : h.val < 2 then some (x (second ⟨h.val,hh⟩))
      else OptionalModel.zero) box (rootPrev v h) := by
    unfold rootPrev
    split
    · exact some_sound (hx _)
    · exact a_zero _
  have hl (h : Cols) := a_sub
    (a_scale (ha h) 2 1 0 (by norm_num) (by norm_num)
      (c := 2) (by norm_num)) (hb h)
  have hq (h : Cols) : OptionalModel.Sound (if h.val<2 then
      let d := OptionalModel.sub (if hh : h.val < 2 then some (x (first ⟨h.val,hh⟩)) else OptionalModel.zero)
        (if hh : h.val < 2 then some (x (second ⟨h.val,hh⟩)) else OptionalModel.zero)
      (d.mul k d).div k (if hh : h.val < 2 then some (x (second ⟨h.val,hh⟩)) else OptionalModel.zero)
      else OptionalModel.zero) box (rawQuadratic v h) := by
    split
    · simpa only [rawQuadratic, dite_eq_left ‹h.val < 2›] using
        a_div hk (a_mul k (a_sub (ha h) (hb h)) (a_sub (ha h) (hb h))) (hb h)
    · simpa [rawQuadratic, rootCur, rootPrev, ‹¬ h.val < 2›] using a_zero box
  have hd : 0 < (L96 : ℤ) := by norm_num [L96]
  have he : 0 ≤ posteriorError := by norm_num [posteriorError]
  have hrow {a : Cols → OptionalModel} {v : Cols → ℝ}
      (ha : ∀ h, (a h).Sound box (v h)) (i : Rows) :=
    a_linear ha (fun h => (p96 t i h : ℤ)) (L96 : ℤ) posteriorError hd he
      (c := rootRow u t i) (fun h => by simpa [Phat] using rootRow_close hu t i h)
  have hL (i : Rows) : _ := hrow (v := rawLinear v) hl i
  have hQ (i : Rows) : _ := hrow (v := rawQuadratic v) hq i
  have hD (i : Rows) := a_add (hL i) (hQ i)
  have hB (i : Rows) := a_sub (a_div hk (a_mul k (hD i) (hD i)) (hD i)) (hQ i)
  have hV (i : Rows) := a_sub (hB i) (hL i)
  have hz := a_linear hV (fun i => (w96 t i j : ℤ)) (L96 : ℤ) posteriorError hd he
    (c := rootCol u t j) (fun i => by simpa [What] using rootCol_close hu t j i)
  have hdiff (i : Rows) : |colDifference (rootCol u t) j i-(wtDiff t j i : ℝ)/L96| ≤
      amount (2*posteriorError) := by
    simp only [colDifference, wtDiff, Int.cast_sub, Int.cast_natCast, sub_div]
    rw [sub_sub_sub_comm, show (2 : ℤ)*posteriorError = posteriorError+posteriorError by ring,
      amount_add]
    exact (abs_sub _ _).trans (add_le_add (rootCol_close hu t 2 i) (rootCol_close hu t j i))
  have hy := a_linear hV (wtDiff t j) (L96 : ℤ) (2*posteriorError) hd (by omega) hdiff
  have hβ := a_linear hB (wtDiff t j) (L96 : ℤ) (2*posteriorError) hd (by omega) hdiff
  exact a_sub hβ (a_div hk (a_mul k hy hz) hz)

def nominalLinearModel (t : Times) (x : State → Model) (i : State) : OptionalModel :=
  linearModel (fun h => some ⟨(x h).poly, 0⟩) (stepNum t i) scale 0

lemma nominalLinear_sound (t : Times) {x : State → Model} {box : Domain} {v : Coordinates}
    (hx : ∀ i, (x i).Contains box (v i)) (i : State) :
    (nominalLinearModel t x i).Sound box (asLinear (approxStep t) (fun h => eval (x h).poly box.x) i) := by
  rw [asLinear_apply]
  unfold nominalLinearModel
  refine a_linear (v := fun h => eval (x h).poly box.x) (fun h => ?_) _ _ _ scale_pos (by norm_num) ?_
  · exact some_sound (show (⟨(x h).poly,0⟩ : Model).Contains box (eval (x h).poly box.x) from
      ⟨(hx h).1, by norm_num, by simp⟩)
  · intro h
    simp [approxStep, scaled]

def phaseModel (k : ℕ) (t : Times) (x : State → Model) (i : State) : OptionalModel :=
  let values := Vector.ofFn x
  let x := atIndex values
  if hi : i.val < 2 then
    (nominalLinearModel t x i).add (nonlinearModelCached k t x ⟨i.val,by omega⟩)
  else some ⟨(x (shift i)).poly,0⟩


set_option maxHeartbeats 0 in
private theorem step_num_head : ∀ (t : Times) (i h : State), i.val < 2 →
    stepNum t i h = (if h.val<2 then 2 else -1) *
      (∑ k, ((w96 t k ⟨i.val % 3, by omega⟩ : ℤ)-(w96 t k 2 : ℤ)) *
        (p96 t k ⟨h.val%2, by omega⟩ : ℤ)) := by
  decide +kernel

set_option maxHeartbeats 0 in
private theorem step_num_shift : ∀ (t : Times) (i h : State), 2 ≤ i.val →
    stepNum t i h = if shift i=h then scale else 0 := by
  decide +kernel

private lemma approxStep_shift (t : Times) (v : Coordinates) (i : State) (hi : ¬i.val<2) :
    asLinear (approxStep t) v i = v (shift i) := by
  have hs : (scale : ℝ) ≠ 0 := by exact_mod_cast scale_pos.ne'
  simp only [asLinear_apply, approxStep, scaled, Matrix.of_apply, fun h => step_num_shift t i h (by omega)]
  simp [apply_ite Int.cast, ite_div, hs, ite_mul, eq_comm]

private lemma phaseLinear_nominal (t : Times) (v : Coordinates) (i : State) (hi : i.val < 2) :
    phaseLinear (Phat t) (What t) ⟨i.val,by omega⟩ v = asLinear (approxStep t) v i := by
  have hd : (L96 : ℝ) ≠ 0 := L96_pos.ne'
  have hs : (scale : ℝ) = (L96 : ℝ)^2 := by norm_num [scale]
  rw [asLinear_apply]
  simp only [approxStep, scaled, Matrix.of_apply, fun h => step_num_head t i h hi,
    Int.cast_mul, Int.cast_sum, Int.cast_sub, Int.cast_natCast, hs]
  have hj : (⟨i.val%3,by omega⟩ : Cols) = ⟨i.val,by omega⟩ :=
    Fin.ext (Nat.mod_eq_of_lt (by omega))
  rw [hj]
  simp only [phaseLinear, denLinear, colDifference, rawLinear, rootCur, rootPrev,
    Phat, What, Fin.sum_univ_succ, Fin.sum_univ_zero, Fin.val_zero, Fin.val_succ,
    zero_add, first, second]
  norm_num
  ring

private lemma rawLinear_bound {v : Coordinates} {s : ℝ} (hs : 0 ≤ s)
    (hv : ∀ i, |v i| ≤ s) (j : Cols) : |rawLinear v j| ≤ 3*s := by
  have ha : |rootCur v j| ≤ s := by
    unfold rootCur
    split
    · exact hv _
    · simpa using hs
  have hb : |rootPrev v j| ≤ s := by
    unfold rootPrev
    split
    · exact hv _
    · simpa using hs
  unfold rawLinear
  refine (abs_sub _ _).trans ?_
  rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
  linarith

private lemma sum_abs_cap {n : ℕ} {f : Fin n → ℝ} {r : ℝ} (hf : ∀ i, |f i| ≤ r) :
    |∑ i, f i| ≤ n*r :=
  (Finset.abs_sum_le_sum_abs _ _).trans (by
    simpa using Finset.sum_le_sum (s := Finset.univ) (g := fun _ => r) (fun i _ => hf i))

lemma phaseLinear_error {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol) (t : Times)
    {v : Coordinates} {s : ℝ} (hs : 0 ≤ s) (hv : ∀ h, |v h| ≤ s) (i : State) (hi : i.val < 2) :
    |phaseLinear (rootRow u t) (rootCol u t) ⟨i.val,by omega⟩ v-
      asLinear (approxStep t) v i| ≤ amount (256*posteriorError)*s := by
  let j : Cols := ⟨i.val,by omega⟩
  let p := rootRow u t
  let w := rootCol u t
  let e := amount posteriorError
  have he : 0 ≤ e := amount_nonneg (by norm_num [posteriorError])
  have hden (a : Rows) : |denLinear p v a| ≤ 3*s :=
    BDRS.Shooting.probability_average_bound (fun b => (rootRow_pos hu t a b).le)
      (rootRow_sum hu t a) (rawLinear_bound hs hv)
  have hd (a : Rows) : |denLinear p v a-denLinear (Phat t) v a| ≤ 3*(e*(3*s)) := by
    simp only [denLinear, ← Finset.sum_sub_distrib, ← sub_mul]
    exact sum_abs_cap fun b => by
      rw [abs_mul]
      exact mul_le_mul (rootRow_close hu t a b) (rawLinear_bound hs hv b) (abs_nonneg _) he
  have hw (a : Rows) : |colDifference w j a-colDifference (What t) j a| ≤ 2*e := by
    rw [colDifference, colDifference, sub_sub_sub_comm, two_mul]
    exact (abs_sub _ _).trans (add_le_add (rootCol_close hu t 2 a) (rootCol_close hu t j a))
  have hhat (a : Rows) : |colDifference (What t) j a| ≤ 1 := by
    unfold colDifference
    have ha := What_bounds t 2 a
    have hb := What_bounds t j a
    exact abs_le.2 ⟨by linarith [ha.1,hb.2],by linarith [ha.2,hb.1]⟩
  rw [← phaseLinear_nominal t v i hi]
  change |phaseLinear p w j v-phaseLinear (Phat t) (What t) j v| ≤ _
  simp only [phaseLinear, ← Finset.sum_sub_distrib]
  refine (sum_abs_cap (r := (2*e)*(3*s)+1*(3*(e*(3*s)))) fun a => ?_).trans ?_
  · rw [show colDifference w j a * -denLinear p v a -
      colDifference (What t) j a * -denLinear (Phat t) v a =
      (colDifference w j a-colDifference (What t) j a) * -denLinear p v a +
        colDifference (What t) j a * -(denLinear p v a-denLinear (Phat t) v a) by ring]
    refine (abs_add_le _ _).trans ?_
    simp only [abs_mul, abs_neg]
    exact add_le_add
      (mul_le_mul (hw a) (hden a) (abs_nonneg _) (by positivity))
      (mul_le_mul (hhat a) (hd a) (abs_nonneg _) (by norm_num))
  · have eq : amount (256*posteriorError) = 256*e := by
      unfold e amount
      push_cast
      ring
    rw [eq]
    norm_num
    nlinarith only [mul_nonneg he hs]

def phaseDefect (x : State → Model) (i : State) (m : Model) : ℤ :=
  if i.val < 2 then m.error+up (256*posteriorError*
    max (max (x 0).cap (x 1).cap) (max (x 2).cap (x 3).cap)) unit
  else 0

lemma phaseModel_sound {k : ℕ} (hk : 2 ≤ k) {u : Controls → ℝ}
    (hu : ∀ h, |u h-1| ≤ rootTol) (t : Times) {x : State → Model} {box : Domain}
    {v : Coordinates} (hx : ∀ i, (x i).Contains box (v i)) (hv : ∀ h, -1 < v h)
    (i : State) {m : Model} (hm : phaseModel k t x i = some m) :
    Valid m.poly ∧
    |rootStep (rootRow u t) (rootCol u t) v i-eval m.poly box.x-
        asLinear (approxStep t) (fun h => v h-eval (x h).poly box.x) i| ≤
      amount (phaseDefect x i m)*box.size := by
  simp only [phaseModel, ← nonlinearModel_compiled, atIndex_ofFn] at hm
  split at hm
  next hi =>
    have hprec := a_add (nominalLinear_sound t hx i)
      (nonlinearModel_sound hk hu t hx ⟨i.val, by omega⟩) _ hm
    let s := max (max (x 0).cap (x 1).cap) (max (x 2).cap (x 3).cap)
    have hmax (j : State) : (x j).cap ≤ s := by
      fin_cases j <;> dsimp [s] <;>
        first | exact (le_max_left _ _).trans (le_max_left _ _) |
          exact (le_max_right _ _).trans (le_max_left _ _) |
          exact (le_max_left _ _).trans (le_max_right _ _) |
          exact (le_max_right _ _).trans (le_max_right _ _)
    have hs : 0 ≤ amount s := amount_nonneg
      ((add_nonneg (mass_nonneg _) (hx 0).2.1).trans (hmax 0))
    have h := phaseLinear_error hu t (mul_nonneg hs box.nonneg) (fun j =>
      (hx j).cap.trans (mul_le_mul_of_nonneg_right (amount_mono (hmax j)) box.nonneg)) i hi
    rw [rootStep_decompose (rootRow_pos hu t) (rootRow_sum hu t) (rootCol_pos hu t)
      (rootCol_sum hu t) hv i hi, ← Pi.sub_def, map_sub, Pi.sub_apply]
    refine ⟨hprec.1, ?_⟩
    let P := fun j => eval (x j).poly box.x
    let l := asLinear (approxStep t)
    let j : Cols := ⟨i.val,by omega⟩
    rw [show phaseLinear (rootRow u t) (rootCol u t) j v+
      phaseNonlinear (rootRow u t) (rootCol u t) j v-eval m.poly box.x-(l v i-l P i) =
      (l P i+phaseNonlinear (rootRow u t) (rootCol u t) j v-eval m.poly box.x)+
      (phaseLinear (rootRow u t) (rootCol u t) j v-l v i) by ring]
    simp only [phaseDefect, ite_eq_left hi, amount_add, add_mul]
    refine (abs_add_le _ _).trans (add_le_add hprec.2.2 (h.trans ?_))
    change amount (256*posteriorError)*(amount s*box.size) ≤
      amount (up (256*posteriorError*s) unit)*box.size
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (up_mul _ _) box.nonneg
  next hi =>
    injection hm with he
    subst m
    refine ⟨(hx (shift i)).1, ?_⟩
    rw [rootStep, dite_eq_right hi, approxStep_shift t _ i hi]
    simp [phaseDefect, hi]


def chartPolynomial (p : State → Poly) (i : State) : OptionalModel :=
  linearModel (fun h => some ⟨p h,0⟩) (invChartNum i) invChartDen 0

lemma chartPolynomial_sound (p : State → Poly) (hp : ∀ i, Valid (p i))
    (box : Domain) (i : State) :
    (chartPolynomial p i).Sound box (asLinear invChart (fun j => eval (p j) box.x) i) := by
  rw [asLinear_apply]
  unfold chartPolynomial
  refine a_linear (v := fun h => eval (p h) box.x) (fun h => ?_) _ _ _ invChartDen_pos (by norm_num) ?_
  · exact some_sound (show (⟨p h,0⟩ : Model).Contains box (eval (p h) box.x) from
      ⟨hp h, by norm_num, by simp⟩)
  · intro h
    simp [invChart, scaled]

end BDRS.ReducedFourThree
