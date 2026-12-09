# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the halving-partition count 2-regular? (Alekseyev, §6)

## Original statement

    For each nonnegative integer \(n\), let \(a(n)\) count the halving partitions of \(n\) of all lengths. A halving partition is a finite ordered list of positive integers \(p_1,\dots,p_k\) of sum \(n\). Set \(p_0=n\) and require
    \[
    p_i\in\left\{\left\lfloor p_{i-1}/2\right\rfloor,\left\lceil p_{i-1}/2\right\rceil\right\}
    \qquad(1\le i\le k).
    \]
    The empty list is the unique halving partition of \(0\).
    
    Is \(a(n)\) 2-regular? That is, do there exist an integer \(d\ge 1\), integer sequences \(b_0,\dots,b_{d-1}\) with \(b_0(n)=a(n)\), and fixed integers \(c^{(0)}_{ij},c^{(1)}_{ij}\) such that, for every \(0\le i<d\) and every \(n\ge 0\),
    \[
    b_i(2n)=\sum_{j=0}^{d-1}c^{(0)}_{ij}b_j(n),\qquad
    b_i(2n+1)=\sum_{j=0}^{d-1}c^{(1)}_{ij}b_j(n)?
    \]

## Source or original work

    Max A. Alekseyev, Halving Partitions and Hyperbinary Expansions, arXiv:2611.01243v1 (2026). §6 (Discussion), second paragraph, printed p. 18. Definition 1 and the convention for a(0) are on printed p. 1.

## Definitions and assumptions

    Coincident lower and upper halves give a single allowed value. Repeated parts are allowed, including successive terminal \(1\)s. The dimension \(d\) is unrestricted apart from positivity, and the family members need not be distinct or linearly independent.
