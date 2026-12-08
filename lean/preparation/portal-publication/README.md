# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ambrož–Kadlec–Masáková–Pelantová conjecture on the palindromic-length limsup for Thue–Morse factors

## Original statement

    Let $t=t_0t_1\cdots$ be the Thue–Morse word beginning with $a$, the fixed point of $a\mapsto ab$, $b\mapsto ba$. For a finite word $w$, let $|w|_{\mathrm{pal}}$ be the least number of nonempty palindromes whose concatenation is $w$. For each $n$, set $\operatorname{PL}_t(n)=\max_{i\ge 0}|t_it_{i+1}\cdots t_{i+n-1}|_{\mathrm{pal}}$. Does the conjectured equality hold?
    $$
    \limsup_{n\to\infty}\frac{\operatorname{PL}_t(n)}{\ln n}=\frac{3}{\ln 4}.
    $$

## Source or original work

    Ambrož, Kadlec, Masáková and Pelantová, arXiv:1812.00711v2, §4, p. 10, the final displayed formula following “This leads us to conjecture that”. Section 1, p. 2, defines the maximum over all factors of exactly the given length.

## Definitions and assumptions

    The maximum is over all starting positions $i\ge 0$ for factors of exactly $n$ consecutive letters. Decompositions into single letters bound the palindromic length of each factor by $n$. The ratio uses the natural logarithm and lengths $n\ge 2$.
