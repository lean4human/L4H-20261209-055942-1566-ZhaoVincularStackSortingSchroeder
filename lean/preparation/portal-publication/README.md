# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Large Schröder numbers for 23-1-avoiding stack sorting (Zhao’s Conjecture 3.30)

## Original statement

    Let $n\ge 1$ and let $\pi$ be a permutation of $\{1,\ldots,n\}$. Process $\pi$ from left to right with an initially empty stack. A stack word $w$, read from top to bottom, contains the vincular pattern $23\!-\!1$ if there are positions $i,i+1,k$ with $i+1<k$ and $w_k<w_i<w_{i+1}$.
    
    Push the next input entry whenever the resulting stack avoids $23\!-\!1$. Otherwise, pop the top entry to the output and retry the same input entry. Once the input is exhausted, pop the remaining stack to the output. Write $\operatorname{SC}_{23\!-\!1}(\pi)$ for the output.
    
    Let $\operatorname{Sort}_n(\operatorname{SC}_{23\!-\!1})$ consist of the permutations whose output avoids the classical pattern $231$. Thus, for an output $v$, there are no positions $i<j<k$ with $v_k<v_i<v_j$.
    
    Prove or disprove that for every integer $n\ge 1$,
    $$
    \bigl|\operatorname{Sort}_n(\operatorname{SC}_{23\!-\!1})\bigr|=S_{n-1},
    $$
    where $S_m$ is the $m$th large Schröder number.

## Source or original work

    William Zhao, Stack-Sorting with Stacks Avoiding Vincular Patterns, arXiv:2410.17057v1 (19 October 2024). §3.2, Conjecture 3.30, printed p. 11 (PDF page 11). Theorem 3.28 characterizes the sorting class by pattern avoidance. The exact enumeration is posed in Conjecture 3.30.

## Definitions and assumptions

    The length is a positive integer. The large Schröder numbers (OEIS A006318) are indexed by $S_0=1$ and
    $$
    S_{m+1}=S_m+\sum_{r=0}^{m} S_r S_{m-r}\qquad(m\ge 0).
    $$
