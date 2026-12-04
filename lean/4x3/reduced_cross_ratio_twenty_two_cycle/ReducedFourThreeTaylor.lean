import ReducedFourThreeReturn
import Mathlib.Data.List.Sort
import Mathlib.Algebra.Order.Floor.Ring

namespace BDRS.ReducedFourThree.Taylor
open scoped BigOperators

/-- Fixed point scale for the polynomial coefficients and the error enclosures. -/
def unit : ℤ := 1208925819614629174706176

lemma unit_pos : (0 : ℝ) < unit := by norm_num [unit]

structure Powers where
  a : ℕ
  b : ℕ
  c : ℕ
  d : ℕ
  deriving DecidableEq

def Powers.degree (p : Powers) : ℕ := p.a+p.b+p.c+p.d
def Powers.key (p : Powers) : ℕ := p.a+16*p.b+256*p.c+4096*p.d
def Powers.add (p q : Powers) : Powers := ⟨p.a+q.a,p.b+q.b,p.c+q.c,p.d+q.d⟩
noncomputable def Powers.eval (p : Powers) (x : Coordinates) : ℝ :=
  x 0 ^ p.a * x 1 ^ p.b * x 2 ^ p.c * x 3 ^ p.d

lemma Powers.eval_add (p q : Powers) (x : Coordinates) :
    (p.add q).eval x = p.eval x*q.eval x := by simp [Powers.add, Powers.eval, pow_add]; ring

lemma Powers.eval_bound {p : Powers} {x : Coordinates} {θ : ℝ}
    (hθ : 0 ≤ θ) (h1 : θ ≤ 1) (hx : ∀ i, |x i| ≤ θ) (hp : 0 < p.degree) :
    |p.eval x| ≤ θ := by
  have hk (k : ℕ) (i : State) : |x i|^k ≤ θ^k :=
    pow_le_pow_left₀ (abs_nonneg _) (hx i) _
  simp only [Powers.eval, abs_mul, abs_pow]
  calc
    _ ≤ θ^p.a * θ^p.b * θ^p.c * θ^p.d := by gcongr <;> apply hx
    _ = θ^p.degree := by simp [Powers.degree, pow_add]
    _ ≤ θ := by
      obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hp)
      rw [hn, pow_succ]
      exact mul_le_of_le_one_left hθ (pow_le_one₀ hθ h1)

abbrev Term := Powers × ℤ
abbrev Poly := List Term

noncomputable def evalTerm (x : Coordinates) (p : Term) : ℝ := (p.2 : ℝ)*p.1.eval x
noncomputable def rawEval (p : Poly) (x : Coordinates) : ℝ := (p.map (evalTerm x)).sum
noncomputable def eval (p : Poly) (x : Coordinates) : ℝ := rawEval p x/unit
def mass (p : Poly) : ℤ := (p.map fun t => |t.2|).sum
def Valid (p : Poly) := ∀ t ∈ p, 0 < t.1.degree

lemma mass_nonneg (p : Poly) : 0 ≤ mass p := by
  induction p with
  | nil => rfl
  | cons t p ih => exact add_nonneg (abs_nonneg _) ih

lemma rawEval_bound {p : Poly} (hp : Valid p) {x : Coordinates} {θ : ℝ}
    (hθ : 0 ≤ θ) (h1 : θ ≤ 1) (hx : ∀ i, |x i| ≤ θ) :
    |rawEval p x| ≤ (mass p : ℝ)*θ := by
  induction p with
  | nil => simp [rawEval, mass]
  | cons t p ih =>
    have ht := Powers.eval_bound hθ h1 hx (hp t (by simp))
    have he := ih (fun t ht => hp t (by simp [ht]))
    simp only [rawEval, mass, List.map_cons, List.sum_cons, Int.cast_add, Int.cast_abs] at *
    rw [add_mul]
    exact (abs_add_le _ _).trans (add_le_add
      (by simpa only [evalTerm, abs_mul] using mul_le_mul_of_nonneg_left ht (abs_nonneg (t.2 : ℝ))) he)

lemma eval_bound {p : Poly} (hp : Valid p) {x : Coordinates} {θ : ℝ}
    (hθ : 0 ≤ θ) (h1 : θ ≤ 1) (hx : ∀ i, |x i| ≤ θ) :
    |eval p x| ≤ (mass p : ℝ)/unit*θ := by
  rw [eval, abs_div, abs_of_pos unit_pos, div_mul_eq_mul_div]
  exact (div_le_div_iff_of_pos_right unit_pos).2 (rawEval_bound hp hθ h1 hx)

private def collectFrom (t : Term) : Poly → Poly
  | [] => [t]
  | u::us =>
    if t.1=u.1 then collectFrom (t.1,t.2+u.2) us
    else t::collectFrom u us

