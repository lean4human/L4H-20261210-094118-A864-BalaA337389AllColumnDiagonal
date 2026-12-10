# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bala’s diagonal coefficient conjecture for all columns of OEIS A337389

## Original statement

    Prove that a normalized pair exists for every natural number $k$, and that for every such pair $d,A$ and every natural number $n$ (including $0$),
    $$[x^n]A(x)=[x^n]\left(\frac{(1+(k-2)x+x^2)(1+x)^2}{(1-x)^2}\right)^n.$$
    Here $[x^n]$ denotes extraction of the coefficient of $x^n$. Thus the proposed diagonal coefficient formula gives every entry of every column of the array.

## Source or original work

    Peter Bala, conjecture dated May 3, 2022, in Seiichi Manyama’s OEIS A337389 (revision #40). OEIS A337389, revision #40, NAME (the defining nested radical and indices), and the final FORMULA entry, “Conjecture: the k-th column entries, k >= 0,” signed Peter Bala, May 03 2022.

## Definitions and assumptions

    Work in the ring $\mathbb{Q}[[x]]$ of formal power series with rational coefficients. For each $k\in\mathbb{N}$, with $0$ included, put
    $$\Delta_k(x)=1-2(k+4)x+((k-4)x)^2.$$
    The source array $T(n,k)$ has column generating series
    $$A_k(x)=\sqrt{\frac{1+(k-4)x+\sqrt{\Delta_k(x)}}{2\Delta_k(x)}},\qquad T(n,k)=[x^n]A_k(x).$$
    Both square roots are taken with value $1$ at $x=0$. Equivalently, a normalized pair $d,A\in\mathbb{Q}[[x]]$ for column $k$ satisfies
    $$d(0)=1,\quad d^2=\Delta_k,\quad A(0)=1,\quad A^2=\frac{1+(k-4)x+d}{2\Delta_k}.$$
    The denominators $2\Delta_k(x)$ and $(1-x)^2$ are invertible as formal series. All arithmetic in the formulas is over $\mathbb{Q}$, including the differences $k-4$ and $k-2$.
