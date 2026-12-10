# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Infinitely Many Non-Star Trees with Laplacian Peak State Transfer (Coutinho–Guo–Schmeits, 7.1)

## Original statement

    Let $T$ be a finite simple tree with adjacency matrix $A$ and diagonal degree matrix $D$. Put $L=D-A$ and $U(t)=\exp(\mathrm{i}tL)$ for $t\in\mathbb{R}$. For each distinct eigenvalue $\theta$ of $L$, let $E_\theta$ be the orthogonal projection onto its eigenspace. Define the spectral bound on the transfer amplitude from $u$ to $v$ by
    $$
    B(L)_{v,u}=\sum_{\theta\in\operatorname{spec}(L)}\bigl|(E_\theta)_{v,u}\bigr|.
    $$
    There is Laplacian peak state transfer from $u$ to $v$ if $u\ne v$ and some real time $\tau$ satisfies $|U(\tau)_{v,u}|=B(L)_{v,u}$.
    
    Are there infinitely many pairwise nonisomorphic trees with Laplacian peak state transfer, each outside every star isomorphism class $K_{1,m}$? Equivalently, for every integer $N\ge 0$, is there such a tree on at least $N$ vertices that admits this transfer between some pair of distinct vertices?

## Source or original work

    Gabriel Coutinho, Krystal Guo, and Vincent Schmeits, Peak state transfer in continuous quantum walks, arXiv:2505.11986v4. §7, Open Problem 7.1, printed p. 21 (PDF p. 21). The Laplacian is defined in §2, p. 4, and the spectral bound and peak state transfer in §3, pp. 4–5.

## Definitions and assumptions

    The trees are finite, simple, and unweighted. The exclusion is up to graph isomorphism for every $m\ge 0$. The transfer condition concerns attainment of the spectral bound, whose value may be below $1$.
