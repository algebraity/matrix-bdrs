/-!
Integer interval checker for the scalar velocity inequality of the cross-ratio-43 proof.
A direct port of `verify_cross_ratio_43.py` with explicit guards for every precondition
used by the soundness proof. Only structural recursion is used, so the kernel can evaluate it.
-/
namespace BDRS.CR43.Checker

def U : Int := 281474976710656

structure Iv where
  lo : Int
  hi : Int
deriving Repr, DecidableEq

def cdiv (a b : Int) : Int := -((-a) / b)

def add (a b : Iv) : Iv := ⟨a.lo + b.lo, a.hi + b.hi⟩
def sub (a b : Iv) : Iv := ⟨a.lo - b.hi, a.hi - b.lo⟩
def min4 (a b c d : Int) : Int := min (min a b) (min c d)
def max4 (a b c d : Int) : Int := max (max a b) (max c d)
def mulRaw (p1 p2 p3 p4 : Int) : Iv :=
  ⟨min4 p1 p2 p3 p4 / U, cdiv (max4 p1 p2 p3 p4) U⟩
def mul (a b : Iv) : Iv := mulRaw (a.lo * b.lo) (a.lo * b.hi) (a.hi * b.lo) (a.hi * b.hi)
/-- Division by an interval with positive lower end (checked separately). -/
def dv (a b : Iv) : Iv :=
  ⟨min4 (a.lo * U / b.lo) (a.lo * U / b.hi) (a.hi * U / b.lo) (a.hi * U / b.hi),
   max4 (cdiv (a.lo * U) b.lo) (cdiv (a.lo * U) b.hi) (cdiv (a.hi * U) b.lo)
     (cdiv (a.hi * U) b.hi)⟩
def absv (x : Iv) : Iv := ⟨max 0 (max x.lo (-x.hi)), max (-x.lo) x.hi⟩
def sqAbs (n : Iv) : Iv := mul n n
def sq (x : Iv) : Iv := sqAbs (absv x)
def divInt (x : Iv) (k : Int) : Iv := ⟨x.lo / k, cdiv x.hi k⟩
def imin (a b : Iv) : Iv := ⟨min a.lo b.lo, min a.hi b.hi⟩
def imax (a b : Iv) : Iv := ⟨max a.lo b.lo, max a.hi b.hi⟩
def point (c : Int) : Iv := ⟨c, c⟩

def ZERO : Iv := ⟨0, 0⟩
def ONE : Iv := ⟨281474976710656, 281474976710656⟩
def HALF : Iv := ⟨140737488355328, 140737488355328⟩
def TWO : Iv := ⟨562949953421312, 562949953421312⟩
def L : Iv := ⟨623467073414103, 623467073414104⟩
def BETA : Iv := ⟨239028550222689, 239028550222690⟩
def QUAD : Iv := ⟨87960930222080, 87960930222080⟩
def CUBIC : Iv := ⟨10086716151877, 10086716151878⟩
def SHIFT : Iv := ⟨382805968326492, 382805968326493⟩
def MIXA : Iv := ⟨6755399441055, 6755399441056⟩
def MIXB : Iv := ⟨274719577269600, 274719577269601⟩
def PAD : Iv := ⟨562949953421, 562949953422⟩
def PEAK : Iv := ⟨349573661533070, 349573661533078⟩
def PSPEAK : Iv := ⟨415644715609400, 415644715609404⟩
def MARGIN : Iv := ⟨281474976710, 281474976711⟩
def ONEBETA : Iv := add ONE BETA

/-- One Taylor step: new term, and the three partial sums. -/
def taylorLoop (red : Iv) : Nat → Int → Iv → Iv → Iv → Iv → Iv × Iv × Iv
  | 0, _, _, e, f, s => (e, f, s)
  | n+1, i, term, e, f, s =>
    let t := divInt (mul red term) i
    let it := divInt t (i+1)
    taylorLoop red n (i+1) t (add e t) (add f it) (add s (divInt it (i+2)))

def doubleStep (x : Iv × Iv × Iv) : Iv × Iv × Iv :=
  (sq x.1, mul HALF (mul x.2.1 (add ONE x.1)), add (mul HALF x.2.2) (divInt (sq x.2.1) 4))

