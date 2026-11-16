#!/usr/bin/env python3
"""Independent integer-normal-form audit of compact uniform replications.

Uses the gcd characterization of a minimal common mass denominator,
not the production checker's LCM construction. No unknown real root
or expanded matrix is evaluated and no production module is imported.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
from functools import reduce
import hashlib
import json
from math import gcd
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    started = datetime.now(timezone.utc).isoformat()
    out = ROOT/"results/mxn/compact_uniform_replication"
    witness = out/"witness.json"
    data = json.loads(witness.read_text())
    old = ROOT/"results/mx6/explicit_uniform_replication/witness.json"
    assert sha(old) == "00413112a80e99836267f152c938f496b82036963df32ae330392145b59e433b"
    expected = {
        (8,6):"a925d8c4eea2d9cc14e4d185a72880ae1b0f34020de88e57af1645f52d398bf9",
        (9,6):"9d9561b216af1b1f9e9e202d0d339760d7847778a7f6093540f1a72d7d94fbba",
        (12,5):"00013dacbd69627f06f1ab8dabdd221cded2c49c228fd7141ca691a4513fc50e",
    }
    records=[]
    for record in data["sources"]:
        m,n = record["source_shape"]
        sp=ROOT/f"results/{m}x{n}/compact_state_six_cycle/shooting_packet.json"
        rp=sp.parent/"AGENT4_ROUNDING512_PACKET.json"
        s,rnd=json.loads(sp.read_text()),json.loads(rp.read_text())
        assert sha(sp) == expected[(m,n)] == record["shooting_packet_sha256"]
        N=rnd["row_probability_denominator"]
        counts=rnd["row_probability_numerators"]
        assert len(counts)==m and min(counts)>0 and sum(counts)==N
        assert reduce(gcd,counts+[N])==1
        assert [Q(k,N) for k in counts]==list(map(Q,s["row_marginals"]))
        assert record["row_multiplicities"]==list(map(str,counts))
        assert record["expanded_row_count"]==str(N) and record["expanded_shape"]==[str(N),n]
        assert record["source_row_marginals"]==s["row_marginals"]
        assert record["physical_kernel_representatives"]==s["kernel"]
        assert list(map(Q,s["column_marginals"]))==[Q(1,n)]*n
        assert Q(record["uniform_row_mass"])==Q(1,N) and Q(record["uniform_column_mass"])==Q(1,n)
        assert len(str(N))==record["decimal_digits"]
        assert N%n==record["N_mod_column_count"] and N%6==record["N_mod_six"]
        assert gcd(N,n)==record["gcd_N_column_count"]==1
        assert record["actual_input_entries_claimed_integer"] is False
        assert record["actual_start_claimed_rational"] is False
        assert sha(rp)==record["independent_rounding_packet_sha256"]
        records.append({"source_shape":[m,n],"row_count":str(N),"digits":len(str(N)),
            "N_mod_columns":N%n,"gcd_N_columns":gcd(N,n),"counts_positive_sum_N":True,
            "minimal_common_denominator_by_gcd":True,"counts_checked":len(counts)})
    assert len(records)==3
    result={"status":"PASS","started_utc":started,"stopped_utc":datetime.now(timezone.utc).isoformat(),
        "witness_sha256":sha(witness),"checker_sha256":sha(Path(__file__)),"sources":records,
        "old_integer_packet_sha256":sha(old),"solver":None,"solver_variables":0,"solver_assertions":0,
        "arithmetic":"Unbounded exact integers/Fractions with gcd-normal-form reconstruction; no production imports",
        "scope":"Compressed finite counts/data only. Full original-update and source-root proofs are separately audited; no unknown real trajectory or enormous matrix evaluated."}
    (out/"AGENT2_REPLAY.json").write_text(json.dumps(result,indent=2)+"\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
