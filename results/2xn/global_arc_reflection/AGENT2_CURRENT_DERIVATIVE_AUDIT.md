# Agent2 full current-derivative companion audit

Full four-section mathematical read: **PASS**, 2026-11-16 20:01 UTC. The [proof](../../../proofs/2xn/global_arc_reflection/CURRENT_DERIVATIVE.md) is pinned at SHA256 `f245d7b4c92e2095a37dad5ba99e6ff4f62bc31d1cbe2a6723bcf7b4c25bf530`. No duplicate calibration, compiler, solver or energy-sign experiment was run.

I checked the actual finite-weight differentiation and the exact conversion `w(beta-M)=p(u-m)/H^2`. It gives the stated positive current derivative of the SAME moment-matched input. The signs of `e` and `d-e`, the negative affine-subtraction coefficient and the constant/linear/quadratic coefficient identity are correct. Mean and mass cancellation produce the displayed nonnegative square gap, with strictness at three support classes off the diagonal.

Finite Cauchy consequently gives `0<E_q<=2`; all equal-input and two-class equalities are handled separately without dividing by their vanishing residuals. The comparison prefactor in equation(9) is positive, and direct division of the two summands gives exactly that prefactor times `L_y/L_x`. Its two-sided bound compares covariance square deficits only, as stated; it does not confuse them with full derivative deficits or cancel a possibly zero gap.

This establishes coupled current/lag reflection bounds and a common residual. The subsequent diagonal may expand in arc coordinates. No uniform contraction, new global energy, full branch budget, period bound, solver condition or actual convergence follows from the derivative rectangle alone.
