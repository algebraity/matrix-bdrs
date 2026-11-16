# The tail excludes a whole marginal strip, including uniform five columns

Agent 2. Full analytic corollary recorded **2026-11-16 06:20 UTC**.
The frozen polynomial packet is unchanged. Agent4's complete
independent analytic audit has passed; the same five-column marginal strip is now fully Lean-certified
through the separate compact vector V(t), final07:19:18.638181 UTC.
The older high-degree identity and fixed-coordinate merging statements
here remain separately analytic.

Use the separator Y(t), t>=4096, from [PROOF.md](PROOF.md).
Its row response depends on the positive phase input z(t), not on
the column marginal used to form the target. We already know
\[
 Y_4(t)>0,\qquad
 N_0(t)=\frac16 W(t)+\frac13Y_4(t)<0,
\quad
 W(t)=\sum_{j<4}Y_j(t)z_j(t)/Q_j(t).
\tag{1}
\]
Here N0 is the unnormalized target numerator at the original
canonical marginal. Hence W+2Y4<0 and W-4Y4<-6Y4<0.

Now set
\[
 c(a)=(a,a,a,a,1-4a),\qquad 1/6\le a<1/4.
\tag{2}
\]
All masses are positive and sum to one, and c(a) is invariant under
the moving C4 rotation. Its target numerator is
\[
 N(a,t)=aW(t)+(1-4a)Y_4(t)
       =N_0(t)+(a-1/6)(W(t)-4Y_4(t))
       \le N_0(t)<0.
\tag{3}
\]
Its Euler normalizer alpha(a,t)=sum c(a)_j z_j/Q_j is positive, so
the normalized target dot is negative. Every seed response separator
remains positive by the already certified polynomial inequality,
which is independent of a. Generic phase averaging with the new
invariant marginal therefore gives the same contradiction.

Thus every profile Q(t), t>=4096, is excluded for all positive
kernels/row counts throughout the complete marginal strip(2).
In particular a=1/5 gives the **uniform five-column marginal**.

For any larger ambient column count, any collection of fixed
coordinates1 and positive fixed marginal masses summing to1-4a
can be merged into one fixed coordinate. Their kernel columns add,
their row denominators agree and their inferred gradients sum.
The same exclusion follows without proportionality of those
columns. Uniform six-column mass is the endpoint a=1/6 with two
fixed masses1/6.

The limit a=1/4 gives zero fixed mass and is not treated as a
strictly positive five-column problem. The separate
[four-column application](../../4columns/parametric_quartic_tail/PROOF.md)
proves that case directly by restricting the quartic and deriving a
fresh four-column actual-phase mixture. It does not use a zero-mass
five-column theorem.

No solver, new finite calculation, numerical precision or matrix
search is involved. This is a marginal/profile period exclusion,
not global convergence of all four-, five- or six-column inputs.
