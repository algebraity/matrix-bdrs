"""Independent exact calibration of the pure threshold/energy expressions.

This checks rational identities/constants, not an unevaluated potential
integral or the universal topological/dissipation proofs.
"""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,importlib.util,json
from pathlib import Path


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();assert not args.output.exists()
    start=datetime.now(timezone.utc).isoformat()
    root=Path(__file__).resolve().parents[3]
    source=Path(__file__).with_name('expressions.py')
    source_hash=hashlib.sha256(source.read_bytes()).hexdigest()
    spec=importlib.util.spec_from_file_location('audited_threshold_expressions',source)
    pure=importlib.util.module_from_spec(spec);spec.loader.exec_module(pure)
    models=[([Q(1,9),Q(2,3),Q(4)],[Q(2),Q(7),Q(5)],Q(1)),
            ([Q(1,2),Q(100)],[Q(297),Q(101)],Q(1)),
            ([Q(1,256),Q(1),Q(256)],[Q(256),Q(1),Q(256)],Q(1)),
            ([Q(2)**v for v in [27,22,18,53,-2]],
             [Q(v) for v in [1,2**16,2**36,2**24,2**15]],Q(1,512))]
    states=[(Q(1),Q(1)),(Q(1,4),Q(4)),(Q(4),Q(64)),
            (Q(1,2),Q(1,4)),(Q(2),Q(3)),(Q(3),Q(2)),
            (Q(1,2**20),Q(1,2**26)),(Q(8),Q(1,8))]
    step_controls=column_controls=moment_controls=window_controls=constant_controls=0
    for ratios,raw_masses,rho in models:
        masses=[v/sum(raw_masses) for v in raw_masses]
        def step(x,y):
            raw=[c*(1+k*y)/(1+k*x)**2 for c,k in zip(masses,ratios)]
            return rho*sum(raw)/sum(k*w for k,w in zip(ratios,raw))
        for x,y in states:
            data=pure.exact_step_data(ratios,raw_masses,rho,x,y)
            actual=step(x,y);diag_x=step(x,x);diag_y=step(y,y)
            bare=x*x/y;diag_bare=step(bare,bare)
            assert data['actual_next']==actual
            assert data['diagonal_current']==diag_x and data['diagonal_previous']==diag_y
            assert data['diagonal_bare_extrapolation']==diag_bare
            assert data['input_defect_ratio']==actual/diag_bare
            assert data['output_defect_ratio']==actual*diag_y/diag_x**2
            assert data['curvature_second_difference_ratio']==diag_bare*diag_y/diag_x**2
            assert data['output_defect_ratio']==data['input_defect_ratio']*data['curvature_second_difference_ratio']
            cap=(x+y)**2/(4*x*y)
            assert 1/cap<=data['input_defect_ratio']<=cap
            assert 1/cap<=data['output_defect_ratio']<=cap
            for j,(c,k) in enumerate(zip(masses,ratios)):
                prob=k*x/(1+k*x)
                cosh=(x/y+y/x)/2
                xi=1+2*prob*(1-prob)*(cosh-1)
                assert data['column_input_factors'][j]==xi and 1<=xi<=cap
                inside=min(y,bare)<=1/k<=max(y,bare)
                assert data['threshold_in_full_extrapolation_window'][j]==inside
                column_controls+=1;window_controls+=1
            for i in range(2):
                row=ratios if i==0 else [Q(1)]*len(ratios)
                omega=[a*c/(1+k*x) for a,c,k in zip(row,masses,ratios)]
                omega=[w/sum(omega) for w in omega]
                sj=[(1+k*y)/(1+k*x) for k in ratios]
                kappa=sum(w*v for w,v in zip(omega,sj))*sum(w/v for w,v in zip(omega,sj))
                assert data['row_output_moment_products'][i]==kappa and 1<=kappa<=cap
                nu=[a*c/(1+k*bare) for a,c,k in zip(row,masses,ratios)]
                nu=[v/sum(nu) for v in nu]
                assert data['row_input_means'][i]==sum(w*xi for w,xi in zip(nu,data['column_input_factors']))
                moment_controls+=1
            step_controls+=1
        constants=pure.conservative_jump_constants(ratios,raw_masses,rho)
        assert not constants['constant_ratio_case']
        xlo,xhi=constants['absorbing_scalar_interval']
        assert xlo==rho/max(ratios) and xhi==rho/min(ratios)
        lower,upper=constants['mu_lower'],constants['mu_upper']
        mm=constants['potential_strong_convexity_lower']
        assert 0<lower<=upper<1 and mm==1/upper-1>0
        assert constants['epsilon_y']==lower**2*min(Q(1),mm)/2>0
        assert constants['epsilon_t']==constants['epsilon_y']/upper>0
        assert constants['adjacent_scalar_ratio_gap']==1+constants['epsilon_t']
        for n in range(9):
            xx=xlo+(xhi-xlo)*Q(n,8)
            pp=[k*xx/(1+k*xx) for k in ratios]
            mean=sum(c*p for c,p in zip(masses,pp))
            activity=sum(c*p*(1-p) for c,p in zip(masses,pp))
            variance=sum(c*(p-mean)**2 for c,p in zip(masses,pp))
            mu=variance/(mean*(1-mean))
            assert mu==1-activity/(mean*(1-mean))
            assert activity>=constants['bernoulli_slope_lower']
            assert variance>=constants['bernoulli_variance_lower']
            assert lower<=mu<=upper
            constant_controls+=1
    constant=pure.conservative_jump_constants([Q(3),Q(3)],[Q(1),Q(2)],Q(5))
    assert constant=={'constant_ratio_case':True,'constant_scalar_tail':Q(5,3)}
    rejected=0
    for call in [lambda:pure.exact_step_data([1.0],[1],1,1,1),
                 lambda:pure.exact_step_data([1],[1],1,1.0,1),
                 lambda:pure.conservative_jump_constants([1],[1],1.0)]:
        try:call()
        except TypeError:rejected+=1
        else:raise AssertionError('binary float was accepted')
    assert source_hash==hashlib.sha256(source.read_bytes()).hexdigest()
    paths=['proofs/2xn/threshold_jump_energy/PROOF.md',
           'code/2xn/threshold_jump_energy/expressions.py',
           'code/2xn/threshold_jump_energy/independent_audit.py']
    out=dict(status='PASS independent exact threshold expressions',started_utc=start,
        stopped_utc=datetime.now(timezone.utc).isoformat(),arithmetic='Unbounded Fraction raw physical formulas/probabilities',
        raw_step_controls=step_controls,column_factor_controls=column_controls,
        moment_product_controls=moment_controls,full_window_controls=window_controls,
        absorbing_interval_constant_controls=constant_controls,constant_ratio_controls=1,
        rejected_float_controls=rejected,solver_checks=0,worker_launches=0,quadrature_calls=0,
        source_hashes={p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in paths},
        scope='Finite rational implementation/constant calibration only; not verification of a potential integral or universal convergence')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='source_hashes'}))


if __name__=='__main__':main()
