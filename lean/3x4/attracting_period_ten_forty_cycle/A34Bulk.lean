import A34Eval

/-! # Computable region bounds and long plateau skips -/

namespace BDRS.A34
open Iv

def GAPc : Int := 650
def SPRc : Int := 100000000000000000000000000000000000000000
def Wc : Int := 40

def ind (b : Bool) : Iv := if b then Iv.one else Iv.zero
def two : Iv := ⟨2 * U, 2 * U⟩

/-- `1 - h (b_i - [i = m]) / r_i`, the plateau load. -/
def platPhi (m i : Fin 3) : Iv :=
  Iv.sub Iv.one (Iv.dvi (Iv.mul hIv (Iv.sub (bIv i) (ind (decide (i = m))))) (rIv i))
def platArg (m i : Fin 3) : Iv := Iv.dvi (Iv.mul hIv (Iv.sub (bIv i) (ind (decide (i = m))))) (rIv i)
def aPlat (m : Fin 3) (k : Fin 3) : Iv := Iv.sub (neglogIv (platArg m k)) (neglogIv (platArg m 2))
def platOk (m : Fin 3) : Bool := neglogOk (platArg m 0) && neglogOk (platArg m 1) && neglogOk (platArg m 2)

namespace Dl
/-- Coordinate variable `x_l - x_m` (or `v_l - v_m`) over the guard region. -/
def regVar (m l : Fin 3) (lo hi : Int) (vel : Bool) : Dl :=
  let c : Fin 3 → Iv := fun k => ind (decide (l = k)) |>.sub (ind (decide (m = k)))
  if vel then ⟨false, ⟨lo, hi⟩, Iv.zero, Iv.zero, c 0, c 1⟩
  else ⟨false, ⟨lo, hi⟩, c 0, c 1, Iv.zero, Iv.zero⟩

def Gm1 (d w : Fin 3 → Dl) (j : Fin 3) : Dl :=
  let n := eta d j
  div (sub (sub (eta (fun l => sub (d l) (w l)) j) (smul two n)) (mul n n))
    (mul (add one' n) (add one' n))
def Pdev (m : Fin 3) (d w : Fin 3 → Dl) (i : Fin 3) : Dl :=
  if i = m then
    let a := oAi m
    let b := oBi m
    let s := add (ex1 m d a) (ex1 m d b)
    let z := Z m d
    div (sub (sub (add (mul (ex1 m d a) (ewn1 m w a)) (mul (ex1 m d b) (ewn1 m w b))) (smul two s))
      (mul s s)) (mul z z)
  else P m d w i
def Dev (m : Fin 3) (d w : Fin 3 → Dl) (i : Fin 3) : Dl :=
  add (add (smul (crIv i i) (Gm1 d w i)) (smul (hrIv i) (Pdev m d w i))) (leakTerms d w i)
def delta (m : Fin 3) (d w : Fin 3 → Dl) (i : Fin 3) : Dl :=
  neglog (neg (div (Dev m d w i) (const (platPhi m i))))
end Dl

/-- Region evaluation of the plateau error `δ_k - δ_2`, `k = 0, 1`. -/
def regionDuals (m : Fin 3) : Dl × Dl :=
  let d : Fin 3 → Dl := fun l => if l = m then Dl.const Iv.zero else
    Dl.regVar m l (-SPRc * U) (-GAPc * U) false
  let w : Fin 3 → Dl := fun l => if l = m then Dl.const Iv.zero else
    Dl.regVar m l (-Wc * U) (Wc * U) true
  let d2 := Dl.delta m d w 2
  (Dl.sub (Dl.delta m d w 0) d2, Dl.sub (Dl.delta m d w 1) d2)

def tanMax (a : Dl) : Int := max (max (magn a.t0) (magn a.t1)) (max (magn a.t2) (magn a.t3))
/-- `(ok, ε, ε')`: bounds (in units) on the plateau error and on its partial derivatives. -/
def regionBound (m : Fin 3) : Bool × Int × Int :=
  let r := regionDuals m
  (!r.1.bad && !r.2.bad && platOk m, max (magn r.1.v) (magn r.2.v), max (tanMax r.1) (tanMax r.2))

/-- Lower bound of `g0 + n*sp + n^2*ac` over real `n ∈ [0, N]`. -/
def lowQ (g0 sp ac N : Int) : Int :=
  let b := min g0 (g0 + N * sp + N * N * ac)
  if 0 < ac ∧ sp < 0 ∧ -sp ≤ 2 * ac * N then min b (g0 - cdiv (sp * sp) (4 * ac)) else b

/-- Lower bound over `n ∈ [0,N]` of `g + n dv + n(n+1)/2 da` for `g, dv, da` in the intervals. -/
def pathLow (g dv da : Iv) (N : Int) : Int :=
  lowQ g.lo ((2 * dv.lo + da.lo) / 2) (da.lo / 2) N

