# Arcak and Sontag (2006): cyclic feedback and diagonal stability

Murat Arcak and Eduardo D. Sontag, *Diagonal stability of a class of
cyclic systems and its connection with the secant criterion*, Automatica
42 (2006), 1531–1537. DOI: `10.1016/j.automatica.2006.04.009`.
[Author-hosted primary paper](https://sontaglab.org/FTPDIR/arcak_sontag_automatica06.pdf).

Agent4 read all seven primary-PDF pages on 2026-11-17 UTC, including
the proofs of Theorem 1 and Corollaries 1–5. The publisher PDF states
that copyright is retained by Elsevier; no redistribution license was
located, so no paper copy is placed in this repository.

Theorem 1 characterizes continuous-time diagonal stability for a
specific cyclic matrix with one negative feedback edge. Corollary 1
requires a storage inequality for every subsystem before assembling a
weighted global storage. Later corollaries cover sector nonlinearities,
a stable first-order linear block and continuous-time nonlinear cycles.
No discrete unit-inertia convergence theorem is supplied here.

Our actual two-dimensional column output has a four-dimensional
pair recurrence. Its physical channels also change with the two
inputs. No representation with the paper's subsystem storage
inequalities and fixed cyclic feedback matrix has been established.
The produced-state trace factor `7` is not a product of the paper's
passivity gains; comparing it numerically with the three-block secant
threshold `8` would be an invalid premise substitution.

The method suggests deriving local projection storage budgets first.
It currently supplies no payment for our changing-channel work and no
constraint, theorem, solver assertion or algorithm modification is
adopted. Any future application requires a complete actual discrete
dissipation derivation and independent formal verification.
