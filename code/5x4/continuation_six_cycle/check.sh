#!/bin/bash
# Re-run every check of the 5x4 point certificate. Run from the repository root.
# Writes the three JSON outputs next to the certificate (existing copies are replaced).
set -e
R=results/5x4/continuation_six_cycle
G=code/general/periodic_state_interval
date -u +%FT%TZ
sha256sum $R/interval_certificate.json
python3 $G/check.py $R/interval_certificate.json --dps 330 --output $R/CHECK_DIRECT.json > /dev/null
python3 $G/check_posterior.py $R/interval_certificate.json --dps 330 --output $R/CHECK_POSTERIOR.json > /dev/null
python3 code/5x4/continuation_six_cycle/literal_replay.py $R/interval_certificate.json 140 > $R/LITERAL_REPLAY.json
python3 - <<'PY'
import json
R = 'results/5x4/continuation_six_cycle/'
for name in ('CHECK_DIRECT.json', 'CHECK_POSTERIOR.json'):
    d = json.load(open(R + name)); print(name, d['status'], 'self-map', d['strict_self_map'], 'phase pairs', d['phase_pairs_separated'])
    assert d['status'] == 'PASS' and d['strict_self_map'] and d['phase_pairs_separated'] == 15
d = json.load(open(R + 'LITERAL_REPLAY.json'))
print('LITERAL_REPLAY.json', {k: d[k] for k in ('exact_rank', 'exact_rows_pairwise_nonproportional', 'log2_max_cross_ratio', 'return_error_log_last_period', 'min_phase_separation_log_entries', 'oscillation')})
PY
date -u +%FT%TZ