def squareLoop : Nat → Iv × Iv × Iv → Iv × Iv × Iv
  | 0, x => x
  | n+1, x => squareLoop n (doubleStep x)

def widen (x : Iv) : Iv := ⟨x.lo - 1, x.hi + 1⟩

/-- Enclosures of exp(y), (exp y - 1)/y and (exp y - 1 - y)/y^2 at y = x/U. -/
def seriesAt (x : Int) : Iv × Iv × Iv :=
  let red : Iv := ⟨x / 16, cdiv x 16⟩
  let p := taylorLoop red 13 1 ONE ONE ONE HALF
  squareLoop 4 (widen p.1, widen p.2.1, widen p.2.2)

def series0 (x : Iv) : Iv := ⟨(seriesAt x.lo).1.lo, (seriesAt x.hi).1.hi⟩
def series1 (x : Iv) : Iv := ⟨(seriesAt x.lo).2.1.lo, (seriesAt x.hi).2.1.hi⟩
def series2 (x : Iv) : Iv := ⟨(seriesAt x.lo).2.2.lo, (seriesAt x.hi).2.2.hi⟩

def serOK (x : Iv) : Bool := decide (-7 * U ≤ x.lo) && decide (x.hi ≤ 7 * U)

def clampIv (x peak : Iv) : Iv :=
  imin (imax peak (imax ZERO x)) (imin L (add L x))

def maxKinetic (x : Iv) : Iv :=
  let u := clampIv x PEAK
  imax ZERO (mul BETA (mul (mul u (sub L u)) (add QUAD (mul CUBIC (sub (mul TWO u) L)))))

def maxPosSq (x : Iv) : Iv :=
  let u := clampIv x PSPEAK
  imax ZERO (dv (mul (sq u) (sub L u)) L)

def blendAt (lower upper : Iv) (c : Int) : Iv :=
  add (mul (sub ONE (point c)) lower) (mul (point c) upper)
def blend (lower upper fr : Iv) : Iv :=
  ⟨(blendAt lower upper fr.lo).lo, (blendAt lower upper fr.hi).hi⟩

/-- Data of a cell that do not depend on the interpolation parameter. -/
structure Pre where
  va : Iv
  vb : Iv
  first : Iv
  rem : Iv
  diff : Iv
  dshift : Iv
  ok : Bool

def pre (radius a b : Iv) : Pre :=
  let s := sub a b
  let z := sub a (mul ONEBETA b)
  let oa := mul radius a
  let ob := mul radius b
  let rz := mul radius z
  let rs := mul radius s
  let first0 := mul (sq z) (series2 rz)
  let rem := mul (sq s) (series2 rs)
  let ka := mul (sq a) (add QUAD (mul CUBIC oa))
  let kb := mul (sq b) (add QUAD (mul CUBIC ob))
  let limits := add (mul MIXA (maxPosSq oa)) (mul MIXB (maxPosSq ob))
  let pw := add (mul MIXA (sq (imax ZERO a))) (mul MIXB (sq (imax ZERO b)))
  let den := add limits PAD
  { va := maxKinetic oa, vb := maxKinetic ob
    first := sub first0 (mul MARGIN (add (sq a) (sq b)))
    rem := rem
    diff := mul BETA (sub kb ka)
    dshift := mul SHIFT (dv pw den)
    ok := serOK rz && serOK rs && decide (0 < den.lo) }

def evalAt (p : Pre) (arg : Iv) : Int :=
  let f := series1 arg
  (add (sub (sub p.first (mul (series0 arg) p.rem)) (mul p.diff (mul f (add ONE (mul SHIFT arg)))))
    (mul p.dshift (mul (sq arg) f))).lo

def scalarLower (radius a b fr : Iv) : Int :=
  let p := pre radius a b
  let lower := sub ZERO p.va
  let t := blend lower p.vb fr
  if !(p.ok && serOK t) then -1 else
  let direct := evalAt p t
  if 0 ≤ direct then direct else
    let tl := blend lower p.vb (point fr.lo)
    let tr := blend lower p.vb (point fr.hi)
    if !(serOK tl && serOK tr) then -1 else
    let expT := series0 t
    let nnd := imax ZERO (sub ZERO p.diff)
    let curv := add (mul nnd (add (divInt (imax ONE expT) 3) (mul SHIFT expT)))
      (mul p.dshift (mul expT (add TWO t)))
    let w := fr.hi - fr.lo
    let span := mul (point w) (add p.va p.vb)
    let corr := (divInt (mul curv (sq span)) 8).hi
    max direct (min (evalAt p tl) (evalAt p tr) - corr)

