# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum Vertex Connectivity at Prime Degree with at Most Two Edge Orbits

## Original statement

    For each prime $d\ge 13$ with $d\equiv 1\pmod{6}$, what is the minimum vertex connectivity $f(d)$ among all finite connected simple $d$-regular graphs $G$ whose full automorphism group $\operatorname{Aut}(G)$ has at most two orbits on unordered edges?
    
    Prove that for each integer $0\le k<d$, such a graph $G$ with $\kappa(G)=k$ exists if and only if there are integers $a,m\ge 2$ with $k=ma$ and a connected simple graph $H$ on $a$ vertices that is $s$-regular for $s=d-k$ with $1\le s<a$, such that $\operatorname{Aut}(H)$ acts transitively on the vertices and transitively on the unordered edges.
    
    Show that each $k$ passing this test is realized by such a graph on exactly $2k$ vertices, and that $f(d)$ is the least $k$ passing the test and is attained on $2f(d)$ vertices.

## Source or original work

    Nino Bašić and Primož Potočnik, Connectivity of graphs with two edge orbits, arXiv:2612.18646v1, 2026, Section 6, printed page 15, paragraph 1.

## Definitions and assumptions

    For a connected noncomplete graph $G$, let $\kappa(G)$ be the smallest number of vertices whose deletion leaves a disconnected induced subgraph. For a complete graph, set $\kappa(K_n)=n-1$. The full automorphism group consists of all adjacency-preserving vertex permutations. The order of $G$ ranges over all finite orders.
    
    For the bounded test, scan integers $k$ from $B_d=(2d+7)/3$ through $d-1$ in increasing order. The congruence on $d$ makes $B_d$ an integer. For each ordered factor pair $(a,m)$ with $a,m\ge 2$ and $k=ma$, put $s=d-k$ and discard the pair if $s\ge a$ or $as$ is odd. Enumerate the $2^{\binom{a}{2}}$ labelled simple graphs on $a$ vertices, checking connectedness and degree. Enumerate the $a!$ vertex permutations to find the automorphisms of each remaining graph and check the two transitivity conditions. It suffices to use $a\le \lfloor(d-1)/2\rfloor$.
    
    The graph $K_{m,m}[H]$ realizes a successful candidate on $2k$ vertices. It joins two disjoint unions of $m$ copies of $H$ by adding every edge between the two sides. The choice $H=K_2$, $a=2$ and $m=(d-1)/2$ guarantees a hit at $k=d-1$.
