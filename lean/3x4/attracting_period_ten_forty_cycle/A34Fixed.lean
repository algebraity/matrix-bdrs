/-!
# Fixed-point interval and first-order dual arithmetic (computable)

An interval `⟨lo, hi⟩` of integers stands for `[lo/U, hi/U]` with `U = 2^768`.
A dual `Dl` carries a value interval, four tangent intervals and a `bad` flag; a
flagged dual asserts nothing. Only structural recursion is used, so the kernel can
evaluate everything with `decide +kernel`.
-/
namespace BDRS.A34

def U : Int := 1552518092300708935148979488462502555256886017116696611139052038026050952686376886330878408828646477950487730697131073206171580044114814391444287275041181139204454976020849905550265285631598444825262999193716468750892846853816057856

structure Iv where
  lo : Int
  hi : Int
deriving DecidableEq, Repr

def cdiv (a b : Int) : Int := -((-a) / b)
def iabs (a : Int) : Int := if a < 0 then -a else a

namespace Iv
def add (a b : Iv) : Iv := ⟨a.lo + b.lo, a.hi + b.hi⟩
def sub (a b : Iv) : Iv := ⟨a.lo - b.hi, a.hi - b.lo⟩
def neg (a : Iv) : Iv := ⟨-a.hi, -a.lo⟩
def min4 (a b c d : Int) : Int := min (min a b) (min c d)
def max4 (a b c d : Int) : Int := max (max a b) (max c d)
def mul (a b : Iv) : Iv :=
  let p1 := a.lo * b.lo
  let p2 := a.lo * b.hi
  let p3 := a.hi * b.lo
  let p4 := a.hi * b.hi
  ⟨min4 p1 p2 p3 p4 / U, cdiv (max4 p1 p2 p3 p4) U⟩
/-- Division; sound when `0 < b.lo`. -/
def dvi (a b : Iv) : Iv :=
  let x := a.lo * U
  let y := a.hi * U
  ⟨min4 (x / b.lo) (x / b.hi) (y / b.lo) (y / b.hi),
   max4 (cdiv x b.lo) (cdiv x b.hi) (cdiv y b.lo) (cdiv y b.hi)⟩
/-- Division by a positive integer. -/
def divn (a : Iv) (k : Int) : Iv := ⟨a.lo / k, cdiv a.hi k⟩
/-- Square of a nonnegative quantity. -/
def sqPos (a : Iv) : Iv := let l := max a.lo 0; ⟨l * l / U, cdiv (a.hi * a.hi) U⟩
def one : Iv := ⟨U, U⟩
def zero : Iv := ⟨0, 0⟩
def magn (a : Iv) : Int := max (iabs a.lo) (iabs a.hi)

/-- Taylor partial sums of `exp u`: after the loop, `s` encloses `∑_{k<i+n} u^k/k!`. -/
def taylorLoop (u : Iv) : Nat → Int → Iv → Iv → Iv
  | 0, _, _, s => s
  | n+1, i, term, s =>
    let t := divn (mul term u) i
    taylorLoop u n (i+1) t (add s t)

def sqLoop : Nat → Iv → Iv
  | 0, s => s
  | n+1, s => sqLoop n (sqPos s)

/-- Enclosure of `exp (x/U)` for `|x| ≤ 1024 U`. -/
def expPt (x : Int) : Iv :=
  let u : Iv := ⟨x / 1048576, cdiv x 1048576⟩
  let s := taylorLoop u 59 1 one one
  sqLoop 20 ⟨max (s.lo - 1) 0, s.hi + 1⟩

def expOk (a : Iv) : Bool := decide (a.hi ≤ 1024 * U)
def expIv (a : Iv) : Iv :=
  ⟨if a.lo ≤ -600 * U then 0 else (expPt a.lo).lo,
   if a.hi ≤ -600 * U then 1 else (expPt a.hi).hi⟩

/-- Partial sums `∑_{k=1}^{i-1+n} y^k/k` at a point `y`. -/
def logLoop (y : Iv) : Nat → Int → Iv → Iv → Iv
  | 0, _, _, s => s
  | n+1, k, term, s =>
    let t := mul term y
    logLoop y n (k+1) t (add s (divn t k))

def neglogPt (y : Int) : Iv :=
  let s := logLoop ⟨y, y⟩ 13 1 one zero
  ⟨s.lo - 1, s.hi + 1⟩

def logBound : Int := U / 1152921504606846976
def neglogOk (a : Iv) : Bool := decide (iabs a.lo ≤ logBound ∧ iabs a.hi ≤ logBound)
/-- Enclosure of `-log(1 - y)` for `|y| ≤ 2^-60`. -/
def neglogIv (a : Iv) : Iv := ⟨(neglogPt a.lo).lo, (neglogPt a.hi).hi⟩
end Iv

structure Dl where
  bad : Bool
  v : Iv
  t0 : Iv
  t1 : Iv
  t2 : Iv
  t3 : Iv
deriving DecidableEq, Repr

namespace Dl
open Iv
def tan (d : Dl) : Fin 4 → Iv := fun h => match h with
  | 0 => d.t0 | 1 => d.t1 | 2 => d.t2 | 3 => d.t3

def const (a : Iv) : Dl := ⟨false, a, zero, zero, zero, zero⟩
def map2 (bad : Bool) (v : Iv) (f : Iv → Iv → Iv) (a b : Dl) : Dl :=
  ⟨bad, v, f a.t0 b.t0, f a.t1 b.t1, f a.t2 b.t2, f a.t3 b.t3⟩
def add (a b : Dl) : Dl := map2 (a.bad || b.bad) (Iv.add a.v b.v) Iv.add a b
def sub (a b : Dl) : Dl := map2 (a.bad || b.bad) (Iv.sub a.v b.v) Iv.sub a b
def neg (a : Dl) : Dl := ⟨a.bad, Iv.neg a.v, Iv.neg a.t0, Iv.neg a.t1, Iv.neg a.t2, Iv.neg a.t3⟩
def mul (a b : Dl) : Dl :=
  map2 (a.bad || b.bad) (Iv.mul a.v b.v) (fun x y => Iv.add (Iv.mul a.v y) (Iv.mul x b.v)) a b
def div (a b : Dl) : Dl :=
  let q := Iv.dvi a.v b.v
  map2 (a.bad || b.bad || !decide (0 < b.v.lo)) q
    (fun x y => Iv.dvi (Iv.sub x (Iv.mul q y)) b.v) a b
/-- Scale by a constant interval. -/
def smul (c : Iv) (a : Dl) : Dl :=
  ⟨a.bad, Iv.mul c a.v, Iv.mul c a.t0, Iv.mul c a.t1, Iv.mul c a.t2, Iv.mul c a.t3⟩
def exp (a : Dl) : Dl :=
  let e := expIv a.v
  ⟨a.bad || !expOk a.v, e, Iv.mul e a.t0, Iv.mul e a.t1, Iv.mul e a.t2, Iv.mul e a.t3⟩
/-- `-log(1 - a)`. -/
def neglog (a : Dl) : Dl :=
  let den := Iv.sub one a.v
  ⟨a.bad || !neglogOk a.v || !decide (0 < den.lo), neglogIv a.v,
    Iv.dvi a.t0 den, Iv.dvi a.t1 den, Iv.dvi a.t2 den, Iv.dvi a.t3 den⟩
end Dl
end BDRS.A34
