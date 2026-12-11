# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Equal incident lengths and constant solutions on regular trees

## Original statement

    For each prime $q$, let $T_q$ be the infinite tree in which every vertex has degree $q+1$. Assign a strictly positive real length $\ell_{ij}=\ell_{ji}$ to each edge $i\sim j$. Suppose that the tree equations of motion hold on every edge and that there is a vertex $i$ for which $\ell_{ij}=\ell_{ik}$ for every pair of neighbors $j,k$ of $i$. Must there be a single real number $C$ such that $\ell_{ij}=C$ on every edge of $T_q$?

## Source or original work

    An Huang, Bogdan Stoica, Xuyang Xia and Xiao Zhong. Bounds on the Ricci curvature and solutions to the Einstein equations for weighted graphs. First arXiv version, 2020. Section Five, Subsection Two, Conjecture Three, printed page thirty-two and PDF page thirty-three.

## Definitions and assumptions

    In a tree, the geodesic length between adjacent vertices equals their assigned edge length. For each vertex, define the sums over its neighbors
    
    $$c_i=\sum_{j\sim i}\frac{1}{\ell_{ij}},\qquad d_i=\sum_{j\sim i}\frac{1}{\ell_{ij}^{2}}.$$
    
    The tree equation of motion on each edge $i\sim j$ is
    
    $$\frac{1}{\ell_{ij}}\left[\left(\frac{c_i}{d_i}\right)^2+\left(\frac{c_j}{d_j}\right)^2\right]-\frac{c_i}{d_i}-\frac{c_j}{d_j}=0.$$
    
    The equations hold on the full infinite tree with no boundary conditions.
