# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Saaltink’s Conjecture 3 on the representability of q-transversal matroids

## Original statement

    Let $F=\mathbb{F}_q$ be a finite field and let $X=(X_1,\ldots,X_k)$ be a finite indexed family of subspaces of $F^m$. For each subspace $U\le F^m$, let $r_X(U)$ be the largest dimension of a partial $q$-transversal of $X$ contained in $U$.
    
    Show that there exist a field extension $K/F$, a nonnegative integer $r$, and a matrix $G\in K^{r\times m}$ such that, for every subspace $U\le F^m$,
    $$
    \operatorname{rank}_K(GS_U^{\mathsf T})=r_X(U),
    $$
    where the rows of $S_U$ form a basis of $U$ and its entries are viewed in $K$. The same matrix $G$ represents the rank on all subspaces.

## Source or original work

    Mark Saaltink, A theory of q-transversals, arXiv:2503.12201v1 (2025). §4.2, Conjecture 3 (p. 14). Representability is defined in §3.2 (pp. 7–8). Partial q-transversals and their q-matroid are given in Definition 14 and Theorem 15 (pp. 8–10).

## Definitions and assumptions

    A subspace $T\le F^m$ is a partial $q$-transversal of $X$ if, for every vector basis $B$ of $T$, there is an injection $f:B\to\{1,\ldots,k\}$ with $b\notin X_{f(b)}$ for all $b\in B$. These subspaces are the independent subspaces of the $q$-transversal matroid of $X$.
