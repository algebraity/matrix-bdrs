#!/bin/bash
# Re-run every check of the macroscopic attracting 5x4 point certificate. Run from the repository root.
set -e
G=code/general/periodic_state_interval
S=code/5x4/attracting_six_cycle
R=results/5x4/macroscopic_six_cycle
date -u +%FT%TZ; sha256sum $R/interval_certificate.json
python3 $G/check.py $R/interval_certificate.json --dps 330 --output $R/CHECK_DIRECT.json > /dev/null
python3 $G/check_posterior.py $R/interval_certificate.json --dps 330 --output $R/CHECK_POSTERIOR.json > /dev/null
python3 $S/stability.py $R/interval_certificate.json 330 > $R/STABILITY.json
python3 code/5x4/continuation_six_cycle/literal_replay.py $R/interval_certificate.json 140 > $R/LITERAL_REPLAY.json
{ for eps in 1e-4 1e-2; do python3 $S/perturbed_replay.py $R/interval_certificate.json $eps 1500 1; done; } > $R/PERTURBED_REPLAY.txt
python3 - $R <<'PY'
import json, sys
R = sys.argv[1] + '/'
for name in ('CHECK_DIRECT.json', 'CHECK_POSTERIOR.json'):
    d = json.load(open(R + name)); assert d['status'] == 'PASS'; print(name, d['status'])
d = json.load(open(R + 'STABILITY.json')); assert d['status'] == 'ATTRACTING: PASS'
print('STABILITY.json', d['status'], 'power', d['certified_power'], 'norm <=', d['certified_norm_upper'], 'spectral radius <=', d['certified_spectral_radius_upper'])
d = json.load(open(R + 'LITERAL_REPLAY.json')); print('LITERAL_REPLAY.json', d['oscillation'], d['L1_row_marginal_error_by_phase'], 'log2 cross-ratio', d['log2_max_cross_ratio'])
PY
cat $R/PERTURBED_REPLAY.txt
date -u +%FT%TZ
