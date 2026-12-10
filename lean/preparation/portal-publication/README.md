# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The 22-term recurrence conjecture for OEIS A233200

## Original statement

    For each positive integer $n$, let $a(n)$ count the $n\times6$ arrays with entries in $\{0,\ldots,7\}$ satisfying all of the following conditions.
    
    - The top-left entry is $0$.
    - Horizontally or vertically adjacent entries, and entries in cells $(i,j+1)$ and $(i+1,j)$ whenever both are in the array, are distinct and have sum different from $7$.
    - In row-major order, every occurrence of $2,3,4,5,6$ has a strictly earlier $1$, every occurrence of $3,4,5$ has a strictly earlier $2$, and every occurrence of $4$ has a strictly earlier $3$.
    
    Prove the empirical recurrence in OEIS A233200. For every integer $n\ge24$, the following identity holds in $\mathbb{Z}$.
    
    $$
    a(n)=\sum_{j=1}^{22}c_j\,a(n-j).
    $$
    
    The signed coefficients, indexed by lag, are given below.
    
    $$
    \begin{aligned}
    c_{1}&=2624 \\
    c_{2}&=-2916352 \\
    c_{3}&=2023751680 \\
    c_{4}&=-1022873305088 \\
    c_{5}&=396210733056000 \\
    c_{6}&=-117075448369774592 \\
    c_{7}&=24978582014512857088 \\
    c_{8}&=-3235719238675389743104 \\
    c_{9}&=32228191279027496943616 \\
    c_{10}&=79127659192314522138312704 \\
    c_{11}&=-14330945495506960134011092992 \\
    c_{12}&=573127552562903399144703918080 \\
    c_{13}&=175763191005253023447780744495104 \\
    c_{14}&=-41436012082310191504073111849926656 \\
    c_{15}&=7185129802334419767282615543889133568 \\
    c_{16}&=-1237277610717122610430160500786185895936 \\
    c_{17}&=170446905899499762382455179339748584980480 \\
    c_{18}&=-17499361001276181422067502561786112042336256 \\
    c_{19}&=1430383734999503249937564429831586312219525120 \\
    c_{20}&=-95447189449711067045772874206934987245596180480 \\
    c_{21}&=4407340875076004112707987073660040981149921574912 \\
    c_{22}&=-93536104789177786765035829293842113257979682750464
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233200 (entry dated 5 December 2013). OEIS A233200, FORMULA (%F), the sole line beginning “Empirical: a(n) = 2624*a(n-1)” and specifying n > 23. The sequence name and OFFSET (%O) 1,1 define a(n).

## Definitions and assumptions

    Colours may be absent. Each array meeting the stated conditions contributes one to the count. The row-major order visits each row from left to right and visits the rows from top to bottom.
