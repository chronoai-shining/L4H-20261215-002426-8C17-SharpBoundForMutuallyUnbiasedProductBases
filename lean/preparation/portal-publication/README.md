# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cardinality bound for mutually unbiased product bases

## Original statement

    Let $H=\bigotimes_{r=1}^{n}\mathbb C^{d_r}$ have total dimension $D=\prod_{r=1}^{n}d_r$ and let $m=\min_{1\le r\le n}d_r$. Prove that any family of pairwise mutually unbiased orthonormal product bases in $H$ contains at most $m+1$ bases. When every local dimension $d_r$ is a prime power, give a construction attaining $m+1$ for the specified tensor decomposition and prove that it satisfies the same conditions.

## Source or original work

    Daniel McNulty and Stefan Weigert, Mutually Unbiased Bases in Composite Dimensions, arXiv version two, March 2026. Section Six point Seven, page 42, upper-bound question and Theorem Six point Eight.

## Definitions and assumptions

    Assume $n\ge 2$, every $d_r\ge 2$, and $D$ is not a prime power. A product basis is an orthonormal basis each of whose vectors is a tensor $\bigotimes_{r=1}^{n}v_r$ of unit vectors $v_r\in\mathbb C^{d_r}$. The local factors may vary independently from vector to vector. Two bases are mutually unbiased if $|\langle x,y\rangle|^2=1/D$ for every vector $x$ of the first basis and every vector $y$ of the second.
