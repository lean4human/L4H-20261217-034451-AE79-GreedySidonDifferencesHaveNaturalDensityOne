# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do the positive differences of the Mian–Chowla sequence have natural density one? (Erdős Problem 340)

## Original statement

    Let $D=\{a_j-a_i:1\le i<j\}$ be the set of positive differences of terms of the sequence. For a positive integer $d$, membership in $D$ means that there are $a,b\in A$ with $a+d=b$. The positive value of $d$ forces $b>a$, so truncated subtraction on natural numbers gives the same difference.
    
    For each positive integer $N$, let $I_N=\{1,\ldots,N\}$, the integers in $[1,N]$. Does $D$ have natural density one? That is, does
    $$\lim_{N\to\infty}\frac{|D\cap I_N|}{N}=1$$
    hold, with the ratio taken in $\mathbb{R}$?
    
    Equivalently, is there a set $S$ of positive integers that contains every missing positive difference and has natural density zero, meaning
    $$\lim_{N\to\infty}\frac{|S\cap I_N|}{N}=0\,?$$
    Indeed, for $M=\mathbb{Z}_{>0}\setminus D$ one has $|M\cap I_N|=N-|D\cap I_N|$. If $S$ exists, $0\le |M\cap I_N|/N\le |S\cap I_N|/N$, so the missing proportion tends to zero. If the present proportion tends to one, take $S=M$.

## Source or original work

    T. F. Bloom, Erdős Problems, Problem 340, comment below the main statement (2025). The Formal Conjectures authors record the density-zero exception reading.

## Definitions and assumptions

    Start the Mian–Chowla (greedy Sidon) sequence with $a_1=1$. For each $n\ge 1$, let $a_{n+1}$ be the least integer greater than $a_n$ for which the sums $a_i+a_j$ over all index pairs $1\le i\le j\le n+1$ are pairwise distinct. This includes the doubles $a_i+a_i$. Write $A=\{a_n:n\ge 1\}$.
