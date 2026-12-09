# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Monkman–Sirker conjecture on the Schur concavity of configurational entropy

## Original statement

    For a parameter vector $c=(c_1,\dots,c_M)\in[0,1]^M$, let $X_1,\dots,X_M$ be independent Bernoulli random variables with $\Pr(X_i=1)=c_i$, and put $N_c=\sum_{i=1}^M X_i$. Define
    $$
    S(c)=\sum_{i=1}^M h(c_i),\qquad
    S_N(c)=-\sum_{k=0}^M \Pr(N_c=k)\log\Pr(N_c=k),\qquad
    S_c(c)=S(c)-S_N(c),
    $$
    where $h(p)=-p\log p-(1-p)\log(1-p)$. Define $S_c(d)$ by the same rule with parameters $d$. Show that for every finite dimension $M$, if $c$ majorizes $d$, then $S_c(c)\le S_c(d)$.

## Source or original work

    Kyle Monkman and Jesko Sirker, arXiv:2307.05820v1 (11 July 2023), §3.3, p. 7, opening paragraph.

## Definitions and assumptions

    Let $M\in\mathbb{N}$ and $c,d\in[0,1]^M$. Write $c^\downarrow$ and $d^\downarrow$ for their nonincreasing rearrangements. The majorization condition is $\sum_{i=1}^k c_i^\downarrow\ge\sum_{i=1}^k d_i^\downarrow$ for $1\le k<M$, with equality of the full sums. Use natural logarithms and the convention $0\log 0=0$.
