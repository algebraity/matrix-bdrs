import A34Eval
import A34Dual
import Cycle

/-! # The real 3×4 model: kernel, marginals, BDRS row map, and the referenced form -/

namespace BDRS.A34
noncomputable section
open BDRS.Cycle

def qR (n d : Int) : ℝ := (n : ℝ) / d
def sR : ℝ := qR TqNum TqDen / (period : ℝ)
def lamR : ℝ := qR lamqNum lamqDen
def hR : ℝ := lamR * sR
def LR : ℝ := 50000 / hR
def rR : Fin 3 → ℝ :=
  ![qR r0qNum r0qDen, qR r1qNum r1qDen, 1 - qR r0qNum r0qDen - qR r1qNum r1qDen]
def bR : Fin 3 → ℝ :=
  ![qR b0qNum b0qDen, qR b1qNum b1qDen, 1 - qR b0qNum b0qDen - qR b1qNum b1qDen]

/-- `K = [I | 1]` with every zero replaced by `exp(-50000/h)`. -/
def Kmat : Fin 3 → Fin 4 → ℝ :=
  fun i j => if (j : ℕ) = 3 ∨ (j : ℕ) = (i : ℕ) then 1 else Real.exp (-LR)
def cR : Fin 4 → ℝ := ![rR 0 - hR * bR 0, rR 1 - hR * bR 1, rR 2 - hR * bR 2, hR]

/-- Column factor produced by row potentials `x`. -/
def qcol (x : Fin 3 → ℝ) (j : Fin 4) : ℝ := cR j / ∑ i, Kmat i j * Real.exp (x i)
/-- Next row potentials from current `x` and previous `xp`. -/
def rowNext (x xp : Fin 3 → ℝ) (i : Fin 3) : ℝ :=
  Real.log (rR i / rowDen Kmat (fun j => qcol x j ^ 2 / qcol xp j) i)


/-- The referenced form of the row load, with `d = x - x_m`, `w = v - v_m`. -/
def leakR (a : ℝ) : ℝ := Real.exp (a - LR)
def etaR (d : Fin 3 → ℝ) (j : Fin 3) : ℝ := leakR (d (oAi j) - d j) + leakR (d (oBi j) - d j)
def GR (d w : Fin 3 → ℝ) (j : Fin 3) : ℝ :=
  (1 + etaR (fun l => d l - w l) j) / ((1 + etaR d j) * (1 + etaR d j))
def ZR (d : Fin 3 → ℝ) : ℝ := Real.exp (d 0) + Real.exp (d 1) + Real.exp (d 2)
def BR (d w : Fin 3 → ℝ) : ℝ :=
  Real.exp (d 0) * (1 / Real.exp (w 0)) + Real.exp (d 1) * (1 / Real.exp (w 1)) +
    Real.exp (d 2) * (1 / Real.exp (w 2))
def PR (d w : Fin 3 → ℝ) (i : Fin 3) : ℝ :=
  Real.exp (d i) * Real.exp (w i) * BR d w / (ZR d * ZR d)
def ER (d w : Fin 3 → ℝ) (i j : Fin 3) : ℝ := leakR ((d i - d j) + (w i - w j))
def PhiR (d w : Fin 3 → ℝ) (i : Fin 3) : ℝ :=
  cR i.castSucc / rR i * GR d w i + hR / rR i * PR d w i +
    (cR (oAi i).castSucc / rR i * (ER d w i (oAi i) * GR d w (oAi i)) +
    cR (oBi i).castSucc / rR i * (ER d w i (oBi i) * GR d w (oBi i)))

@[simp] lemma oAi_0 : oAi 0 = 1 := rfl
@[simp] lemma oAi_1 : oAi 1 = 0 := rfl
@[simp] lemma oAi_2 : oAi 2 = 0 := rfl
@[simp] lemma oBi_0 : oBi 0 = 2 := rfl
@[simp] lemma oBi_1 : oBi 1 = 2 := rfl
@[simp] lemma oBi_2 : oBi 2 = 1 := rfl

lemma Kmat_apply (i : Fin 3) (j : Fin 4) : Kmat i j =
    if (j : ℕ) = 3 ∨ (j : ℕ) = (i : ℕ) then 1 else Real.exp (-LR) := rfl


/-- Anchor column sums. -/
def Dcol (x : Fin 3 → ℝ) (j : Fin 4) : ℝ := ∑ i, Kmat i j * Real.exp (x i)

lemma etaR_shift (x : Fin 3 → ℝ) (c : ℝ) (j : Fin 3) :
    etaR (fun l => x l - c) j = etaR x j := by
  simp only [etaR]; ring_nf

lemma Dcol_anchor (x : Fin 3 → ℝ) (j : Fin 3) :
    Dcol x j.castSucc = Real.exp (x j) * (1 + etaR x j) := by
  fin_cases j <;>
  · simp only [Dcol, Fin.sum_univ_three, Kmat_apply, etaR, leakR, oAi_0, oAi_1, oAi_2, oBi_0,
      oBi_1, oBi_2]
    norm_num [Real.exp_sub, Real.exp_add, Real.exp_neg]
    field_simp
    ring

lemma Dcol_weak (x : Fin 3 → ℝ) : Dcol x 3 = Real.exp (x 0) + Real.exp (x 1) + Real.exp (x 2) := by
  simp [Dcol, Fin.sum_univ_three, Kmat_apply]

lemma qq (x xp : Fin 3 → ℝ) (j : Fin 4) :
    qcol x j ^ 2 / qcol xp j = cR j * Dcol xp j / Dcol x j ^ 2 := by
  simp only [qcol, Dcol]
  by_cases hc : cR j = 0
  · simp [hc]
  · field_simp



def xOf (σ : E4) : Fin 3 → ℝ := ![σ 0, σ 1, 0]
def vOf (σ : E4) : Fin 3 → ℝ := ![σ 2, σ 3, 0]
/-- The exact BDRS step on reduced states `(y0, y1, v0, v1)`: row potentials relative to
row 2 and their increments. -/
def stepR (σ : E4) : E4 :=
  let n := rowNext (xOf σ) (fun l => xOf σ l - vOf σ l)
  ![n 0 - n 2, n 1 - n 2, n 0 - n 2 - σ 0, n 1 - n 2 - σ 1]

end
end BDRS.A34
