# A finite ordering proof of the required three-flow mass bound

Root, 2026-11-17 UTC. Complete alternative derivation BEFORE implementation
of TraceFlow.lean. It proves the SAME9beta detector interface in the
fully reviewed433-line formal route8ee62c41, via an internal7beta estimate.
All frozen sources and theorem statements are preserved. No code or
numerical evaluation is used to justify the mathematics below.

## 1. Nonnegative flow and its threshold graph

Let f be any nonnegative3-by-3 real flow with zero diagonal, and beta>=0.
Assume for each distinct pair and each three pairwise distinct labels

    f_ij*f_ji<=beta^2,
    f_ij*f_jk*f_ki<=beta^3.

Put Eij iff i!=j and f_ij>beta. Opposite high edges would have product
strictly greater than beta^2. A directed high triangle would have product
strictly greater than beta^3. These assertions include beta=0, since
all high entries are then strictly positive. Thus E has no directed cycle.

On three labels it has a total topological ordering a,b,c. This is a
finite six-edge propositional assertion: put A=E01,B=E02,C=E10,D=E12,
E=E20,F=E21. The forbidden conjunctions are AC,BE,DF,ADE,BFC. Exhausting
the64 Boolean assignments proves that at least one of

    not C,E,F; not E,C,D; not A,F,E;
    not F,A,B; not B,D,C; not D,B,A

holds. These are respectively the six orders012,021,102,120,201,210.
Consequently every backward edge in the chosen order has f<=beta.
No selected graph is transported along an orbit; this is a single-flow
finite identity used anew at each input.

## 2. Exact weighted divergence inequality

Let divergence_i=sum_j f_ji-sum_j f_ij, so sum divergence=0. In the order
a,b,c assign levels0,1,2, or equivalently centered levels-1,0,1. Exact
finite sum interchange gives

    -divergence_a+divergence_c
      =f_ab+2f_ac+f_bc-f_ba-2f_ca-f_cb.

It follows EXACTLY that

    sum_(i,j) f_ij-(-divergence_a+divergence_c)
      =2f_ba+3f_ca+2f_cb-f_ac<=7beta.

Every backward entry is at most beta, and f_ac>=0. Also
-divergence_a+divergence_c<=|divergence_a|+|divergence_c|
<=sum_i|divergence_i|. Hence

    sum_(i,j) f_ij<=sum_i|divergence_i|+7beta
                  <=sum_i|divergence_i|+9beta.    (1)

This proves the required9beta bound without constructing min-subtracted
flows or a runtime topological sort. Its internal stronger estimate
is not needed to change any terminal constant or final input criterion.

## 3. Actual posterior specialization and installed implementation path

For the literal positive diag-one K and positive input q, set
f_ij=rowProb(K,q)_ij off the diagonal and zero on it. Let beta be the
literal maximum six off-diagonal K entries from TraceParameters. It is
positive. Actual row probabilities sum to one and are in[0,1]. Their
literal pair/triangle product identities are

    Aij*Aji=Kij*Kji*Aii*Ajj,
    Aij*Ajk*Aki=Kij*Kjk*Kki*Aii*Ajj*Akk.

Positivity and the off-entry upper bounds give exactly the two product
hypotheses in Section1. Moreover divergence_j=massK(q)_j-1 because each
row sum is one and the same diagonal is removed from the incoming and
outgoing totals. Therefore(1) derives the actual detector interface

    sum_(i!=j)rowProb(K,q)_ij
      <=sum_j|massK(q)_j-1|+9beta.

No original history, supplied channel or assumed flow property is a
premise of that actual specialization. Diagonal normalization, K/q
positivity and beta's literal definition discharge all hypotheses.

Implementation uses only existing finite real sums, Fin3 case elimination,
ordered-ring multiplication, abs bounds and field identities. The actual
rowProb/rowDen/positivity/sum and alpha/beta API bodies were read in
PosteriorOverlap.lean and TraceParameters.lean before this route was
written. Finite propositional cases are kernel checked; no native_decide,
external enumeration, solver result or unverified graph certificate is
an axiom. Final9beta detector use and the rest of8ee are unchanged.
Independent full mathematical/API reviews are required before new code.
