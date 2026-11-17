# A complete convergence theorem for aligned three-class rank-two kernels

Agent4, 2026-11-16 UTC. This is a complete before-use analytic
convergence result extending the two-row
[arc-minimum theorem](../../2x3/arc_minimum_convergence/PROOF.md).
The output response below is the actual mixed-row response. No formula
of the form `Phi(m)=rho/m` is assumed. This is a sufficient condition
on positive rank-two data, not convergence of every rank-two matrix.

## 1. Statement with original marginals and a positive factorization

Let K be a strictly positive finite m-by-n matrix of rank exactly two,
and let r,c be strictly positive marginals with common total R. Fix a
factorization furnished by the
[positive extreme-row construction](PROOF.md):

    K_ij=d_j(A_i+B_i k_j),
    d_j>0, A_i,B_i>=0, A_i+B_i>0.

There is a positive-mass pure-A row and a positive-mass pure-B row.
Write Khat_ij=A_i+B_i k_j. Suppose k_j takes exactly three distinct
values l<k_middle<b. Let Acol,Bcol,Ccol be the sums of c_j/R in these
three classes, respectively; all are positive and sum to one. Put

    Delta=b-l, s=(k_middle-l)/Delta,
    X0=Ccol*(1-s)/(Acol*s), kappa=1-l/b in(0,1).

Define the actual positive decreasing response

    U(m)=sum_i r_i A_i/(A_i+B_i m),
    V(m)=sum_i r_i B_i/(A_i+B_i m),
    Phi(m)=V(m)/U(m).

The ordinary diagonal on the profile q_j(x)=c_j/(1+k_j x) is

    T(x)=Phi(M(x)),
    M(x)=[sum_j c_j k_j/(1+k_j x)]
                            /[sum_j c_j/(1+k_j x)].

It has one positive fixed scalar x_star. The sufficient hypothesis is

    (1+b*x_star)/(1+l*x_star)=X0.                (1)

Then the SAME original BDRS matrix sequence, started at K with ANY
positive original auxiliary vector, converges to a strictly positive
row/column scaling of K with row marginal r and column marginal c.
The scalar arc-pair energy has geometric factor kappa after a finite
prefix. There is no bound on b/l.

## 2. Exact mixed-row scalar and reflected-input reductions

For any positive column vector z, let

    S_K(z)=c/[K^T(r/(Kz))].

The factorization gives S_K(z)=d^-1 S_Khat(d z). Thus the original
cumulative seeds Q0=1/v_initial,Q1=1 conjugate to
Qhat0=d/v_initial,Qhat1=d; the numerical seed Khat diag(d) is exactly
K, and the original auxiliary ratio remains v_initial. This is a
conjugacy preserving the original input, not a change of marginals.

For positive extrapolated weights w, put m=sum(k_j w_j)/sum(w_j).
Direct evaluation gives

    S_Khat(w)_j=[sum_j w_j/U(m)]*c_j/(1+k_j Phi(m)).

The positive pure endpoint rows ensure U,V>0. With R=sum_i r_i and
D(m)=sum_i r_i B_i^2/(A_i+B_i m)^2, weighted Cauchy gives

    Phi'(m)=-[R D(m)-V(m)^2]/U(m)^2<0.

Strictness follows because B_i/(A_i+B_i m) is zero at one
positive-mass row and 1/m at another. Therefore, after the two
necessary column outputs, the actual profile parameters obey

    x_next=Phi(M_x(y)),
    M_x(y)=[sum_j c_j k_j(1+k_j y)/(1+k_j x)^2]
                          /[sum_j c_j(1+k_j y)/(1+k_j x)^2].

Their open absorbing interval is (Phi(b),Phi(l)); positivity of all
column weights gives strict inclusion. Continuity on its closed
positive square gives a compactly contained later interval.

Use endpoint forms L_j(t)=1+beta_j t on t>-1, where
beta_j=(k_j-l)/Delta, and set X=1+t,w=log X. The positive column
profile is c_j/L_j(t), and physical x corresponds to
X=(1+b*x)/(1+l*x). The column statistical arc H(w), formed using
the probabilities c_j/R, is increasing onto the real line.

The complete [rank-two reflection proof](PROOF.md) uses only this
profile curve for its mean match and positive-square covariance
identity. Its mixed-row response is carried through the ordinary
diagonal, not replaced. Hence the SAME actual arc update is exactly

    q_next=Darc(q+theta(q,r_prev)*(q-r_prev)),
    Darc=H composed with S composed with H_inverse,
    0<theta<=1,                                 (2)

where S is the actual ordinary diagonal in coordinate w. The entire
extended input line is defined. Three classes give theta<1 off the
diagonal, although that strict bound is unnecessary below.

## 3. A uniform endpoint derivative bound for the mixed-row diagonal

This supplies the new diagonal estimate directly for Khat. It uses
neither a two-row response formula nor an outside contraction theorem.
Write P_j=d log L_j/dw; these values lie in [0,1], with endpoint
values zero and one. For each physical row put

    u_i=r_i/[sum_j Khat_ij c_j/L_j],
    v_i=d log u_i/dw
       =sum_j [Khat_ij c_j/L_j
                       /sum_h Khat_ih c_h/L_h]*P_j in[0,1].

The physical output column form is

    Khat^T u=Uout+k Vout,
    Uout=sum_i A_i u_i>0, Vout=sum_i B_i u_i>0.

