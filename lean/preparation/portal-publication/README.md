# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    De Bruijn and Erdős’s conjecture on divergence of the largest consecutive-arc excess

## Original statement

    Define the optimal constant by
    
    $$\Lambda_r=\inf_a\limsup_{n\to\infty} nM_n^{(r)}(a).$$
    
    The excess $\Lambda_r-r$ tends to $+\infty$ as $r$ runs through the positive integers. Equivalently, for every real $K$ there exists an integer $R\ge1$ such that $\Lambda_r>r+K$ for every integer $r\ge R$.

## Source or original work

    N. G. de Bruijn and Paul Erdős, Sequences of points on a circle, Nederl. Akad. Wetensch. Proc. 52 (1949), 14–17, also published in Indagationes Mathematicae 11 (1949), 46–49. Section 6, p. 17 (parallel p. 49), first expression in the conjecture, in the normalization explicitly restated by Korsky v2, §1, pp. 2–3. Definitions in §1, p. 14 (parallel p. 46).

## Definitions and assumptions

    Let $a=(a_k)_{k\ge1}$ range over all infinite sequences of pairwise distinct points on the circle $\mathbb{R}/\mathbb{Z}$ of circumference $1$. For $n\ge r\ge1$, arrange the first $n$ points in cyclic order and form the $n$ cyclic gaps, including the gap across the cut. Write $M_n^{(r)}(a)$ and $m_n^{(r)}(a)$ for the maximum and minimum of the $n$ sums of $r$ consecutive gaps. Each sum is measured in a fixed direction around the circle, and $m_n^{(r)}(a)>0$. In the asymptotic definitions, $n$ tends to infinity for each fixed $r$. The limsup in n and the infimum over sequences are taken in the extended nonnegative reals.
