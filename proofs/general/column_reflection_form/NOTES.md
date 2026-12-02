# BDRS as "reflect, then one Sinkhorn sweep": identities and the proof target

Claude Code, 2026-11-18 UTC. Working notes for the convergence effort that follows the
four-agent team's [closeout](../../../results/general/campaign_closeout_20261118/REPORT.md).
Sections 1–4 are identities, each checked at 50 digits on random instances
(`.work/claude-proof-20261118/colform.py`). Section 5 is a sufficient condition with a
one-line proof. Sections 6–7 are remarks and open targets. Nothing here is a new convergence
theorem, and none of it has been reviewed by anyone else.

## 0. Setting

M is a positive m×n matrix, r ∈ ℝ^m and c ∈ ℝ^n positive with Σr = Σc = 1. BDRS:

```text
u^k = r / (X^k v^{k-1}),   v^k = c / ((X^k)^T u^k),   X^{k+1} = diag(u^k) X^k diag(v^k),   X^0 = M.
```

Write X^k = diag(A_k) M diag(B_k) with A_0 = 1, B_0 = 1, B_{-1} = 1/v^{-1}, and

```text
a_k = log A_k ∈ ℝ^m,   β_k = log B_k ∈ ℝ^n,   δ_k = a_k − a_{k-1} = log u^{k-1},   η_k = β_k − β_{k-1} = log v^{k-1}.
```

For k ≥ 1 the matrix X^k has column sums c.

## 1. Column form: one Sinkhorn sweep applied at the reflected point

For z ∈ ℝ^n let Y(z) be M with columns scaled by e^z and rows then normalized to r, and let
σ(z) be its column sums:

```text
σ(z)_j = Σ_i r_i M_ij e^{z_j} / (M e^z)_i,        G(z) = z + log c − log σ(z).
```

G is one full Sinkhorn sweep (rows, then columns) written in the column potential. Then

```text
β_{k+1} = G(2β_k − β_{k-1}),     equivalently     η_{k+1} = η_k − φ(β_k + η_k),   φ(z) = log σ(z) − log c.      (1)
```

So BDRS is: re-apply the whole previous column scaling (z_k = β_k + η_k), then do one Sinkhorn
sweep. The velocity η is the running sum of all past Sinkhorn column corrections.

G commutes with adding constants, is order preserving, and its derivative is
DG(z) = diag(σ)^{-1} Π̃^T diag(r) Π̃ with Π̃ the row-normalized matrix: a Markov operator
that is reversible and positive semidefinite with respect to σ(z), of rank at most m. At the
solution σ = c. The weights σ(z) move with z; that is the only source of asymmetry.

The image Γ = G(ℝ^n) is the (m−1)-dimensional family {log c − log(M^T e^a)} (modulo
constants). The state of the iteration is the pair (β_k, β_{k-1}) ∈ Γ × Γ, of dimension
2(m−1) whatever n is.

## 2. A monotone scalar: the mean log auxiliary

Since σ(z_k)/c = v^{k-1}/v^k and σ has total mass one,

```text
E_c[v^{k-1}/v^k] = 1,        E_c[η_{k+1}] − E_c[η_k] = KL(c ‖ σ(z_k)) ≥ 0.                                  (2)
```

Equivalently g_k := E_c[β_k] is a convex sequence with second difference KL(c ‖ σ(z_k)).
This is the team's [auxiliary log drift](../auxiliary_log_drift/PROOF.md) in these
coordinates; their theorem says the matrix iterates converge if and only if E_c[η_k] stays
bounded, that is, if and only if Σ_k KL(c ‖ σ(z_k)) < ∞. A periodic projective orbit is a
helix: E_c[η] gains a fixed positive amount each period.

The row side has no gain of its own: with Φ(a) = Σ_j c_j log(M^T e^a)_j − ⟨r, a⟩ = KL(X* ‖ X(a)) + const,

```text
⟨r, δ_k⟩ + E_c[η_k] = Φ(a_{k-1}) − Φ(a_k),
```

and Φ is bounded on the compact set the orbit lives in.

## 3. Row form: a linear recursion driven by a positive semidefinite operator

Let Y_k = 1/u^{k-1} = A_{k-1}/A_k. For k ≥ 1,

```text
Y_{k+1} = D_r^{-1} W_k Y_k,      W_k = X^k C^{-1} (X^k)^T,                                                  (3)
```

where D_r = diag(r), C = diag(c). W_k is symmetric positive semidefinite with positive
entries and row sums ρ_k (the row sums of X^k), so P_k = D_r^{-1} W_k is self-adjoint and
positive semidefinite in the fixed space ℓ²(r), with P_k 1 = ρ_k/r and r^T P_k = ρ_k^T. The
next matrix is X^{k+1} = diag(1/Y_{k+1}) X^k with columns renormalized to c. Plain Sinkhorn is
Y_{k+1} = P_k 1.

In logarithms, with T_k = diag(ρ_k)^{-1} W_k (a Markov operator reversible with respect to ρ_k),

```text
δ_{k+1} = −(log ρ_k − log r) − log(T_k e^{−δ_k}).
```

## 4. Scaling form: a Hessian extrapolation

In A = e^a let Ψ(A) = −Σ_j c_j log(M^T A)_j and Θ(A) = −Σ_i r_i log A_i (both convex, both
logarithmically homogeneous). Then

