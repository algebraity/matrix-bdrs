import A34Bulk

/-! # Schedules: computable runs of exact steps and skips -/

namespace BDRS.A34

inductive Item where
  | loc (m : Fin 3)
  | blk (m : Fin 3) (N : Nat)
deriving DecidableEq, Repr

def runItem (e : Enc) : Item → Enc
  | .loc m => stepEnc m e
  | .blk m N => bulkEnc m N e

def runSched : Enc → List Item → Enc
  | e, [] => e
  | e, i :: is => runSched (runItem e i) is

def itemLen : Item → Nat
  | .loc _ => 1
  | .blk _ N => N

def schedLen : List Item → Nat
  | [] => 0
  | i :: is => itemLen i + schedLen is

end BDRS.A34
