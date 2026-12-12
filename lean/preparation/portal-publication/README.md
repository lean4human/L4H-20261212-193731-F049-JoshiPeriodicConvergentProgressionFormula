# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Joshi’s Conjecture 6.1.2 on monochromatic progressions at multiples of convergent denominators

## Original statement

    Let $\alpha=[0;a_1,a_2,\ldots]$ be irrational with $0<\alpha<\tfrac12$ and an eventually periodic simple continued fraction. Write $q_n$ for the denominator of the $n$th convergent, with $q_{-1}=0$, $q_0=1$, and $q_{n+1}=a_{n+1}q_n+q_{n-1}$ for $n\ge0$. Write $\{x\}=x-\lfloor x\rfloor$ for the fractional part.
    
    Define the one-sided Sturmian word by $s_i=b$ if $\{(i+1)\alpha\}\in[1-\alpha,1)$ and $s_i=a$ otherwise, for $i\ge0$. For an integer $d\ge1$, let $A_\alpha(d)$ be the greatest length $\ell$ such that $s_i=s_{i+d}=\cdots=s_{i+(\ell-1)d}$ for some $i\ge0$. Set $g_\alpha(d)=\min\{\{d\alpha\},1-\{d\alpha\}\}$.
    
    For each integer $y\ge1$, let $N$ be the least positive index with $g_\alpha(q_N)\le\alpha/y$. Is it true that $N=1$ when $y=1$, and that $N=k+1$ whenever $q_k<y\le q_{k+1}$ for an integer $k\ge0$, with the following equality for every integer $n\ge N$?
    
    $$
    A_\alpha(yq_n)=\left\lceil\frac{1-\alpha}{y\alpha^{n+1}}\right\rceil .
    $$

## Source or original work

    Gandhar Joshi. Automatic sequences from algebraic, dynamical, and computational perspectives. PhD thesis, The Open University, 2025. Section 6.1, Conjecture 6.1.2, printed page 118.

## Definitions and assumptions

    The slope range $0<\alpha<\tfrac12$ comes from the normalization in Chapter 4. The periodicity follows the usage of Theorem 2.3.7 and Section 6.1, which includes expansions with a finite initial segment before the repeating block. The range $n\ge N$ for the displayed formula comes from Proposition 4.4.8, cited immediately before the conjecture.