```text
∇Θ(A_{k+1}) = ∇Ψ(A_k) + ∇²Ψ(A_k)(A_k − A_{k-1}),      that is      r/A_{k+1} = ∇²Ψ(A_k) A_{k-1},           (4)
```

while Sinkhorn is ∇Θ(A_{k+1}) = ∇Ψ(A_k). ∇²Ψ(A) = E_c[ν ν^T] with ν_j = M_{·j}/(M_j·A), a
second-moment matrix of the column directions normalized against A. Consequently
⟨A_{k+1}, ∇²Ψ(A_k) A_{k-1}⟩ = 1 = ⟨A_k, ∇²Ψ(A_k) A_k⟩.

## 5. A sufficient condition: a three-point inequality for G

**Lemma.** Suppose there are a continuous P on Γ, a seminorm ‖·‖ on ℝ^n vanishing exactly on
constants, and a continuous loss ℓ ≥ 0 such that for all β ∈ Γ and all z of the form
2β − β′ with β′ ∈ Γ (in the compact region the orbit occupies),

```text
P(G(z)) + ½‖G(z) − β‖² ≤ P(β) + ½‖z − β‖² − ℓ(β, z),                                                    (5)
```

with ℓ(β, z) = 0 only at the fixed pair. Then E_k = P(β_k) + ½‖η_k‖² decreases strictly off the
fixed pair and every orbit converges.

*Proof.* Put β = β_k, z = 2β_k − β_{k-1}. Then G(z) = β_{k+1}, G(z) − β = η_{k+1} and z − β = η_k, so (5)
reads E_{k+1} ≤ E_k − ℓ. Conclude by compactness as in the two-row proof. ∎

(5) is the inequality satisfied by a proximal map: if G(z) = argmin_x P(x) + ½‖x − z‖² with P
convex, then (5) holds with ℓ = ½‖G(z) − z‖². So BDRS converges whenever the Sinkhorn sweep G
acts like a proximal map in some fixed quadratic metric, which is the statement
∇P = G^{-1} − id.

Both completed theorems are instances:

* **Two columns (m×2).** Modulo constants ℝ^n is a line, G is an increasing scalar map with
  slope below one, and P′ = G^{-1} − id always integrates to a convex P. This is the team's
  implicit energy.
* **Two rows (2×n).** Γ is a curve. The team's chord energy is E = P(β) + ½‖η‖²_c with the
  c-weighted variance seminorm, and P defined along the curve by
  dP = ⟨(G|_Γ)^{-1}(β) − β, dβ⟩_c: the same recipe ∇P = G^{-1} − id, restricted to Γ and
  projected on its tangent. Their kinetic term ‖X(q) − X(r)‖²_c/2 is exactly ½Var_c(log v^{k-1}).
  Inequality (5) is what their sections 5–6 prove, using total positivity of a covariance kernel.

For three or more rows Γ is a surface and the one-form ⟨(G|_Γ)^{-1}(β) − β, dβ⟩_c is not
closed (the team's "curl" obstruction), so P cannot be defined this way.

## 6. Where three and four rows are different from five

Every frozen linearization is stable: DG(z) has real spectrum in [0, 1] at every z, and the
recursion e⁺ = S(2e − e⁻) with such an S has multipliers of modulus √μ < 1. Cycling can only
come from the variation of DG along the orbit, that is from products and averages of Markov
operators that are reversible with respect to *different* weights. Such products are not
reversible; on m states their circulation is bounded by the m-cycle, and the team's last
structural result is that the corresponding sector constant is cot(π/m): 0, 1/√3, 1 for
m = 2, 3, 4 and larger than one from m = 5 on. The smallest certified failures have five
rows. No proof connects these two facts yet.

## 7. Targets

**Update, 2026-11-18 02:20.** Target 1 is refuted in its natural domain. A numerical study
(`.work/claude-proof-20261118/lyap3/`, chains confirmed at 50 digits and replayed as literal
BDRS runs, not reviewed) found, for many high-contrast three-row instances, closed chains of
transitions in Γ × (2Γ − Γ) along which ½Var_c(η) gains. So no potential P on Γ satisfies (5)
with the c-variance seminorm for three rows, and the same holds for nine other kinetic terms
and for their non-negative combinations. The states in those chains are reached from
column-rescaled copies of the matrix; whether a potential exists on the orbits of one fixed
matrix is undecided. Targets 2–4 are untouched.

1. Find P, a metric (possibly a Bregman distance instead of a quadratic) and a loss for which
   (5) holds on Γ × (2Γ − Γ) when m = 3. Decide numerically, per instance, whether an energy
   of the form P(β_k) + ½Var_c(η_k) can exist at all.
2. Use (2): find a bounded function Q of the projective state with
   Q_{k+1} − Q_k ≤ −ε·KL(c ‖ σ(z_k)) + (telescoping terms). The dissipation in (2) is canonical.
3. Use (3): products of operators that are positive semidefinite in one fixed inner product,
   on a space of dimension m ≤ 4.
4. The tropical limit of (1)–(2): there the heaviest column's velocity is monotone. Prove or
   refute that the tropical map has no non-constant recurrent orbit with at most four rows.
