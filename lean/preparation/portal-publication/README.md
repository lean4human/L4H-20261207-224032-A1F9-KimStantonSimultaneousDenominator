# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kim–Stanton Conjecture 8.3 on denominators for simultaneous parameter shifts

## Original statement

    Define the coefficients of the quotient with simultaneous shifts by the formal identity
    
    $$\sum_{n\ge 0}\gamma_n(a,b,c)z^n=\frac{F(aq,bq;cq;q,z)}{F(a,b;c;q,z)}.$$
    
    For every integer $n\ge 0$, show that there exists a polynomial $P_n\in\mathbb Z[a,b,c,q]$ satisfying
    
    $$\frac{\gamma_n(a,b,c)}{1-c}=\frac{P_n(a,b,c,q)}{D_n},\qquad D_n=\prod_{k=0}^{n}(1-cq^k)^{\left\lfloor\frac{n+1}{k+1}\right\rfloor}.$$

## Source or original work

    Jang Soo Kim and Dennis Stanton, Three families of q-Lommel polynomials, arXiv:2105.10096v3 (29 October 2021), §8, Conjecture 8.3, p. 22.

## Definitions and assumptions

    Let $a,b,c,q$ be independent indeterminates, put $R=\mathbb Z[a,b,c,q]$ and let $K=\operatorname{Frac}(R)$. The series and their quotient are formal power series in $z$ over $K$. Use the standard basic hypergeometric series
    
    $$F(A,B;C;q,z)={}_2\phi_1(A,B;C;q,z)=\sum_{r\ge 0}\frac{(A;q)_r(B;q)_r}{(C;q)_r(q;q)_r}z^r,\qquad (u;q)_r=\prod_{j=0}^{r-1}(1-uq^j).$$
    
    The empty product is $1$, so the denominator series has constant coefficient $1$ and can be inverted in $K[[z]]$.
