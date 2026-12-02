#!/bin/bash
# Re-run every check of the 33x6 point certificate. Run from the repository root.
set -e
G=code/general/periodic_state_interval
R=results/33x6/attracting_low_cross_ratio_six_cycle
date -u +%FT%TZ; sha256sum $R/interval_certificate.json
python3 $G/check.py $R/interval_certificate.json --dps 330 --output $R/CHECK_DIRECT.json > /dev/null
python3 $G/check_posterior.py $R/interval_certificate.json --dps 330 --output $R/CHECK_POSTERIOR.json > /dev/null
python3 code/5x4/attracting_six_cycle/stability.py $R/interval_certificate.json 330 > $R/STABILITY.json
python3 code/5x4/continuation_six_cycle/literal_replay.py $R/interval_certificate.json 140 > $R/LITERAL_REPLAY.json
python3 -c "
import json
R='$R/'
for n in ('CHECK_DIRECT.json','CHECK_POSTERIOR.json'):
    d=json.load(open(R+n)); assert d['status']=='PASS' and d['phase_pairs_separated']==15; print(n, d['status'])
print('STABILITY.json', json.load(open(R+'STABILITY.json'))['status'])
d=json.load(open(R+'LITERAL_REPLAY.json')); print('LITERAL_REPLAY.json', d['oscillation'], d['L1_row_marginal_error_by_phase'])
"
date -u +%FT%TZ
