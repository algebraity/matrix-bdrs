"""Apply an exact positive row gauge to a prepared rational state model."""
import argparse,json,hashlib,sys
from fractions import Fraction as Q
from pathlib import Path
from datetime import datetime,timezone


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('candidate',type=Path);ap.add_argument('--output',type=Path,required=True);ap.add_argument('--metadata',type=Path,required=True);args=ap.parse_args();assert not args.output.exists() and not args.metadata.exists();sys.set_int_max_str_digits(0)
    raw=args.candidate.read_bytes();d=json.loads(raw);K=[list(map(Q,row)) for row in d['kernel']];assert d['shape']==[7,5] and d['period']==6
    sums=[sum(row) for row in K];assert min(sums)>0;new=[[x/s for x in row] for row,s in zip(K,sums)];assert all(min(row)>0 and sum(row)==1 for row in new)
    r,c=list(map(Q,d['row_marginals'])),list(map(Q,d['column_marginals']));assert min(r+c)>0 and sum(r)==sum(c)==1
    for row,old,s in zip(new,K,sums):assert all(a*s==b for a,b in zip(row,old))
    out=dict(d);out['kernel']=[[str(x) for x in row] for row in new];out.update(parent_preparation_sha256=hashlib.sha256(raw).hexdigest(),row_gauge_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),scope='Separate compact positive rational model with exact row sums1; fresh interval root certificate required. Exact row gauge preserves S and fixed coefficients r,c.')
    args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_text(json.dumps(out,indent=2)+'\n');meta={'recorded_utc':datetime.now(timezone.utc).isoformat(),'source_candidate':str(args.candidate.resolve()),'source_candidate_sha256':hashlib.sha256(raw).hexdigest(),'output_sha256':hashlib.sha256(args.output.read_bytes()).hexdigest(),'row_gauge_sha256':out['row_gauge_sha256'],'shape':[7,5],'period':6,'all_kernel_rows_sum_exactly_one':True,'all_entries_and_marginals_positive':True,'exact_row_gauge_identity_checked':True,'scope':out['scope']};args.metadata.parent.mkdir(parents=True,exist_ok=True);args.metadata.write_text(json.dumps(meta,indent=2)+'\n');print(json.dumps(meta),flush=True)


if __name__=='__main__':main()
