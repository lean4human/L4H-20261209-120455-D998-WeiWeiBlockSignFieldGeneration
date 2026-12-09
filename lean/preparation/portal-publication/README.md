# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Real cyclotomic field generation by block-sign Dirichlet series values

## Original statement

    For integers $M,n\ge1$, define the block-sign Dirichlet series
    
    $$
    S_n(M)=\sum_{\substack{j\ge1\\j\ \mathrm{odd}}}\frac{\operatorname{sgn}(\sin(\pi j/(2M)))}{j^{2n+1}}.
    $$
    
    Write $\omega_d=\exp(2\pi i/d)$ and $F_M=\mathbb Q(\omega_{d(M)})\cap\mathbb R$, where
    
    $$
    d(M)=\begin{cases}4M&\text{if }M\text{ is even},\\M&\text{if }M\text{ is odd}.\end{cases}
    $$
    
    Prove that for every $M,n\ge1$ the normalized series value generates $F_M$ over $\mathbb Q$, so that
    
    $$
    \mathbb Q\!\left(\frac{S_n(M)}{\pi^{2n+1}}\right)=F_M.
    $$

## Source or original work

    Jesse D. Wei and Guo Wei, Odd Zeta Values and the Secant Kernel, I: Cyclotomic Approximants from the Discrete Cosine Transform, arXiv:2612.03542v1 (2 December 2026). §6(1), “Degrees of block-sign values,” p. 19. Definition 3.14 and Theorem 3.17 on p. 8 give the series and field.

## Definitions and assumptions

    The sum runs over the positive odd integers. For $M,n\ge1$ it converges absolutely and each sine in the summand is nonzero. All fields are viewed inside $\mathbb C$.
