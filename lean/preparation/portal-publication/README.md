# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s empirical ninth-order recurrence for six-row arrays (OEIS A233159)

## Original statement

    Let $a(n)$ count the $6\times n$ arrays over $\{0,1,2\}$ in which horizontally or antidiagonally adjacent entries never sum to $2$. Prove the empirical recurrence in OEIS A233159 for every integer $n>15$:
    
    $$
    \begin{aligned}
    a(n)={}&30a(n-1)-283a(n-2)+1038a(n-3)\\
    &-573a(n-4)-6705a(n-5)+21056a(n-6)\\
    &-27636a(n-7)+17216a(n-8)-4128a(n-9).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233159 (entry dated 5 December 2013), FORMULA (Empirical).

## Definitions and assumptions

    The width $n$ is a positive integer. Entries lie in $\{0,1,2\}$. For every horizontal pair $(i,j),(i,j+1)$ and every antidiagonal pair $(i,j+1),(i+1,j)$ within the array, the two entries have sum different from $2$. Each labeled array is counted individually. Vertical and main-diagonal pairs are unrestricted.
