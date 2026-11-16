# Exact orientation terms of one four-row orbit product

Agent 4. Recorded **2026-11-16 04:46 UTC**. This is an exact algebraic
analysis of the C4 branch with four moving and two fixed columns. It
does not prove the existence or absence of a BDRS cycle. Full Lean
formalization of the identities is pending. No outside theorem is used.

Take a positive four-entry seed a=(a0,a1,a2,a3), moving inputs
x=(x0,x1,x2,x3), and the positive fixed-column contribution f. In the
six-column branch with both fixed inputs equal to one, f is the sum
of the two fixed seed entries. The four row denominators are

\[
f+L_i(x),\qquad L_i(x)=\sum_{j=0}^3a_{j-i\bmod4}x_j,
\]

and their product is P_a(x,f)=product_i(f+L_i(x)). This product is
C4-invariant. Reflection sigma(x)=(x0,x3,x2,x1) exchanges two moving
coordinates and fixes f.

## 1. The first reflection-odd invariant has degree three

Define

\[
S=x0+x1+x2+x3,\quad T=x0-x1+x2-x3,
\quad X=x0-x2,\quad Y=x1-x3.
\]

Right rotation sends (S,T,X,Y) to (S,−T,−Y,X); reflection sends it
to (S,T,X,−Y). Hence

\[
C_3(x)=XYT=(x0-x2)(x1-x3)(x0+x2-x1-x3)
\tag{1}
\]

is C4-invariant and reflection-odd. It is not zero: C3(1,2,3,4)=−8.
Thus C4-invariance does not force moving-degree-three terms to be
reflection-even. Degrees zero, one and two do have zero odd dimension.

The complete dimensions of homogeneous C4-invariant polynomials and
their reflection-odd subspaces in four variables, through degree four,
are respectively

| Degree | C4-invariant dimension | Reflection-odd dimension |
| --- | --- | --- |
| 0 | 1 | 0 |
| 1 | 1 | 0 |
| 2 | 3 | 0 |
| 3 | 5 | 1 |
| 4 | 10 | 2 |

To verify completeness, partition all degree-d exponent tuples into
their cyclic orbits. A polynomial invariant under rotation is constant
on each such monomial orbit. Reflection permutes these orbits; each
two-orbit reflection pair gives exactly one odd direction, while a
self-reflected orbit gives none. Direct enumeration gives the table.
This is also performed independently by the exact checker below.

A basis of the degree-four odd space is

\[
Q_1(x)=SXYT,\qquad Q_2(x)=XY(X^2-Y^2).
\tag{2}
\]

Both have the required symmetries. Their values at positive inputs
(1,2,3,4) and (1,2,5,4) are respectively (−80,0) and (0,96), so
they are independent and, by the dimension count, span that space.

## 2. The specialized denominator product has a nonzero cubic term

Define the analogous seed coordinates

\[
A=a0+a1+a2+a3,\quad B=a0-a1+a2-a3,
\quad C=a0-a2,\quad D=a1-a3.
\]

Put V=f+AS/4, U=BT/4, Z1=(CX+DY)/2, Z2=(−DX+CY)/2. Pairing
opposite row denominators gives the exact identity

\[
P_a(x,f)=[(V+U)^2-Z1^2][(V-U)^2-Z2^2].
\tag{3}
\]

Under reflection Y changes sign. Write

\[
Z1^2=E+Z,\quad Z2^2=F-Z,\quad Z=CDXY/2,
\]

where E=(C²X²+D²Y²)/4 and F=(D²X²+C²Y²)/4 are reflection-even.
For Aplus=(V+U)²−E and Aminus=(V−U)²−F, subtraction in
(Aplus−Z)(Aminus+Z) gives P−P_sigma=2Z(Aplus−Aminus).
Using Aplus−Aminus=4VU+(D²−C²)(X²−Y²)/4 proves

\[
\boxed{\frac{P_a(x,f)-P_a(\sigma x,f)}2
=\frac f2 BCD\,XYT
+\frac{ABCD}{8}\,SXYT
+\frac{CD(D^2-C^2)}8\,XY(X^2-Y^2).}
\tag{4}
\]

Equivalently, with the invariants (1)–(2) applied to both seed and input,

\[
\frac{P_a-P_a\circ\sigma}{2}
=\frac f2 C_3(a)C_3(x)
+\frac18Q_1(a)Q_1(x)-\frac18Q_2(a)Q_2(x).
\tag{5}
\]

The coefficient of f is cubic in the moving inputs. For a=(1,2,3,4),
BCD=−8, so this cubic is nonzero even with strictly positive seed and
fixed contribution. There is no cancellation specific to this cyclic
product that eliminates the degree-three odd invariant. In the
expansion P=f4+f3 e1(L)+f2 e2(L)+f e3(L)+e4(L), the first odd part
can already occur in f e3(L).

## 3. What positivity does and does not imply here

Seed positivity is equivalent to

\[
A+B>2|C|,\qquad A-B>2|D|.
\tag{6}
\]

In particular A>0 and A>|B|. Formula (4) links the cubic coefficient
BCD to the Q1 coefficient ABCD: their signs agree when f>0. The
Q2 coefficient is independent of that sign link. Two strictly positive
seeds demonstrate this precisely:

| Seed | ABCD | CD(D²−C²) |
| --- | --- | --- |
| (1,2,3,4) | −80 | 0 |
| (1,2,5,4) | 0 | −96 |

Thus neither quartic odd coefficient can be bounded in magnitude by
a constant times the other over all positive seeds. Reflection reverses
both orientation signs, and positive seeds can realize either sign.
This does not exclude other inequalities involving the even part or
normalized derivatives. It only rules out the proposed disappearance
of fixed-column orientation terms and the direct coefficient-domination
shortcut. No universal four-cycle obstruction follows from (4) alone.

For a full block potential one uses (1/4)log P_a. Positive mixtures of
such logarithms remain constrained by the common row representation;
the polynomial identity by itself does not supply a mixture separator.
The sum-log-linear representation gap in the broader
[four-moving/two-fixed branch](PROOF.md) therefore remains open.

## 4. Exact verification

The [standalone checker](../../../code/6columns/four_rotating_two_fixed/check_product_orientation.py)
represents nine-variable polynomials by integer coefficient dictionaries.
It verifies the denominator product and the integer-coefficient version
of (4), enumerates all cyclic monomial orbits through degree four,
checks all basis symmetries and independence, and evaluates the positive
seed examples. It passed **2026-11-16 04:45:14.841442–04:45:14.847353 UTC**.
No solver, floating point, interval arithmetic or candidate search is
used. These are exact identities, not a numerical convergence result.