def collect : Poly → Poly
  | [] => []
  | t::ts => collectFrom t ts

private lemma collectFrom_eval (t : Term) (p : Poly) (x : Coordinates) :
    rawEval (collectFrom t p) x = rawEval (t::p) x := by
  induction p generalizing t with
  | nil => rfl
  | cons u p ih =>
    by_cases h : t.1=u.1
    · rw [collectFrom, ite_eq_left h, ih]
      simp [rawEval, evalTerm, add_mul, h, add_assoc]
    · rw [collectFrom, ite_eq_right h]
      simp only [rawEval, List.map_cons, List.sum_cons] at *
      rw [ih u]

private lemma collect_eval (p : Poly) (x : Coordinates) : rawEval (collect p) x = rawEval p x := by
  cases p with
  | nil => rfl
  | cons t ts => exact collectFrom_eval t ts x

private lemma collectFrom_valid {t : Term} {p : Poly} (hp : Valid (t::p)) :
    Valid (collectFrom t p) := by
  induction p generalizing t with
  | nil => exact hp
  | cons u p ih =>
    by_cases h : t.1=u.1
    · rw [collectFrom, ite_eq_left h]
      apply ih
      intro v hv
      rcases List.mem_cons.1 hv with rfl | hv
      · exact hp t (by simp)
      · exact hp v (by simp [hv])
    · rw [collectFrom, ite_eq_right h]
      intro v hv
      rcases List.mem_cons.1 hv with rfl | hv
      · exact hp _ (by simp)
      · exact ih (fun v hv => hp v (List.mem_cons_of_mem _ hv)) _ hv

private lemma collect_valid {p : Poly} (hp : Valid p) : Valid (collect p) := by
  cases p with
  | nil => exact hp
  | cons t p => exact collectFrom_valid hp

private def sortKeys (p : Poly) : Poly :=
  (((p.map fun t => (t.1.key,t)).mergeSort fun a b => a.1 ≤ b.1)).map Prod.snd

private lemma sortKeys_perm (p : Poly) : List.Perm (sortKeys p) p := by
  have hh := (List.mergeSort_perm (p.map fun t => (t.1.key,t)) (fun a b => a.1 ≤ b.1)).map Prod.snd
  simpa [sortKeys, List.map_map, Function.comp_def] using hh

def compact (p : Poly) : Poly := collect (sortKeys p)

lemma compact_eval (p : Poly) (x : Coordinates) :
    rawEval (compact p) x = rawEval p x := by
  rw [compact, collect_eval]
  exact ((sortKeys_perm p).map (evalTerm x)).sum_eq

lemma compact_valid {p : Poly} (hp : Valid p) : Valid (compact p) :=
  collect_valid (fun t ht => hp t ((sortKeys_perm p).mem_iff.1 ht))

def cut (k : ℕ) (p : Poly) : Poly := p.filter fun t => t.1.degree ≤ k
def tail (k : ℕ) (p : Poly) : Poly := p.filter fun t => k < t.1.degree
def rescale (n d : ℤ) (p : Poly) : Poly := p.map fun t => (t.1,n*t.2/d)

lemma cut_valid {k : ℕ} {p : Poly} (hp : Valid p) : Valid (cut k p) :=
  fun t ht => hp t (List.mem_filter.1 ht).1

lemma tail_valid {k : ℕ} {p : Poly} (hp : Valid p) : Valid (tail k p) :=
  fun t ht => hp t (List.mem_filter.1 ht).1

lemma rescale_valid {n d : ℤ} {p : Poly} (hp : Valid p) : Valid (rescale n d p) := by
  intro t ht
  obtain ⟨u, hu, rfl⟩ := List.mem_map.1 ht
  exact hp u hu

lemma eval_split (k : ℕ) (p : Poly) (x : Coordinates) :
    rawEval (cut k p) x+rawEval (tail k p) x = rawEval p x := by
  induction p with
  | nil => simp [cut, tail, rawEval]
  | cons t p ih =>
    by_cases h : t.1.degree ≤ k
    · have ht : ¬ k < t.1.degree := by omega
      simp [rawEval, cut, tail, h, ht] at *
      linarith
    · have ht : k < t.1.degree := by omega
      simp [rawEval, cut, tail, h, ht] at *
      linarith

def product (p q : Poly) : Poly :=
  p.flatMap fun a => q.map fun b => (a.1.add b.1,a.2*b.2)

lemma product_valid {p q : Poly} (hp : Valid p) : Valid (product p q) := by
  intro t ht
  obtain ⟨a, ha, ht⟩ := List.mem_flatMap.1 ht
  obtain ⟨b, hb, rfl⟩ := List.mem_map.1 ht
  have h := hp a ha
  simp only [Powers.add, Powers.degree] at *
  omega