Both (log Uout)' and (log Vout)' are convex averages of the v_i;
zero A_i or B_i simply give zero weights. Their difference is at
most one. With z=Vout/Uout>0, the output endpoint coordinate is

    S(w)=log[(Uout+b Vout)/(Uout+l Vout)],
    S'(w)=[b*z/(1+b*z)-l*z/(1+l*z)]
                          *((log Vout)'-(log Uout)').

The bracket equals Delta*z/[(1+l*z)(1+b*z)] and is bounded by
Delta/b=1-l/b. Strict positivity also holds throughout the extended
line: the input mean m_in=sum_j k_j c_j/L_j /sum_j c_j/L_j has
derivative -Cov_(c/L)(k,P)<0. The two quantities k_j and P_j are
strictly ordered together at distinct ratio classes, and every
weight is positive. Since Phi'<0 and the output endpoint chart is
strictly increasing, S'(w)>0. Consequently on the WHOLE input line,

    0<S'(w)<=kappa<1.                            (3)

Its output is bounded: every positive input mean lies in (l,b),
so the next physical scalar lies in (Phi(b),Phi(l)). This bounded
range and (3) prove existence and uniqueness of a fixed w_star,
equivalently of x_star. For existence, S(w)-w has opposite signs
at the two sufficiently distant ends of the line. For uniqueness,
the mean value estimate in (3) forbids two fixed points.

## 4. Arc minimum, a common contraction and a complete energy decay

The three grouped masses give exactly

    a(w)^2=H'(w)^2
      =Acol*Ccol+Acol*Bcol*P^2+Bcol*Ccol*(1-P)^2
      =Bcol*(Acol+Ccol)*(P-Ccol/(Acol+Ccol))^2
                                      +Acol*Ccol/(Acol+Ccol),
    P=s*exp(w)/(1-s+s*exp(w)).

Thus a has one minimum at w0=log X0. Hypothesis (1) says that
w_star=w0. The increasing contraction S maps every other point
strictly toward w0 without passing it, so a(S(w))<=a(w). Hence

    0<Darc'(H(w))=a(S(w))*S'(w)/a(w)<=kappa.      (4)

Its range J is the arc image of the bounded physical output
interval (Phi(b),Phi(l)). Actual pairs enter J^2 after a finite
prefix. Darc has a smooth inverse on J. Put

    g(q)=Darc_inverse(q)-q, m=1/kappa-1>0,
    V(q)=integral_(q_star)^q g,
    E(q,r_prev)=V(q)+(q-r_prev)^2/2.

Equation (4) gives V''>=m. Thus

    (m/2)*(q-q_star)^2<=V(q)<=g(q)^2/(2m).

For v=q-r_prev and v_next=q_next-q, (2) gives
g(q_next)=theta*v-v_next. Writing
B_V=V(q)-V(q_next)-g(q_next)*(q-q_next), the exact identity is

    E_next-E_old
      =-g(q_next)^2/2-(1-theta^2)*v^2/2-B_V,
    B_V>=(m/2)*v_next^2.

It follows that E_old-E_next>=m E_next, equivalently

    E_next<=kappa E_old.                         (5)

The entire actual profile history converges to x_star. There is no
unproved velocity decay, forcing summability, branch-work budget,
period classification or fixed-metric assumption in this finish.

## 5. Direct SAME-original matrix completion for any number of rows

For clarity this completion is given in general shape rather than
invoking a theorem specialized to two physical rows. Let Q0=1/v0,
Q1=1 and Q_(n+1)=S_K(Q_n^2/Q_(n-1)). By induction the actual
matrix at time n and its actual auxiliary vector are

    M^n=diag(P_n) K diag(Q_(n+1)),
    v^n=Q_(n+1)/Q_n,
    P_n=r/[K(Q_n^2/Q_(n-1))] for n>=1.

The time-zero formula uses P0=1. If Z_n=Q_n^2/Q_(n-1), then
for n>=1 the same matrix is exactly the continuous projective map

    M^n_ij=[r_i/(K Z_n)_i]*K_ij
                *[c_j/sum_h K_hj r_h/(K Z_n)_h]. (6)

This formula is invariant under multiplying Z_n by any positive
scalar. After the profile prefix, convergence of both consecutive
profile parameters implies that the direction of d Z_n converges
to qhat_star,j=c_j/(1+k_j*x_star). Therefore the direction of Z_n
converges to qstar=d^-1 qhat_star. All its entries are positive.

The fixed profile equation implies S_K(qstar)=lambda*qstar for
some lambda>0. Put pstar=r/(K qstar). Then
K^T pstar=c/(lambda*qstar). The column-normalized limiting matrix
in (6) has columns c and rows lambda*r. Equality of the positive
marginal totals forces lambda=1. Consequently (6) converges to

    diag(pstar) K diag(qstar),

with both prescribed marginals and strictly positive factors. All
input gauges and the originally given auxiliary start have been
retained. This proves the stated original-matrix conclusion.

## 6. Scope and separate verification gates

The theorem applies to any positive rank-two kernel admitting the
stated three-class factorization and alignment, including mixed
physical rows. The reflection geometry and column-arc energy use
normalized column probabilities; equations (2), (6) and the limiting
matrix retain the actual marginals r,c with their original total.

It proves neither convergence of all rank-two data nor any rank-three
three-row or three-column claim. The explicit unbounded-contrast
uniform 3-by-3 application is written separately. Independent full
proof/source reviews, exact finite implementation controls and a
specialized Lean binding are separate gates. No production source,
query or README statement is changed by this analytic writeup.
