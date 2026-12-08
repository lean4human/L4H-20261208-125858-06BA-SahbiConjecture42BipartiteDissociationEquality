# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sahbi’s Conjecture 4.2 on bipartite dissociation equality

## Original statement

    For a graph $G$ and a positive integer $k$, a vertex set $I$ is $k$-independent if each vertex of the induced subgraph $G[I]$ has degree strictly less than $k$. Let $\beta_k(G)$ be the maximum cardinality of a $k$-independent set.
    
    A set $S\subseteq V(G)$ is $k$-star-forming if for every $v\in V(G)\setminus S$, the induced subgraph $G[S\cup\{v\}]$ contains a copy of $K_{1,k}$ as a subgraph and the copy contains $v$. Extra edges among the leaves are allowed. Such a set is inclusion-minimal if no proper subset is $k$-star-forming. Let $SF_k(G)$ be the maximum cardinality of an inclusion-minimal $k$-star-forming set.
    
    For every finite bipartite simple graph $G$, does the following equality hold?
    $$
    \beta_2(G)=SF_2(G).
    $$

## Source or original work

    Rafik Sahbi, Upper k-Star-Forming Sets, k-Independence, and Upper Domination, arXiv:2610.03785v2 (6 October 2026), DOI 10.48550/arXiv.2610.03785. §4, printed p. 4, Conjecture 4.2 (Bipartite dissociation equality). The induced-degree condition is in §1 (p. 1) and star formation and minimality are in Definition 2.1 (p. 2).

## Definitions and assumptions

    Take $G$ to be a finite bipartite simple graph and fix $k=2$ for the conjecture.