lemma product_eval (p q : Poly) (x : Coordinates) :
    rawEval (product p q) x = rawEval p x*rawEval q x := by
  have hm (a : Term) : rawEval (q.map fun b => (a.1.add b.1,a.2*b.2)) x =
      evalTerm x a*rawEval q x := by
    induction q with
    | nil => simp [rawEval]
    | cons b q ih =>
      change evalTerm x (a.1.add b.1,a.2*b.2) +
        rawEval (q.map fun b => (a.1.add b.1,a.2*b.2)) x =
        evalTerm x a*(evalTerm x b+rawEval q x)
      rw [ih]
      simp [evalTerm, Powers.eval_add]
      ring
  induction p with
  | nil => simp [product, rawEval]
  | cons a p ih =>
    simp only [product, List.flatMap_cons, rawEval, List.map_append, List.map_cons,
      List.sum_append, List.sum_cons] at *
    rw [ih, add_mul]
    rw [hm]

lemma rounding_error (n c d : ℤ) (hd : 0 < d) :
    |((n*c/d : ℤ) : ℝ)-(n : ℝ)*(c : ℝ)/d| ≤ 1 := by
  have hdn : (0 : ℝ) < d := by exact_mod_cast hd
  have he : ((n*c/d : ℤ) : ℝ)*d+((n*c%d : ℤ) : ℝ) = (n : ℝ)*c := by
    exact_mod_cast Int.ediv_mul_add_emod (n*c) d
  have h0 : (0 : ℝ) ≤ ((n*c%d : ℤ) : ℝ) := by exact_mod_cast Int.emod_nonneg (n*c) hd.ne'
  have h1 : ((n*c%d : ℤ) : ℝ) < d := by exact_mod_cast Int.emod_lt_of_pos (n*c) hd
  have hs : ((n*c/d : ℤ) : ℝ)-(n : ℝ)*(c : ℝ)/d = -((n*c%d : ℤ) : ℝ)/d := by
    apply (eq_div_iff hdn.ne').2
    rw [sub_mul, div_mul_cancel₀ _ hdn.ne']
    linarith
  rw [hs, abs_div, abs_neg, abs_of_nonneg h0, abs_of_pos hdn]
  exact (div_le_iff₀ hdn).2 (by linarith)

lemma rescale_error (n d : ℤ) (hd : 0 < d) {p : Poly} (hp : Valid p)
    {x : Coordinates} {θ : ℝ} (hθ : 0 ≤ θ) (h1 : θ ≤ 1) (hx : ∀ i, |x i| ≤ θ) :
    |rawEval (rescale n d p) x-(n : ℝ)/d*rawEval p x| ≤ (p.length : ℝ)*θ := by
  have hdn : (0 : ℝ) < d := by exact_mod_cast hd
  induction p with
  | nil => simp [rescale, rawEval]
  | cons t p ih =>
    have ha := Powers.eval_bound hθ h1 hx (hp t (by simp))
    have hb := ih (fun t ht => hp t (List.mem_cons_of_mem _ ht))
    have hc : |evalTerm x (t.1,n*t.2/d)-(n : ℝ)/d*evalTerm x t| ≤ θ := by
      rw [show evalTerm x (t.1,n*t.2/d)-(n : ℝ)/d*evalTerm x t =
          (((n*t.2/d : ℤ) : ℝ)-(n : ℝ)*(t.2 : ℝ)/d)*t.1.eval x by
          simp only [evalTerm]; ring, abs_mul]
      simpa using mul_le_mul (rounding_error n t.2 d hd) ha (abs_nonneg _) (by norm_num)
    change |evalTerm x (t.1,n*t.2/d)+rawEval (rescale n d p) x-
      (n : ℝ)/d*(evalTerm x t+rawEval p x)| ≤ _
    rw [mul_add, add_sub_add_comm]
    exact (abs_add_le _ _).trans ((add_le_add hc hb).trans_eq (by simp; ring))

end BDRS.ReducedFourThree.Taylor

namespace BDRS.ReducedFourThree.Taylor
open scoped BigOperators

def up (n d : ℤ) : ℤ := -(-n/d)

lemma le_up (n d : ℤ) (hd : 0 < d) : (n : ℝ)/d ≤ (up n d : ℝ) := by
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  have h : -n/d*d ≤ -n := Int.ediv_mul_le _ hd.ne'
  apply (div_le_iff₀ hd').2
  unfold up
  have hi : ((-n/d : ℤ) : ℝ)*(d : ℝ) ≤ -(n : ℝ) := by exact_mod_cast h
  push_cast
  linarith

lemma up_nonneg {n d : ℤ} (hn : 0 ≤ n) (hd : 0 < d) : 0 ≤ up n d := by
  have hi := le_up n d hd
  have h0 : (0 : ℝ) ≤ (n : ℝ)/d := by positivity
  exact_mod_cast h0.trans hi

noncomputable def amount (e : ℤ) : ℝ := (e : ℝ)/unit

lemma amount_nonneg {e : ℤ} (he : 0 ≤ e) : 0 ≤ amount e :=
  div_nonneg (by exact_mod_cast he) unit_pos.le

lemma amount_mono {e f : ℤ} (h : e ≤ f) : amount e ≤ amount f :=
  (div_le_div_iff_of_pos_right unit_pos).2 (by exact_mod_cast h)

@[simp] lemma amount_add (e f : ℤ) : amount (e+f) = amount e+amount f := by
  simp [amount, add_div]

@[simp] lemma amount_zero : amount 0 = 0 := by simp [amount]

lemma up_scale (e n d : ℤ) (hd : 0 < d) :
    (n : ℝ)/d*amount e ≤ amount (up (n*e) d) := by
  apply (le_div_iff₀ unit_pos).2
  calc
    _ = (n*e : ℤ)/ (d : ℝ) := by push_cast; unfold amount; field_simp [unit_pos.ne']
    _ ≤ _ := le_up (n*e) d hd

lemma up_mul (e n : ℤ) :
    amount n*amount e ≤ amount (up (n*e) unit) :=
  up_scale e n unit (by norm_num [unit])

structure Domain where
  x : Coordinates
  size : ℝ
  nonneg : 0 ≤ size
  le_one : size ≤ 1
  bound : ∀ i, |x i| ≤ size

structure Model where
  poly : Poly
  error : ℤ
  deriving DecidableEq

def Model.cap (m : Model) : ℤ := mass m.poly+m.error

def Model.Contains (m : Model) (b : Domain) (v : ℝ) : Prop :=
  Valid m.poly ∧ 0 ≤ m.error ∧ |v-eval m.poly b.x| ≤ amount m.error*b.size

lemma Model.Contains.cap {m : Model} {b : Domain} {v : ℝ} (h : m.Contains b v) :
    |v| ≤ amount m.cap*b.size := by
  calc
    |v| = |(v-eval m.poly b.x)+eval m.poly b.x| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add h.2.2
      (eval_bound h.1 b.nonneg b.le_one b.bound))
    _ = _ := by simp [Model.cap, amount]; ring

lemma Model.Contains.cap_all {m : Model} {b : Domain} {v : ℝ} (h : m.Contains b v) :
    |v| ≤ amount m.cap :=
  h.cap.trans (mul_le_of_le_one_right (amount_nonneg (add_nonneg (mass_nonneg _) h.2.1)) b.le_one)

def Model.zero : Model := ⟨[],0⟩

lemma Model.zero_sound (b : Domain) : Model.zero.Contains b 0 := by
  simp [Model.zero, Model.Contains, Valid, eval, rawEval]

def Model.add (a b : Model) : Model := ⟨compact (a.poly++b.poly),a.error+b.error⟩

lemma Model.add_sound {a b : Model} {box : Domain} {u v : ℝ}
    (ha : a.Contains box u) (hb : b.Contains box v) : (a.add b).Contains box (u+v) := by
  refine ⟨compact_valid (fun t ht => (List.mem_append.1 ht).elim (ha.1 t) (hb.1 t)),
    add_nonneg ha.2.1 hb.2.1, ?_⟩
  have h : eval (a.add b).poly box.x = eval a.poly box.x+eval b.poly box.x := by
    change rawEval (compact (a.poly++b.poly)) box.x/unit = _
    rw [compact_eval, rawEval, List.map_append, List.sum_append, add_div]
    rfl
  change |u+v-eval (a.add b).poly box.x| ≤ amount (a.error+b.error)*box.size
  rw [h, amount_add, add_mul, add_sub_add_comm]
  exact (abs_add_le _ _).trans (add_le_add ha.2.2 hb.2.2)

def Model.neg (a : Model) : Model := ⟨a.poly.map fun t => (t.1,-t.2),a.error⟩

lemma Model.neg_sound {a : Model} {box : Domain} {u : ℝ}
    (ha : a.Contains box u) : a.neg.Contains box (-u) := by
  have he (p : Poly) : rawEval (p.map fun t => (t.1,-t.2)) box.x = -rawEval p box.x := by
    induction p with
    | nil => simp [rawEval]
    | cons t p ih =>
      change evalTerm box.x (t.1,-t.2) + rawEval (p.map _) box.x = -(evalTerm box.x t+rawEval p box.x)
      rw [ih]
      simp [evalTerm, add_comm]
  refine ⟨?_,ha.2.1,?_⟩
  · intro t ht
    obtain ⟨w, hw, rfl⟩ := List.mem_map.1 ht
    exact ha.1 w hw
  · simpa only [Model.neg, eval, he, neg_div, neg_sub_neg, abs_sub_comm] using ha.2.2

def Model.sub (a b : Model) : Model := a.add b.neg

lemma Model.sub_sound {a b : Model} {box : Domain} {u v : ℝ}
    (ha : a.Contains box u) (hb : b.Contains box v) : (a.sub b).Contains box (u-v) :=
  Model.add_sound ha (Model.neg_sound hb)

def Model.scaleBy (a : Model) (n d slack : ℤ) : Model :=
  ⟨rescale n d a.poly, up (|n| * a.error) d+a.poly.length+up (slack*a.cap) unit⟩

lemma Model.scale_sound {a : Model} {box : Domain} {u c : ℝ} (ha : a.Contains box u)
    (n d slack : ℤ) (hd : 0 < d) (hs : 0 ≤ slack) (hc : |c-(n : ℝ)/d| ≤ amount slack) :
    (a.scaleBy n d slack).Contains box (c*u) := by
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  refine ⟨rescale_valid ha.1, ?_, ?_⟩
  · exact add_nonneg (add_nonneg (up_nonneg (mul_nonneg (abs_nonneg _) ha.2.1) hd) (by positivity))
      (up_nonneg (mul_nonneg hs (add_nonneg (mass_nonneg _) ha.2.1)) (by norm_num [unit]))
  have hround : |eval (rescale n d a.poly) box.x-(n : ℝ)/d*eval a.poly box.x| ≤
      amount a.poly.length*box.size := by
    unfold eval amount
    simp only [← mul_div_assoc, ← sub_div, abs_div, abs_of_pos unit_pos, div_mul_eq_mul_div, Int.cast_natCast]
    exact (div_le_div_iff_of_pos_right unit_pos).2
      (by simpa only [div_mul_eq_mul_div] using rescale_error n d hd ha.1 box.nonneg box.le_one box.bound)
  have hleft : |(c-(n : ℝ)/d)*u| ≤ amount (up (slack*a.cap) unit)*box.size := by
    rw [abs_mul]
    calc
      _ ≤ amount slack*(amount a.cap*box.size) :=
        mul_le_mul hc ha.cap (abs_nonneg _) (amount_nonneg hs)
      _ ≤ _ := by rw [← mul_assoc]; exact mul_le_mul_of_nonneg_right (up_mul _ _) box.nonneg
  have hcenter : |(n : ℝ)/d*(u-eval a.poly box.x)| ≤
      amount (up (|n| * a.error) d)*box.size := by
    rw [abs_mul, abs_div, abs_of_pos hd', ← Int.cast_abs]
    calc
      _ ≤ ((|n| : ℤ) : ℝ)/d*(amount a.error*box.size) :=
        mul_le_mul_of_nonneg_left ha.2.2 (by positivity)
      _ ≤ _ := by rw [← mul_assoc]; exact mul_le_mul_of_nonneg_right (up_scale _ _ _ hd) box.nonneg
  rw [show c*u-eval (a.scaleBy n d slack).poly box.x =
    ((n : ℝ)/d*(u-eval a.poly box.x)+((n : ℝ)/d*eval a.poly box.x-
      eval (rescale n d a.poly) box.x))+(c-(n : ℝ)/d)*u by simp only [Model.scaleBy]; ring]
  simp only [Model.scaleBy, amount_add, add_mul]
  exact (abs_add_le _ _).trans (add_le_add
    ((abs_add_le _ _).trans (add_le_add hcenter (by rwa [abs_sub_comm]))) hleft)

def lowProduct (k : ℕ) (p q : Poly) : Poly :=
  p.flatMap fun a => (q.filter fun b => a.1.degree+b.1.degree ≤ k).map
    fun b => (a.1.add b.1,a.2*b.2)

private def lowProductCached (k : ℕ) (p q : Poly) : Poly :=
  let bins := Vector.ofFn (n := k+1) fun d => q.filter fun b => d.val+b.1.degree ≤ k
  p.flatMap fun a =>
    if h : a.1.degree ≤ k then
      bins[a.1.degree]'(Nat.lt_succ_of_le h) |>.map fun b => (a.1.add b.1,a.2*b.2)
    else []

private theorem lowProduct_compiled : lowProduct = lowProductCached := by
  funext k p q
  unfold lowProduct lowProductCached
  apply congrArg (fun f => p.flatMap f)
  funext a
  split
  · simp
  · have h : q.filter (fun b => a.1.degree+b.1.degree ≤ k) = [] := by
      apply List.filter_eq_nil_iff.2
      intro b _
      simp
      omega
    rw [h]
    rfl

lemma Powers.degree_add (a b : Powers) : (a.add b).degree = a.degree+b.degree := by
  simp only [Powers.add, Powers.degree]
  omega

lemma lowProduct_eq (k : ℕ) (p q : Poly) : lowProduct k p q = cut k (product p q) := by
  have h (a : Term) : ((q.filter fun b => a.1.degree+b.1.degree ≤ k).map
      fun b => (a.1.add b.1,a.2*b.2)) =
      cut k (q.map fun b => (a.1.add b.1,a.2*b.2)) := by
    induction q with
    | nil => rfl
    | cons b q ih =>
      by_cases he : a.1.degree+b.1.degree ≤ k <;>
        simp [cut, Powers.degree_add, he, cut] at ih ⊢ <;> rw [ih]
  induction p with
  | nil => rfl
  | cons a p ih =>
    simp only [lowProduct, product, List.flatMap_cons, h, cut, List.filter_append] at ih ⊢
    rw [ih]

def aboveMass (k : ℕ) (q : Poly) : ℤ :=
  mass (q.filter fun b => k < b.1.degree)

def highProductMass (k : ℕ) (p q : Poly) : ℤ :=
  let bins := (List.range (k+1)).map fun j => aboveMass (k-j) q
  (p.map fun a => |a.2| *
    if a.1.degree ≤ k then bins[a.1.degree]! else mass q).sum

lemma highProductMass_eq (k : ℕ) (p q : Poly) :
    highProductMass k p q = mass (tail k (product p q)) := by
  let bins := (List.range (k+1)).map fun j => aboveMass (k-j) q
  have h (a : Term) : |a.2| * (if a.1.degree ≤ k then bins[a.1.degree]! else mass q) =
      mass (tail k (q.map fun b => (a.1.add b.1,a.2*b.2))) := by
    have he : (if a.1.degree ≤ k then bins[a.1.degree]! else mass q) =
        mass (q.filter fun b => k < a.1.degree+b.1.degree) := by
      by_cases ha : a.1.degree ≤ k
      · rw [ite_eq_left ha]
        have hb : a.1.degree < bins.length := by simp [bins]; omega
        rw [getElem!_pos bins _ hb]
        simp only [bins, List.getElem_map, List.getElem_range, aboveMass]
        congr 1
        apply List.filter_congr
        intro b _
        simp only [decide_eq_decide]
        omega
      · rw [ite_eq_right ha, List.filter_eq_self.2]
        intro b _
        exact decide_eq_true (by omega)
    rw [he]
    clear he bins
    induction q with
    | nil => simp [tail, mass]
    | cons b q ih =>
      by_cases he : k < a.1.degree+b.1.degree <;>
        simp [mass, tail, Powers.degree_add, he, abs_mul, mul_add, mass, tail] at ih ⊢ <;>
          rw [ih]
  induction p with
  | nil => rfl
  | cons a p ih =>
    simp only [highProductMass, List.map_cons, List.sum_cons, product,
      List.flatMap_cons, tail, List.filter_append, mass, List.map_append, List.sum_append] at ih ⊢
    rw [ih]
    exact congrArg (fun z => z + mass (tail k (product p q))) (h a)

def Model.mul (k : ℕ) (a b : Model) : Model :=
  let q := compact (lowProductCached k a.poly b.poly)
  ⟨rescale 1 unit q,
    up (a.error*b.cap+mass a.poly*b.error+highProductMass k a.poly b.poly) unit+q.length⟩

lemma Model.mul_sound (k : ℕ) {a b : Model} {box : Domain} {u v : ℝ}
    (ha : a.Contains box u) (hb : b.Contains box v) : (a.mul k b).Contains box (u*v) := by
  let p := product a.poly b.poly
  let q := compact (cut k p)
  have hcalc : a.mul k b =
      ⟨rescale 1 unit q,up (a.error*b.cap+mass a.poly*b.error+mass (tail k p)) unit+q.length⟩ := by
    simp [Model.mul, ← lowProduct_compiled, lowProduct_eq, highProductMass_eq, p, q]
  rw [hcalc]
  have hp := product_valid (q := b.poly) ha.1
  have hq : Valid q := compact_valid (cut_valid hp)
  have hu : (0 : ℤ) < unit := by norm_num [unit]
  refine ⟨rescale_valid hq, ?_, ?_⟩
  · exact add_nonneg (up_nonneg (add_nonneg (add_nonneg
      (mul_nonneg ha.2.1 (add_nonneg (mass_nonneg _) hb.2.1))
      (mul_nonneg (mass_nonneg _) hb.2.1)) (mass_nonneg _)) hu) (by positivity)
  have hmodel : |u*v-eval a.poly box.x*eval b.poly box.x| ≤
      (amount a.error*amount b.cap+amount (mass a.poly)*amount b.error)*box.size := by
    rw [show u*v-eval a.poly box.x*eval b.poly box.x =
      (u-eval a.poly box.x)*v+eval a.poly box.x*(v-eval b.poly box.x) by ring]
    have hleft := mul_le_mul ha.2.2 hb.cap_all (abs_nonneg _) (mul_nonneg (amount_nonneg ha.2.1) box.nonneg)
    have hright := mul_le_mul (eval_bound ha.1 box.nonneg box.le_one box.bound) hb.2.2
      (abs_nonneg _) (by exact mul_nonneg (amount_nonneg (mass_nonneg _)) box.nonneg)
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_mul]
    refine (add_le_add hleft hright).trans ?_
    have h := mul_le_mul_of_nonneg_left (mul_le_of_le_one_right box.nonneg box.le_one)
      (mul_nonneg (amount_nonneg (mass_nonneg a.poly)) (amount_nonneg hb.2.1))
    change _ ≤ (amount a.error*amount b.cap+amount (mass a.poly)*amount b.error)*box.size
    rw [show (amount a.error*box.size*amount b.cap+
      ((mass a.poly : ℝ)/unit*box.size)*(amount b.error*box.size)) =
      amount a.error*amount b.cap*box.size+
        (amount (mass a.poly)*amount b.error)*(box.size*box.size) by unfold amount; ring, add_mul]
    exact add_le_add_right h _
  have hround := rescale_error 1 unit hu hq box.nonneg box.le_one box.bound
  have htail := rawEval_bound (tail_valid (k := k) hp) box.nonneg box.le_one box.bound
  have hsum := eval_split k p box.x
  rw [product_eval] at hsum
  have hs : rawEval q box.x = rawEval (cut k p) box.x := compact_eval _ _
  have hpoly : |eval a.poly box.x*eval b.poly box.x-eval (rescale 1 unit q) box.x| ≤
      ((mass (tail k p) : ℝ)/unit/unit+amount q.length)*box.size := by
    rw [show eval a.poly box.x*eval b.poly box.x-eval (rescale 1 unit q) box.x =
      (rawEval (tail k p) box.x/unit+
        (rawEval q box.x/unit-rawEval (rescale 1 unit q) box.x))/unit by
      unfold eval
      field_simp
      nlinarith only [hs, hsum]]
    rw [abs_div, abs_of_pos unit_pos]
    apply (div_le_iff₀ unit_pos).2
    refine (abs_add_le _ _).trans ?_
    have h0 : |rawEval (tail k p) box.x/unit| ≤ ((mass (tail k p) : ℝ)/unit)*box.size := by
      rw [abs_div, abs_of_pos unit_pos, div_mul_eq_mul_div]
      exact (div_le_div_iff_of_pos_right unit_pos).2 htail
    have h1 : |rawEval q box.x/unit-rawEval (rescale 1 unit q) box.x| ≤ (q.length : ℝ)*box.size := by
      rw [abs_sub_comm]; simpa only [Int.cast_one, one_div_mul_eq_div] using hround
    exact (add_le_add h0 h1).trans_eq (by unfold amount; push_cast; field_simp [unit_pos.ne'])
  refine (abs_sub_le _ (eval a.poly box.x*eval b.poly box.x) _).trans
    ((add_le_add hmodel hpoly).trans ?_)
  have hup := up_mul (a.error*b.cap+mass a.poly*b.error+mass (tail k p)) 1
  rw [one_mul] at hup
  have h := mul_le_mul_of_nonneg_right hup box.nonneg
  change _ ≤ amount (up _ unit+(q.length : ℤ))*box.size
  rw [amount_add, add_mul]
  unfold amount at *
  push_cast at h ⊢
  have hh := add_le_add_right h ((q.length : ℝ)/unit*box.size)
  convert hh using 1 <;> dsimp [p] <;> ring

end BDRS.ReducedFourThree.Taylor

namespace BDRS.ReducedFourThree.Taylor

def Model.divide (k : ℕ) (a b : Model) : Option Model :=
  if b.cap < unit then
    let (s, _) := (List.range (k-2)).foldl (fun (s, t) _ =>
      let t' := (t.mul k b).neg
      (s.add t', t')) (a,a)
    some ⟨s.poly,s.error+up (a.cap*b.cap^(k-1)) (unit^(k-2)*(unit-b.cap))⟩
  else none

lemma Model.divide_sound {k : ℕ} (hk : 2 ≤ k) {a b m : Model} {box : Domain} {u v : ℝ}
    (ha : a.Contains box u) (hb : b.Contains box v) (hm : a.divide k b = some m) :
    m.Contains box (u/(1+v)) := by
  unfold Model.divide at hm
  split at hm
  next hc =>
    injection hm with hm
    subst m
    let f := fun (p : Model × Model) (_ : ℕ) =>
      let t := ((p.2).mul k b).neg
      (p.1.add t,t)
    let g := fun n => (List.range n).foldl f (a,a)
    let H := fun n => ∑ j ∈ Finset.range (n+1), u*(-v)^j
    have hg (n : ℕ) : (g n).1.Contains box (H n) ∧ (g n).2.Contains box (u*(-v)^n) := by
      induction n with
      | zero => simpa [g, H] using And.intro ha ha
      | succ n ih =>
        have ht := Model.neg_sound (Model.mul_sound k ih.2 hb)
        have he : -(u*(-v)^n*v) = u*(-v)^(n+1) := by rw [pow_succ]; ring
        rw [he] at ht
        have hs := Model.add_sound ih.1 ht
        have hs' : H (n+1) = H n+u*(-v)^(n+1) := Finset.sum_range_succ _ _
        simpa only [g, List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil, f, hs']
          using And.intro hs ht
    let n := k-2
    let s := (g n).1
    have hs : s.Contains box (H n) := (hg n).1
    have hab : 0 ≤ amount a.cap := amount_nonneg (add_nonneg (mass_nonneg _) ha.2.1)
    have hbb : 0 ≤ amount b.cap := amount_nonneg (add_nonneg (mass_nonneg _) hb.2.1)
    have hcn : amount b.cap < 1 := by
      apply (div_lt_iff₀ unit_pos).2
      simpa using (show (b.cap : ℝ) < (unit : ℝ) by exact_mod_cast hc)
    have hv : 0 < 1+v := by linarith [(abs_le.mp hb.cap_all).1]
    have hv' : 0 < 1-amount b.cap := by linarith
    have hd : 0 < unit^n*(unit-b.cap) :=
      mul_pos (pow_pos (by norm_num [unit]) _) (sub_pos.mpr hc)
    have hgeom (l : ℕ) : (1+v)*H l = u-u*(-v)^(l+1) := by
      induction l with
      | zero => simp [H]; ring
      | succ l ih =>
        rw [show H (l+1) = H l+u*(-v)^(l+1) from Finset.sum_range_succ _ _, mul_add, ih, pow_succ]
        ring
    have hrem : u/(1+v)-H n = u*(-v)^(n+1)/(1+v) := by
      apply (eq_div_iff hv.ne').2
      rw [sub_mul, div_mul_cancel₀ _ hv.ne', mul_comm (H n), hgeom]
      ring
    have hbup : amount a.cap*amount b.cap^(n+1)/(1-amount b.cap) ≤
        amount (up (a.cap*b.cap^(n+1)) (unit^n*(unit-b.cap))) := by
      apply (le_div_iff₀ unit_pos).2
      refine Eq.trans_le ?_ (le_up _ _ hd)
      push_cast
      unfold amount
      have hnz : (unit : ℝ)-b.cap ≠ 0 := by exact_mod_cast (sub_pos.mpr hc).ne'
      rw [show 1-(b.cap : ℝ)/unit = ((unit : ℝ)-b.cap)/unit by
        field_simp [unit_pos.ne'], div_pow, pow_succ (unit : ℝ) n]
      have hp := pow_ne_zero n unit_pos.ne'
      field_simp [unit_pos.ne', hp, hnz]
    have htail : |u/(1+v)-H n| ≤
        amount (up (a.cap*b.cap^(n+1)) (unit^n*(unit-b.cap)))*box.size := by
      rw [hrem, abs_div, abs_of_pos hv, abs_mul, abs_pow, abs_neg]
      calc
        _ ≤ amount a.cap*box.size*amount b.cap^(n+1)/(1-amount b.cap) :=
          div_le_div₀ (mul_nonneg (mul_nonneg hab box.nonneg) (pow_nonneg hbb _)) (mul_le_mul ha.cap
            (pow_le_pow_left₀ (abs_nonneg _) hb.cap_all _) (by positivity)
            (mul_nonneg hab box.nonneg)) hv' (by linarith [(abs_le.mp hb.cap_all).1])
        _ ≤ _ := by
          rw [show amount a.cap*box.size*amount b.cap^(n+1)/(1-amount b.cap) =
            (amount a.cap*amount b.cap^(n+1)/(1-amount b.cap))*box.size by ring]
          exact mul_le_mul_of_nonneg_right hbup box.nonneg
    have hn : n+1 = k-1 := by dsimp [n]; omega
    refine ⟨hs.1, add_nonneg hs.2.1 (up_nonneg ?_ (by simpa [n] using hd)), ?_⟩
    · exact mul_nonneg (add_nonneg (mass_nonneg _) ha.2.1)
        (pow_nonneg (add_nonneg (mass_nonneg _) hb.2.1) _)
    · have hh := (abs_sub_le _ (H n) _).trans (add_le_add htail hs.2.2)
      simpa only [hn, add_comm, amount_add, add_mul, s, g, n, f] using hh
  next => cases hm

end BDRS.ReducedFourThree.Taylor
