import Ma36Tables
import Mathlib.Tactic

/-!
# Exact data of Ma's 36×6 six-cycle

Rows are indexed by `Fin 6 × Fin 6` (block `ℓ`, row `i` of the block) and columns by `Fin 6`.
The seed matrix is `K (ℓ,i) j = 2^{E ℓ (j - i)}` with Ma's exponent table `E`, the row
marginals are `w ℓ / 6`, and the column marginals are uniform. All facts below are exact rational
identities checked by the kernel.
-/

namespace BDRS.Ma36

def Eexp : Fin 6 → Fin 6 → ℕ := ![![20, 0, 18, 10, 16, 18], ![0, 21, 24, 26, 29, 16],
  ![0, 28, 3, 28, 11, 28], ![0, 0, 1, 21, 34, 10], ![3, 10, 0, 20, 26, 32], ![1, 4, 0, 1, 2, 3]]

def Kq (p : Fin 6 × Fin 6) (j : Fin 6) : ℚ := 2 ^ Eexp p.1 (j - p.2)
def rq (p : Fin 6 × Fin 6) : ℚ := wq p.1 / 6
def u1q : Fin 6 → ℚ := ![8192, 32768, 2048, 1, 4, 256]
def u2q : Fin 6 → ℚ := ![16384, 524288, 2097152, 131072, 64, 256]
def zq (j : Fin 6) : ℚ := u2q j ^ 2 / u1q j

/-- Explicit sums, which the kernel evaluates directly. -/
def s6 (f : Fin 6 → ℚ) : ℚ := f 0 + f 1 + f 2 + f 3 + f 4 + f 5
def rs (f : Fin 6 × Fin 6 → ℚ) : ℚ := s6 fun l => s6 fun i => f (l, i)

def rowSumQ (p : Fin 6 × Fin 6) : ℚ := s6 fun h => Kq p h * zq h
def piQ (p : Fin 6 × Fin 6) (j : Fin 6) : ℚ := Kq p j * zq j / rowSumQ p
def pQ (j : Fin 6) : ℚ := rs fun p => rq p * piQ p j
def JQ (j h : Fin 6) : ℚ := rs (fun p => rq p * piQ p j * piQ p h) / pQ j
def GQ (j h : Fin 6) : ℚ := JQ j h - s6 (fun k => JQ k h) / 6

/-- The matrix whose singularity characterizes an eigenvalue `t` of the rotated derivative. -/
def Mq (t : ℚ) (i j : Fin 6) : ℚ := 2 * t * Gt i (j + 1) - Gt i j - (if j = i - 2 then t ^ 2 else 0)

/-- Ma's start and the first produced direction. -/
def vq : Fin 6 → ℚ := ![1 / 4, 16, 2048, 1 / 4, 1 / 64, 1 / 32]
def Q2q : Fin 6 → ℚ := ![2, 16, 1024, 131072, 16, 1]
def Mq0 (p : Fin 6 × Fin 6) (j : Fin 6) : ℚ := Kq p j * u1q j
def colDenQ (j : Fin 6) : ℚ := rs fun p => Mq0 p j * (rq p / s6 fun h => Mq0 p h * vq h)

theorem first_step : ∀ j : Fin 6, (1 / 6) / colDenQ j = beta0Q * Q2q j := by decide +kernel
theorem beta0_pos : 0 < beta0Q := by decide +kernel
theorem u2_Q2 : ∀ j : Fin 6, u2q j = Q2q j * u1q j := by decide +kernel

theorem wq_sum : s6 wq = 1 := by decide +kernel
theorem wq_pos : ∀ l, 0 < wq l := by decide +kernel
theorem u2_rot : ∀ j : Fin 6, u2q j = 64 * u1q (j - 1) := by decide +kernel
theorem K_rot : ∀ (l i j : Fin 6), Kq (l, i + 1) (j + 1) = Kq (l, i) j := by decide +kernel
theorem sinkhorn_identity : ∀ j : Fin 6, (1 / 6) * zq j / pQ j = alphaQ * u2q (j - 1) := by
  decide +kernel
theorem alpha_pos : 0 < alphaQ := by decide +kernel
theorem G_table : ∀ j h : Fin 6, GQ j h = Gt j h := by decide +kernel

/-- An LU certificate: `L` is unit lower triangular, `U` upper triangular, and `L U = M`. -/
abbrev LUOK (L U Mm : Fin 6 → Fin 6 → ℚ) : Prop :=
  (∀ i j : Fin 6, s6 (fun k => L i k * U k j) = Mm i j) ∧ (∀ i j : Fin 6, i < j → L i j = 0) ∧
    (∀ i : Fin 6, L i i = 1) ∧ ∀ i j : Fin 6, j < i → U i j = 0

def dU (U : Fin 6 → Fin 6 → ℚ) : ℚ := U 0 0 * U 1 1 * U 2 2 * U 3 3 * U 4 4 * U 5 5

theorem lu_uLo : LUOK LuLo UuLo (Mq tuLo) := by decide +kernel
theorem lu_uHi : LUOK LuHi UuHi (Mq tuHi) := by decide +kernel
theorem lu_sLo : LUOK LsLo UsLo (Mq tsLo) := by decide +kernel
theorem lu_sHi : LUOK LsHi UsHi (Mq tsHi) := by decide +kernel
theorem sign_uLo : dU UuLo < 0 := by decide +kernel
theorem sign_uHi : 0 < dU UuHi := by decide +kernel
theorem sign_sLo : 0 < dU UsLo := by decide +kernel
theorem sign_sHi : dU UsHi < 0 := by decide +kernel

end BDRS.Ma36
