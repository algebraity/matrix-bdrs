# One physical crossing threshold and a conditional no-six class

Agent4, 2026-11-16. Analytic proof and author exact calibration complete;
independent full reviews requested. Specialized Lean binding is pending.
No source/query/process mutation accompanies this result.

The [full proof](../../../proofs/2xn/parabolic_crossing_threshold/PROOF.md)
was written before the checker. At the actual scalar fixed-point
normalization F(1,1)=1, the exact factorization is

    (B+x²C)*(1-F(x,x²))=(x-1)² J(x),
    J(x)=sum_j c_j*k_j*(k_j-rho)/[(1+k_j)*(1+k_j*x)²].

J has exactly one positive zero tau, by strictly decreasing positive/
negative-part ratio and strict endpoint signs. An actual upcross with
current x<=tau has previous*next<x²; a downcross with current x>=tau has
previous*next>x². Thus every ordered physical six-word
0<a<=f<b<1<e<c<=d requires tau<b or tau>e. In particular J(1)=0 excludes
all nonconstant exact six-words for that SAME model, at any positive rho.

The class includes the reciprocal-symmetric case but also the nonsymmetric
balanced three-column example k=(1/9,2/3,4), c=(2,7,5)/14. The checker
additionally verifies an unbalanced rho=3/2 four-column J(1)=0 control.
The known nonsymmetric balanced negative control with F(.5,.25)>1 is
retained: balance alone does not place tau at one.

Exact author replay 17:26:13.901808–17:26:14.053135 UTC passed six universal
identities, six normalized models, twelve endpoint signs, fifty-four
factorizations, fifty-four strictly decreasing ratio derivatives, forty
upcross and seventy-two downcross controls. It uses symbolic rational
arithmetic and Fraction sums, with zero solver checks or launches. This
finite calibration supplements the universal finite-sum proof; it is not
a cycle search or proof of an actual feasible word.

Pinned source: proof 9621bb34486545797273574cb887df8a2f10486ca63e75e623c8a3388f5661ab;
checker 2e1bf2a1f85c58219ff2d75ecfd77f7373f70a03222a3a8befe4d4cb05546f8d;
[exact receipt](exact_check.json) aa238845e784a96e6379f46d7360e9479c3f8ce6ec88da7ae858532e4cbc1596.

No global convergence, all-period exclusion, original two-row
counterexample, solver result or production cut is claimed. The model
threshold may lie outside the central interval; the argument leaves those
general six-word possibilities unresolved.
