import A34Fixed
import A34Data

/-! # Computable evaluator for one BDRS step, plateau accelerations, region bounds and skips -/

namespace BDRS.A34
open Iv

/-- Enclosure of the rational `n/d` (`d > 0`). -/
def qIv (n d : Int) : Iv := ⟨n * U / d, cdiv (n * U) d⟩

def sIv : Iv := qIv TqNum (TqDen * (period : Int))
def lamIv : Iv := qIv lamqNum lamqDen
def hIv : Iv := Iv.mul lamIv sIv
def LIv : Iv := Iv.dvi ⟨50000 * U, 50000 * U⟩ hIv
def rIv (i : Fin 3) : Iv := match i with
  | 0 => qIv r0qNum r0qDen
  | 1 => qIv r1qNum r1qDen
  | 2 => Iv.sub (Iv.sub one (qIv r0qNum r0qDen)) (qIv r1qNum r1qDen)
def bIv (i : Fin 3) : Iv := match i with
  | 0 => qIv b0qNum b0qDen
  | 1 => qIv b1qNum b1qDen
  | 2 => Iv.sub (Iv.sub one (qIv b0qNum b0qDen)) (qIv b1qNum b1qDen)
def cIv (j : Fin 3) : Iv := Iv.sub (rIv j) (Iv.mul hIv (bIv j))
def crIv (j i : Fin 3) : Iv := Iv.dvi (cIv j) (rIv i)
def hrIv (i : Fin 3) : Iv := Iv.dvi hIv (rIv i)
def oAi : Fin 3 → Fin 3 := fun i => match i with | 0 => 1 | 1 => 0 | 2 => 0
def oBi : Fin 3 → Fin 3 := fun i => match i with | 0 => 2 | 1 => 2 | 2 => 1

namespace Dl
def one' : Dl := const Iv.one
def leak (a : Dl) : Dl := exp (sub a (const LIv))
def eta (d : Fin 3 → Dl) (j : Fin 3) : Dl :=
  add (leak (sub (d (oAi j)) (d j))) (leak (sub (d (oBi j)) (d j)))
def G (d w : Fin 3 → Dl) (j : Fin 3) : Dl :=
  let n := eta d j
  div (add one' (eta (fun l => sub (d l) (w l)) j)) (mul (add one' n) (add one' n))
def ex1 (m : Fin 3) (d : Fin 3 → Dl) (l : Fin 3) : Dl := if l = m then one' else exp (d l)
def ewn1 (m : Fin 3) (w : Fin 3 → Dl) (l : Fin 3) : Dl :=
  if l = m then one' else div one' (exp (w l))
def Z (m : Fin 3) (d : Fin 3 → Dl) : Dl := add (add (ex1 m d 0) (ex1 m d 1)) (ex1 m d 2)
def B (m : Fin 3) (d w : Fin 3 → Dl) : Dl :=
  add (add (mul (ex1 m d 0) (ewn1 m w 0)) (mul (ex1 m d 1) (ewn1 m w 1)))
    (mul (ex1 m d 2) (ewn1 m w 2))
def P (m : Fin 3) (d w : Fin 3 → Dl) (i : Fin 3) : Dl :=
  let z := Z m d
  div (mul (mul (ex1 m d i) (ex1 m w i)) (B m d w)) (mul z z)
def Ei (d w : Fin 3 → Dl) (i j : Fin 3) : Dl := leak (add (sub (d i) (d j)) (sub (w i) (w j)))
def leakTerms (d w : Fin 3 → Dl) (i : Fin 3) : Dl :=
  add (smul (crIv (oAi i) i) (mul (Ei d w i (oAi i)) (G d w (oAi i))))
    (smul (crIv (oBi i) i) (mul (Ei d w i (oBi i)) (G d w (oBi i))))
/-- The row load `Φ_i` in the form referenced to row `m`. -/
def Phi (m : Fin 3) (d w : Fin 3 → Dl) (i : Fin 3) : Dl :=
  add (add (smul (crIv i i) (G d w i)) (smul (hrIv i) (P m d w i))) (leakTerms d w i)
def accel (m : Fin 3) (d w : Fin 3 → Dl) (i : Fin 3) : Dl := neglog (sub one' (Phi m d w i))

/-- Referenced differences `x_l - x_m` of `(x0, x1, 0)`. -/
def rel (m : Fin 3) (x0 x1 : Dl) (l : Fin 3) : Dl :=
  if l = m then const Iv.zero else
    sub (match l with | 0 => x0 | 1 => x1 | 2 => const Iv.zero)
        (match m with | 0 => x0 | 1 => x1 | 2 => const Iv.zero)
end Dl

/-- A state enclosure `(y0, y1, v0, v1)`. -/
structure Enc where
  y0 : Dl
  y1 : Dl
  v0 : Dl
  v1 : Dl
deriving DecidableEq, Repr

/-- One exact BDRS step, referenced to row `m`. -/
def stepEnc (m : Fin 3) (e : Enc) : Enc :=
  let d := Dl.rel m e.y0 e.y1
  let w := Dl.rel m e.v0 e.v1
  let A2 := Dl.accel m d w 2
  let a0 := Dl.sub (Dl.accel m d w 0) A2
  let a1 := Dl.sub (Dl.accel m d w 1) A2
  let v0 := Dl.add e.v0 a0
  let v1 := Dl.add e.v1 a1
  ⟨Dl.add e.y0 v0, Dl.add e.y1 v1, v0, v1⟩

def stepsEnc : List (Fin 3) → Enc → Enc
  | [], e => e
  | m :: ms, e => stepsEnc ms (stepEnc m e)

def Enc.ok (e : Enc) : Bool := !e.y0.bad && !e.y1.bad && !e.v0.bad && !e.v1.bad

end BDRS.A34
