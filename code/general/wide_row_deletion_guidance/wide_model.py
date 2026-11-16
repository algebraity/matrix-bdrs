"""Wide coordinate guard and QR correction over unchanged physical equations."""

from pathlib import Path
import sys

import mpmath as mp

GENERAL = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(GENERAL))
import periodic_row_kernel_controls_generic as full
import merge_six_columns as fixed
from minimum_norm_qr import minimum_norm_step

kernel = full.kernel
weights = full.weights
evaluate = full.evaluate


def _correct(evaluator, values, tolerance, log_bound):
    """Finite damped QR guidance, never an interval root or rank certificate."""
    assert log_bound > 0 and tolerance > 0 and values
    if not all(mp.isfinite(x) for x in values):
        return None, mp.inf, 0, 'nonfinite initial coordinate'
    if max(map(abs, values)) >= log_bound:
        return None, mp.inf, 0, 'initial coordinate guard'
    for iteration in range(80):
        error, residual, jacobian, phases = evaluator(values)
        if not mp.isfinite(error):
            return None, error, iteration, 'nonfinite residual'
        if error < tolerance:
            gap = min(max(abs(x-y) for x, y in zip(phases[a], phases[b]))
                      for a in range(6) for b in range(a))
            if gap < mp.mpf('1e-5'):
                return None, error, iteration, 'phase collapse'
            return values, error, iteration, 'corrected'
        try:
            delta = minimum_norm_step(jacobian, residual)
        except (ZeroDivisionError, ValueError):
            return None, error, iteration, 'numerical QR rank failure'
        if not all(mp.isfinite(x) for x in delta):
            return None, error, iteration, 'nonfinite correction'
        size = max(map(abs, delta))
        step = min(mp.mpf(1), 2/size) if size else mp.mpf(1)
        for _ in range(35):
            trial = [v-step*x for v, x in zip(values, delta)]
            if all(mp.isfinite(x) for x in trial) and max(map(abs, trial)) < log_bound:
                trial_error = evaluator(trial)[0]
                if mp.isfinite(trial_error) and trial_error < error:
                    values = trial
                    break
            step /= 2
        else:
            return None, error, iteration, 'line search stalled'
    return None, error, 80, 'iteration limit'


def correct(base, c, group, background, values, tolerance, log_bound=8192):
    return _correct(lambda v: full.evaluate(base, c, group, background, v)[:4],
                    values, tolerance, log_bound)


def correct_fixed(K, r, c, values, tolerance, log_bound=8192):
    return _correct(lambda v: fixed.period_system(K, r, c, v),
                    values, tolerance, log_bound)
