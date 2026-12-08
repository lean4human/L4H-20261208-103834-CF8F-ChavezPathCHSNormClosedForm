# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Complete homogeneous symmetric norms of paths (Chávez et al., Problem 1)

## Original statement

    Let $P_n$ be the path on $n\ge 1$ vertices and let $\lambda=(\lambda_1,\ldots,\lambda_n)$ consist of the real eigenvalues of its adjacency matrix, counted with multiplicity. For even $d\ge 2$, the complete homogeneous symmetric (CHS) norm in §1.1 is defined by
    
    $$h_d(x_1,\ldots,x_n)=\sum_{\substack{\alpha_1,\ldots,\alpha_n\ge 0\\ \alpha_1+\cdots+\alpha_n=d}} x_1^{\alpha_1}\cdots x_n^{\alpha_n},\qquad \|P_n\|_d=h_d(\lambda)^{1/d}.$$
    
    Problem 1 asks for $\|P_n\|_d$ for every even $d\ge 4$. To give an explicit value, write $d=2m$ and set
    
    $$B_{n,m}=\sum_{k=0}^{\lfloor m/(n+1)\rfloor}\left[\binom{L}{r_k}-2\binom{L}{r_k-1}+\binom{L}{r_k-2}\right],\qquad L=2m+n-1,\quad r_k=m-k(n+1).$$
    
    Use $\binom{L}{r}=0$ for integer $r<0$ or $r>L$. Show that for every $n\ge 1$ and $m\ge 2$,
    
    $$h_{2m}(\lambda)=B_{n,m},\qquad \|P_n\|_{2m}=B_{n,m}^{1/(2m)}.$$

## Source or original work

    Ángel Chávez, Sarah Fullerton, Sam LaFortune, Keyron Linarez, Nethmin Liyanage, Justin Son, Tyler Ting, Extremal polynomial norms of graphs, arXiv:2311.04689v3 (29 June 2026). §5, Problem 1 (p. 14), with §1.1, equation (1.1) and Theorem 1.4 (p. 2), the graph norm definition (p. 3), and §2.1, Path graphs (p. 5).

## Definitions and assumptions

    The adjacency matrix has entries $1$ at pairs of consecutive vertices and $0$ elsewhere. The degree is an even integer $d=2m\ge 4$ and $n\ge 1$. The norm uses the nonnegative real $d$-th root. The lower binomial index is evaluated in $\mathbb Z$.