def ycoord (e : Enc) (l : Fin 3) : Iv := match l with | 0 => e.y0.v | 1 => e.y1.v | 2 => Iv.zero
def vcoord (e : Enc) (l : Fin 3) : Iv := match l with | 0 => e.v0.v | 1 => e.v1.v | 2 => Iv.zero
def acoord (m : Fin 3) (l : Fin 3) : Iv := match l with | 0 => aPlat m 0 | 1 => aPlat m 1 | 2 => Iv.zero
def scaleN (a : Iv) (N : Int) : Iv := ⟨a.lo * N, a.hi * N⟩
def pad (a : Iv) (e : Int) : Iv := ⟨a.lo - e, a.hi + e⟩

/-- Guard check for the loser `l` along the predicted path, with tube radii `ex`, `ev`. -/
def guardOk (m l : Fin 3) (e : Enc) (N ex ev : Int) : Bool :=
  let g := Iv.sub (ycoord e m) (ycoord e l)
  let dv := Iv.sub (vcoord e m) (vcoord e l)
  let da := Iv.sub (acoord m m) (acoord m l)
  let w0 := Iv.sub (vcoord e l) (vcoord e m)
  let wN := Iv.add w0 (scaleN (Iv.neg da) N)
  decide (GAPc * U + 2 * ex ≤ pathLow g dv da N) &&
  decide (SPRc * U ≥ -pathLow (Iv.neg g) (Iv.neg dv) (Iv.neg da) N + 2 * ex) &&
  decide (magn w0 + 2 * ev ≤ Wc * U) && decide (magn wN + 2 * ev ≤ Wc * U)

def tanMag (d : Dl) (h : Fin 4) : Int := magn (d.tan h)
/-- Sum over the state of predicted tangent magnitudes along the skip. -/
def tanLoad (e : Enc) (N : Int) (h : Fin 4) : Int :=
  tanMag e.y0 h + tanMag e.y1 h + (N + 1) * (tanMag e.v0 h + tanMag e.v1 h)

def bad4 (e : Enc) : Enc :=
  ⟨{ e.y0 with bad := true }, { e.y1 with bad := true }, { e.v0 with bad := true },
   { e.v1 with bad := true }⟩

def advY (y v : Dl) (a : Iv) (N T2 ex Ey : Int) : Dl :=
  ⟨y.bad || v.bad, pad (Iv.add (Iv.add y.v (scaleN v.v N)) (scaleN a T2)) ex,
   pad (Iv.add y.t0 (scaleN v.t0 N)) Ey, pad (Iv.add y.t1 (scaleN v.t1 N)) Ey,
   pad (Iv.add y.t2 (scaleN v.t2 N)) Ey, pad (Iv.add y.t3 (scaleN v.t3 N)) Ey⟩
def advV (v : Dl) (a : Iv) (N ev Ev : Int) : Dl :=
  ⟨v.bad, pad (Iv.add v.v (scaleN a N)) ev, pad v.t0 Ev, pad v.t1 Ev, pad v.t2 Ev, pad v.t3 Ev⟩

/-- A skip of `N` steps on the plateau with winner `m`. -/
def bulkEnc (m : Fin 3) (N : Nat) (e : Enc) : Enc :=
  let rb := regionBound m
  let eps := rb.2.1
  let epsd := rb.2.2
  let Ni : Int := N
  let T2 : Int := Ni * (Ni + 1) / 2
  let ex := eps * T2 + 1
  let ev := eps * Ni + 1
  let M := max (max (tanLoad e Ni 0) (tanLoad e Ni 1)) (max (tanLoad e Ni 2) (tanLoad e Ni 3))
  let E := 2 * cdiv (epsd * M) U * T2 + 1
  let beta := cdiv (epsd * (M + 4 * E)) U
  let Ey := beta * T2
  let Ev := beta * Ni
  let ok := rb.1 && e.ok && decide (0 < N) && decide (beta * T2 ≤ E) &&
    guardOk m (oAi m) e Ni ex ev && guardOk m (oBi m) e Ni ex ev
  let out : Enc := ⟨advY e.y0 e.v0 (aPlat m 0) Ni T2 ex Ey, advY e.y1 e.v1 (aPlat m 1) Ni T2 ex Ey,
    advV e.v0 (aPlat m 0) Ni ev Ev, advV e.v1 (aPlat m 1) Ni ev Ev⟩
  if ok then out else bad4 out

end BDRS.A34

namespace BDRS.A34
def zdual (h : Fin 4) (c R : Int) : Dl :=
  ⟨false, ⟨c - R, c + R⟩, Dl.ind' h 0, Dl.ind' h 1, Dl.ind' h 2, Dl.ind' h 3⟩
where Dl.ind' (h k : Fin 4) : Iv := if h = k then Iv.one else Iv.zero
def chartEnc (c : Fin 4 → Int) (R : Int) : Enc :=
  ⟨Dl.smul lamIv (zdual 0 (c 0) R), Dl.smul lamIv (zdual 1 (c 1) R),
   Dl.smul hIv (zdual 2 (c 2) R), Dl.smul hIv (zdual 3 (c 3) R)⟩
def unchartEnc (e : Enc) : Enc :=
  ⟨Dl.div e.y0 (Dl.const lamIv), Dl.div e.y1 (Dl.const lamIv),
   Dl.div e.v0 (Dl.const hIv), Dl.div e.v1 (Dl.const hIv)⟩
end BDRS.A34
