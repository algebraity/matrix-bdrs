"""Prepare a fixed exact rational model from supplied decimal-log guidance."""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json,sys
from pathlib import Path
import mpmath as mp


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('source',type=Path);ap.add_argument('--digits',type=int,default=300);ap.add_argument('--output',type=Path,required=True);ap.add_argument('--metadata',type=Path,required=True);args=ap.parse_args();assert not args.output.exists() and not args.metadata.exists();sys.set_int_max_str_digits(0);mp.mp.dps=args.digits+70
    start=datetime.now(timezone.utc).isoformat();raw=args.source.read_bytes();data=json.loads(raw);m,n=data['shape']
    rounding=lambda v:Q(mp.nstr(v,args.digits))
    logK=[[mp.mpf(x) for x in row] for row in data['X']]
    K=[[rounding(mp.exp(x-max(row))) for x in row] for row in logK]
    def marginal(values):
        v=list(map(mp.mpf,values));r=[rounding(mp.exp(x-max(v))) for x in v];total=sum(r);return [x/total for x in r]
    r,c=marginal(data['log_r']),marginal(data['log_c'])
    current=[Q(1)]*n;previous=[rounding(mp.exp(-mp.mpf(x)+mp.mpf(data['log_v'][-1]))) for x in data['log_v']]
    assert len(K)==m and all(len(row)==n and min(row)>0 for row in K)
    assert min(r+c+current+previous)>0 and sum(r)==sum(c)==1 and previous[-1]==1
    out={'shape':[m,n],'period':data.get('period',6),'kernel':[[str(x) for x in row] for row in K],'row_marginals':list(map(str,r)),'column_marginals':list(map(str,c)),'current':list(map(str,current)),'previous':list(map(str,previous)),'source_sha256':hashlib.sha256(raw).hexdigest(),'preparation_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),'scope':'Exact rationalized model and approximate state only; independent interval certification required.'}
    args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_text(json.dumps(out,indent=2)+'\n')
    meta={'started_utc':start,'stopped_utc':datetime.now(timezone.utc).isoformat(),'source':str(args.source.resolve()),'source_sha256':out['source_sha256'],'output_sha256':hashlib.sha256(args.output.read_bytes()).hexdigest(),'preparation_sha256':out['preparation_sha256'],'digits':args.digits,'shape':[m,n],'period':data.get('period',6),'positive_rational_model':True,'exact_probability_marginals':True,'kernel_row_maxima_exactly_one':all(max(row)==1 for row in K),'scope':out['scope']};args.metadata.parent.mkdir(parents=True,exist_ok=True);args.metadata.write_text(json.dumps(meta,indent=2)+'\n');print(json.dumps(meta),flush=True)


if __name__=='__main__':main()