structure Cell where
  radius : Iv
  coord : Iv
  frac : Iv
deriving Repr, DecidableEq

def chartAB (fixedA : Bool) (sgn : Int) (c : Cell) : Iv × Iv :=
  if fixedA then (point (sgn * U), c.coord) else (c.coord, point (sgn * U))

def cellOK (fixedA : Bool) (sgn : Int) (c : Cell) : Bool :=
  decide (0 ≤ scalarLower c.radius (chartAB fixedA sgn c).1 (chartAB fixedA sgn c).2 c.frac)

def splitDim (c : Cell) : Nat :=
  let w0 := c.radius.hi - c.radius.lo
  let w1 := c.coord.hi - c.coord.lo
  let w2 := (c.frac.hi - c.frac.lo) / 7
  if w1 > w0 then (if w2 > w1 then 2 else 1) else (if w2 > w0 then 2 else 0)

def halves (x : Iv) : Iv × Iv := (⟨x.lo, (x.lo + x.hi) / 2⟩, ⟨(x.lo + x.hi) / 2, x.hi⟩)

def split (c : Cell) : Cell × Cell :=
  match splitDim c with
  | 0 => (⟨(halves c.radius).1, c.coord, c.frac⟩, ⟨(halves c.radius).2, c.coord, c.frac⟩)
  | 1 => (⟨c.radius, (halves c.coord).1, c.frac⟩, ⟨c.radius, (halves c.coord).2, c.frac⟩)
  | _ => (⟨c.radius, c.coord, (halves c.frac).1⟩, ⟨c.radius, c.coord, (halves c.frac).2⟩)

/-- Adaptive cover. Cells not accepted are split until the fuel runs out. -/
def cover (fixedA : Bool) (sgn : Int) : Nat → Cell → Bool
  | 0, _ => false
  | n+1, c =>
    if cellOK fixedA sgn c then true
    else cover fixedA sgn n (split c).1 && cover fixedA sgn n (split c).2

/-- Cover down to a frontier: below depth `d`, defer to the predicate `S`. -/
def coverTop (fixedA : Bool) (sgn : Int) (S : Cell → Bool) : Nat → Cell → Bool
  | 0, c => S c
  | n+1, c =>
    if cellOK fixedA sgn c then true
    else coverTop fixedA sgn S n (split c).1 && coverTop fixedA sgn S n (split c).2

/-- A plan: accept a cell, defer it to a separate theorem, or split it. -/
inductive Plan where
  | leaf : Plan
  | defer : Plan
  | node : Plan → Plan → Plan

def coverPlan (fixedA : Bool) (sgn : Int) : Plan → Cell → Bool
  | .leaf, c => cellOK fixedA sgn c
  | .defer, _ => true
  | .node l r, c => coverPlan fixedA sgn l (split c).1 && coverPlan fixedA sgn r (split c).2

def deferred : Plan → Cell → List Cell
  | .leaf, _ => []
  | .defer, c => [c]
  | .node l r, c => deferred l (split c).1 ++ deferred r (split c).2

def root : Cell := ⟨⟨0, L.hi⟩, ⟨-U, U⟩, ⟨0, U⟩⟩

/-- Counting variant, for planning only. -/
def coverCount (fixedA : Bool) (sgn : Int) : Nat → Cell → Nat
  | 0, _ => 0
  | n+1, c =>
    if cellOK fixedA sgn c then 1
    else coverCount fixedA sgn n (split c).1 + coverCount fixedA sgn n (split c).2

/-- The frontier cells at depth `d` that are not accepted above it. -/
def frontier (fixedA : Bool) (sgn : Int) : Nat → Cell → List Cell
  | 0, c => [c]
  | n+1, c =>
    if cellOK fixedA sgn c then []
    else frontier fixedA sgn n (split c).1 ++ frontier fixedA sgn n (split c).2

end BDRS.CR43.Checker
