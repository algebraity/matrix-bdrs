import A34FrameData
import A34Chain
import A34Contract

/-! # Computable frame checks and their soundness -/

namespace BDRS.A34
noncomputable section
open Iv Matrix
attribute [local irreducible] U

def qI (q : ℚ) : Iv := qIv q.num q.den
lemma mem_qI (q : ℚ) : Mem (qI q) (q : ℝ) := by
  have := mem_qIv q.num q.den (by exact_mod_cast q.pos)
  unfold qI; convert this using 1
  rw [Rat.cast_def]; push_cast; rfl

def blkQ : Fin 4 → Fin 4 → ℚ := ![![fa1, fb1, 0, 0], ![-fb1, fa1, 0, 0], ![0, 0, fa2, fb2], ![0, 0, -fb2, fa2]]

def mmI (X Y : Fin 4 → Fin 4 → Iv) (i j : Fin 4) : Iv :=
  Iv.add (Iv.add (Iv.add (Iv.mul (X i 0) (Y 0 j)) (Iv.mul (X i 1) (Y 1 j))) (Iv.mul (X i 2) (Y 2 j)))
    (Iv.mul (X i 3) (Y 3 j))

def AI : Fin 4 → Fin 4 → Iv := fun i j => qI (frA i j)
def BI : Fin 4 → Fin 4 → Iv := fun i j => qI (frAi i j)
def JI (e : Enc) : Fin 4 → Fin 4 → Iv := fun i h => (e.get i).tan h
def prodI (e : Enc) : Fin 4 → Fin 4 → Iv := mmI (mmI BI (JI e)) AI
def errI (e : Enc) (i j : Fin 4) : Iv := Iv.sub (prodI e i j) (qI (blkQ i j))

def sum16 (f : Fin 4 → Fin 4 → Int) : Int :=
  (f 0 0 + f 0 1 + f 0 2 + f 0 3) + (f 1 0 + f 1 1 + f 1 2 + f 1 3) +
  (f 2 0 + f 2 1 + f 2 2 + f 2 3) + (f 3 0 + f 3 1 + f 3 2 + f 3 3)

def frobOk (e : Enc) : Bool :=
  decide (sum16 (fun i j => magn (errI e i j) * magn (errI e i j)) * (feb.den : Int) ^ 2 ≤ feb.num ^ 2 * U ^ 2)

def ctr : Fin 4 → Int := ![7395100173526095423478404042138874425849862484622531761042639430904713623797744603986257293876277708297772059057696149648609380439232682264876167229285714019825514485691923127132139241274471607491438574025396950877366598899252162437897222477272028427651092287997039383731, 407491601526702772536864323883865484874987488375289996839934692516382386582661397408866317992548626021930477772878664019331883737098361421832522778481891571762875449731902064177083384505848924207539730972150015091535323059505767878655630778814225535142612859457770094083, 14936734237254659424949282831345666333538003358258689110014609659426335828015861066625260525930068392350671395139916344789421145323390742250567410968247650899874111592592208544423243716086780298048612437079125770353939347999725999126658678770778987715074421681846116192278, 4117817799076948029122654151443430892391083538984366357649275273520229149215372762378606841245192883986089986456108724084620071086651960993073853328919005096763079727277215559214798232523541483431499836021419577238247739612087504055865525452838062369321686355283118411560]

def driftQ : ℚ := (1 - (fmb + feb)) * frho / 2
def dvI (e : Enc) (c : Fin 4 → Int) (i : Fin 4) : Iv :=
  let d := fun k : Fin 4 => Iv.sub (e.get k).v ⟨c k, c k⟩
  Iv.add (Iv.add (Iv.add (Iv.mul (BI i 0) (d 0)) (Iv.mul (BI i 1) (d 1))) (Iv.mul (BI i 2) (d 2)))
    (Iv.mul (BI i 3) (d 3))
def driftOk (e : Enc) (c : Fin 4 → Int) : Bool :=
  decide ((magn (dvI e c 0) ^ 2 + magn (dvI e c 1) ^ 2 + magn (dvI e c 2) ^ 2 + magn (dvI e c 3) ^ 2) *
    (driftQ.den : Int) ^ 2 ≤ driftQ.num ^ 2 * U ^ 2)

set_option maxRecDepth 100000 in
theorem frob_check : frobOk RetBx = true := by decide +kernel
set_option maxRecDepth 100000 in
theorem drift_check : driftOk RetCn ctr = true := by decide +kernel

/-! Soundness. -/

def AR : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j => (frA i j : ℝ)
def AiR : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j => (frAi i j : ℝ)

