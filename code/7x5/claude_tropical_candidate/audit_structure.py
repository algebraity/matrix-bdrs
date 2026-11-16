"""Independent integer rank, row directions and exact cross-ratio bound."""
import argparse,hashlib,importlib.util,json,sys
from datetime import datetime,timezone
from fractions import Fraction as Q
from math import lcm
from pathlib import Path


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('certificate',type=Path);ap.add_argument('--rank-receipt',type=Path,required=True);ap.add_argument('--output',type=Path,required=True);args=ap.parse_args();assert not args.output.exists();sys.set_int_max_str_digits(0);started=datetime.now(timezone.utc).isoformat()
    raw=args.certificate.read_bytes();d=json.loads(raw);K=[list(map(Q,row)) for row in d['kernel']];r,c=list(map(Q,d['row_marginals'])),list(map(Q,d['column_marginals']));assert d['shape']==[7,5] and d['period']==6
    assert all(len(row)==5 and min(row)>0 and sum(row)==1 for row in K);assert min(r+c)>0 and sum(r)==sum(c)==1
    primary=json.loads(args.rank_receipt.read_text());assert primary['certificate_sha256']==hashlib.sha256(raw).hexdigest() and primary['exact_rank']==5
    rows,cols=primary['minor_rows'],primary['minor_columns'];assert len(rows)==len(cols)==5
    minor=[[K[i][j] for j in cols] for i in rows];scales=[lcm(*(x.denominator for x in row)) for row in minor];integers=[[int(x*s) for x in row] for row,s in zip(minor,scales)];assert all(Q(x,s)==v for row,s,old in zip(integers,scales,minor) for x,v in zip(row,old))
    root=Path(__file__).resolve().parents[3];helper=root/'code/12x5/periodic_state_certificate/independent_data_audit.py';spec=importlib.util.spec_from_file_location('frozen_bareiss_for7x5',helper);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module);det=module.bareiss(integers);assert det!=0
    witnesses=[]
    for i in range(7):
        for k in range(i):
            j=next(j for j in range(1,5) if K[i][0]*K[k][j]!=K[i][j]*K[k][0]);witnesses.append([i,k,0,j])
    maximum=Q(1);witness=None;checks=0
    for i in range(7):
        for k in range(i):
            for j in range(5):
                for ell in range(j):
                    value=K[i][j]*K[k][ell]/(K[i][ell]*K[k][j])
                    for v in [value,1/value]:
                        assert v<Q(2)**5683
                        if v>maximum:maximum=v;witness=[i,k,j,ell,int(v==value)]
                        checks+=1
    assert Q(2)**5682<maximum<Q(2)**5683
    out=dict(status='PASS exact compact7x5 integer structure and contrast audit',started_utc=started,stopped_utc=datetime.now(timezone.utc).isoformat(),certificate_sha256=hashlib.sha256(raw).hexdigest(),shape=[7,5],period=6,exact_rank=5,nonproportional_row_pairs=len(witnesses),row_direction_witnesses=witnesses,integer_minor_rows=rows,integer_minor_columns=cols,integer_minor_row_scales=list(map(str,scales)),integer_minor_determinant=str(det),cross_ratio_orientations_checked=checks,maximum_cross_ratio=str(maximum),maximum_witness=witness,strict_cross_ratio_lower='2^5682',strict_cross_ratio_upper='2^5683',all_kernel_rows_sum_exactly_one=True,positive_probability_marginals=True,uniform_columns=c==[Q(1,5)]*5,arithmetic='Unbounded Fraction cross-products and row-cleared integer Bareiss determinant',source_hashes={str(Path(__file__).relative_to(root)):hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),str(helper.relative_to(root)):hashlib.sha256(helper.read_bytes()).hexdigest()},scope='Exact fixedK structure; positive root column scaling preserves rank/row distinctions/contrast. Root existence and original nonconvergence are separately certified; no stability or shape minimality claim.')
    args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({k:v for k,v in out.items() if k not in ['integer_minor_determinant','integer_minor_row_scales','maximum_cross_ratio','source_hashes','row_direction_witnesses']}))


if __name__=='__main__':main()
