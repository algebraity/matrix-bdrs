# Applicability review

The inertial variant uses an auxiliary estimate-sequence minimizer and a convex-combination proximal center. Its parameter equation ties the interpolation coefficient to the remaining estimate-sequence weight and the kernel scaling constants. [Primary Section 5](https://arxiv.org/html/2105.10370v3).

Our center is dual extrapolation with fixed coefficients two and minus one. No identification with their auxiliary sequence or parameter equation has been derived. Entropic proximal terms or common optimal-transport applications alone do not establish that identification.

Consequently no rate, convergence statement, inexactness condition, or quadrangle-scaling conclusion is used for the prescribed BDRS recurrence. No algorithm is changed. This bounded source check does not establish impossibility of every alternative reformulation, and no paper theorem has been formalized or adopted.