lemma mem_mmI {X Y : Fin 4 → Fin 4 → Iv} {x y : Matrix (Fin 4) (Fin 4) ℝ}
    (hx : ∀ i j, Mem (X i j) (x i j)) (hy : ∀ i j, Mem (Y i j) (y i j)) (i j : Fin 4) :
    Mem (mmI X Y i j) ((x * y) i j) := by
  rw [Matrix.mul_apply, Fin.sum_univ_four]
  exact mem_add (mem_add (mem_add (mem_mul (hx _ _) (hy _ _)) (mem_mul (hx _ _) (hy _ _)))
    (mem_mul (hx _ _) (hy _ _))) (mem_mul (hx _ _) (hy _ _))

lemma blk_eq (i j : Fin 4) : blkM (fa1 : ℝ) fb1 fa2 fb2 i j = (blkQ i j : ℝ) := by
  fin_cases i <;> fin_cases j <;> simp [blkM, blkQ]

lemma sq_le_of_mem {a : Iv} {x : ℝ} (h : Mem a x) : x ^ 2 * Ur ^ 2 ≤ ((magn a * magn a : ℤ) : ℝ) := by
  have := mem_abs_le h
  have h0 : 0 ≤ |x| * Ur := mul_nonneg (abs_nonneg _) Ur_pos.le
  push_cast
  calc x ^ 2 * Ur ^ 2 = (|x| * Ur) ^ 2 := by rw [mul_pow, sq_abs]
    _ ≤ (magn a : ℝ) ^ 2 := pow_le_pow_left₀ h0 this 2
    _ = _ := by ring

theorem frob_sound {e : Enc} (hok : frobOk e = true) {J : Matrix (Fin 4) (Fin 4) ℝ}
    (hJ : ∀ i h, Mem ((e.get i).tan h) (J i h)) :
    ∑ i, ∑ j, (AiR * J * AR - blkM (fa1 : ℝ) fb1 fa2 fb2) i j ^ 2 ≤ (feb : ℝ) ^ 2 := by
  have hU := Ur_pos
  have hP : ∀ i j, Mem (prodI e i j) ((AiR * J * AR) i j) :=
    mem_mmI (mem_mmI (fun i j => mem_qI _) hJ) (fun i j => mem_qI _)
  have hE : ∀ i j, Mem (errI e i j) ((AiR * J * AR - blkM (fa1 : ℝ) fb1 fa2 fb2) i j) := by
    intro i j; rw [Matrix.sub_apply, blk_eq]; exact mem_sub (hP i j) (mem_qI _)
  simp only [frobOk, decide_eq_true_eq] at hok
  have hs : (∑ i, ∑ j, (AiR * J * AR - blkM (fa1 : ℝ) fb1 fa2 fb2) i j ^ 2) * Ur ^ 2 ≤
      ((sum16 (fun i j => magn (errI e i j) * magn (errI e i j)) : ℤ) : ℝ) := by
    simp only [Fin.sum_univ_four, add_mul, sum16]
    push_cast
    have := fun i j => sq_le_of_mem (hE i j)
    push_cast at this
    linarith [this 0 0, this 0 1, this 0 2, this 0 3, this 1 0, this 1 1, this 1 2, this 1 3,
      this 2 0, this 2 1, this 2 2, this 2 3, this 3 0, this 3 1, this 3 2, this 3 3]
  have hq : ((sum16 (fun i j => magn (errI e i j) * magn (errI e i j)) : ℤ) : ℝ) * (feb.den : ℝ) ^ 2 ≤
      (feb.num : ℝ) ^ 2 * Ur ^ 2 := by
    have := (Int.cast_le (R := ℝ)).2 hok; push_cast at this; exact this
  have hden : (0 : ℝ) < (feb.den : ℝ) := by exact_mod_cast feb.pos
  have hfeb : (feb : ℝ) = feb.num / feb.den := by rw [Rat.cast_def]
  rw [hfeb, div_pow, le_div_iff₀ (by positivity)]
  have := mul_le_mul_of_nonneg_right hs (sq_nonneg (feb.den : ℝ))
  have h2 : (∑ i, ∑ j, (AiR * J * AR - blkM (fa1 : ℝ) fb1 fa2 fb2) i j ^ 2) * (feb.den : ℝ) ^ 2 * Ur ^ 2 ≤
      (feb.num : ℝ) ^ 2 * Ur ^ 2 := by nlinarith
  exact le_of_mul_le_mul_right h2 (by positivity)

end
end BDRS.A34
