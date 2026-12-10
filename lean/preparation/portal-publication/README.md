# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bala’s totient-period conjecture for OEIS A305550

## Original statement

    Let $a(n)$ be the integer sequence with exponential generating function
    $$
    \sum_{n\ge 0} a(n)\frac{x^n}{n!}
    = \prod_{j\ge 1}\bigl(1+(e^x-1)^j\bigr).
    $$
    For every positive integer $m$, prove that $a(n)$ modulo $m$ is eventually periodic with a positive period dividing $\varphi(m)$, where $\varphi$ is Euler’s totient function. Equivalently, for each $m\ge 1$ there is an index $N\ge 0$ such that
    $$
    a(n+\varphi(m))\equiv a(n)\pmod{m}
    \qquad\text{for every } n\ge N.
    $$

## Source or original work

    OEIS A305550 (bibkey bala2022a305550). A305550, COMMENTS (%C), first conjecture in Peter Bala’s comment dated July 8, 2022, beginning “Conjecture: Let k be a positive integer.” The entry title gives the product and OFFSET (%O) gives the indexing.

## Definitions and assumptions

    The product is taken in $\mathbb{Q}[[x]]$. Each degree uses finitely many factors because $e^x-1$ has zero constant term. The coefficients $a(n)$ are obtained by multiplying the ordinary coefficient of $x^n$ by $n!$. The sequence starts at $a(0)=1$.
