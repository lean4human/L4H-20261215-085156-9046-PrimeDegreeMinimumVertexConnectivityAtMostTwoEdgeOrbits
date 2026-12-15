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

## Source attribution

Authors: Nino Bašić, Primož Potočnik

Location: Section 6, printed page 15, paragraph 1, the question on the smallest vertex connectivity for the specified primes.

Bašić and Potočnik posed the question and supplied the atom structure in Section 4.2, the lower bound in Corollary 6, and the witness construction in Proposition 17. The supplied independently reviewed derivation proves that adjacent atoms are completely joined at prime degree when connectivity is below the valency, yielding the exact criterion. The fixed Trureturing development for issue 44475 settles the degree-thirteen instance.

Previous manuscript commit: `d8fbbb1a1b715124ce1f89d7a8bec504f198d790`

## 中文题名

至多两个边轨道的素数度图的最小点连通度

## 中文题面

对每个满足 $d\ge 13$ 且 $d\equiv 1\pmod{6}$ 的素数 $d$，在所有有限连通简单 $d$ 正则图 $G$ 中，若要求全自同构群 $\operatorname{Aut}(G)$ 在无序边集上至多有两个轨道，最小点连通度 $f(d)$ 是多少？

证明对每个整数 $0\le k<d$，存在满足 $\kappa(G)=k$ 的这类图 $G$，当且仅当存在整数 $a,m\ge 2$ 使得 $k=ma$，并且存在一个有 $a$ 个顶点的连通简单 $s$ 正则图 $H$，其中 $s=d-k$ 且 $1\le s<a$，其全自同构群 $\operatorname{Aut}(H)$ 在顶点集和无序边集上分别传递。

证明每个通过此判据的 $k$ 都能由恰有 $2k$ 个顶点的这类图实现，且 $f(d)$ 是通过判据的最小 $k$，在 $2f(d)$ 个顶点上达到。

## 中文假设

对连通非完全图 $G$，令 $\kappa(G)$ 为使余下的诱导子图不连通所需删除的最少顶点数。对完全图，规定 $\kappa(K_n)=n-1$。全自同构群由所有保持邻接关系的顶点置换组成。图 $G$ 的阶数可为任意有限阶。

有界检验按升序扫描从 $B_d=(2d+7)/3$ 到 $d-1$ 的整数 $k$。由 $d$ 的同余条件可知 $B_d$ 为整数。对满足 $a,m\ge 2$ 与 $k=ma$ 的每个有序因子对 $(a,m)$，令 $s=d-k$。若 $s\ge a$ 或 $as$ 为奇数，则跳过该因子对。枚举 $a$ 个带标号顶点上的全部 $2^{\binom{a}{2}}$ 个简单图并检验连通性和度数。对保留下来的图，枚举全部 $a!$ 个顶点置换以确定其自同构，再检验两项传递性。只需考虑 $a\le \lfloor(d-1)/2\rfloor$。

通过判据的候选值可由 $2k$ 点图 $K_{m,m}[H]$ 实现。该图的两侧各由 $m$ 个互不相交的 $H$ 副本组成，两侧之间的边全部加入。取 $H=K_2$、$a=2$、$m=(d-1)/2$ 保证 $k=d-1$ 通过判据。

## 中文来源说明

Nino Bašić 和 Primož Potočnik，《Connectivity of graphs with two edge orbits》，arXiv:2612.18646v1，2026 年，第 6 节印刷页 15 第 1 段。
