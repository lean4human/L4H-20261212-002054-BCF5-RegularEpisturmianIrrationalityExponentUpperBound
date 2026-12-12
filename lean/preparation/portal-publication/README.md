# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Improving the irrationality exponent bound for regular episturmian words with bounded partial quotients

## Original statement

    Let $b\ge 2$ be an integer and let $t=t_1t_2\cdots$ be a one-sided word over the base-$b$ digits. The real number defined by this expansion is
    $$\xi_{t,b}=\sum_{n\ge 1}\frac{t_n}{b^n}.$$
    
    Let $\Delta=y_1y_2\cdots$ be a directive word over these digits. For a finite word $w$, write $w^{(+)}$ for the shortest palindrome with prefix $w$. Define $u_0=\varepsilon$ and $u_{k+1}=(u_k y_{k+1})^{(+)}$ for $k\ge 0$. The limit of these nested prefixes is the standard episturmian word $c_\Delta$. The word $t$ is episturmian with directive word $\Delta$ if it has the same finite contiguous factors as $c_\Delta$. Write the directive word in maximal constant runs as $\Delta=x_1^{a_1}x_2^{a_2}\cdots$. The lengths $a_k\ge 1$ are the partial quotients. The word is regular of period $d\ge 2$ when $x_1,\ldots,x_d$ are pairwise distinct and $x_{k+d}=x_k$ for every $k\ge 1$.
    
    The irrationality exponent $\mu(\xi)$ is the supremum of the real $\rho$ for which $|\xi-p/q|<q^{-\rho}$ holds for infinitely many reduced rationals $p/q$ with $q>0$. The Diophantine exponent $\operatorname{dio}(t)$ is the supremum of the real $\rho$ for which $t$ has arbitrarily long prefixes $UV^e$ with $|UV^e|/(|U|+|V|)\ge\rho$. Here $U$ and $V$ are finite words, $V\ne\varepsilon$, and $V^e$ is a prefix of $VV\cdots$ of length at least $|V|$. Both suprema can take the value $+\infty$.
    
    Proposition 7.3 gives the upper bound $(2K+1)^3(\operatorname{dio}(t)+1)$ when the number of length-$n$ factors is at most $Kn$ for all sufficiently large $n$, with $K$ an integer. For a regular word of period $d$, the number of factors is $(d-1)n+1$, so $d$ is the least admissible $K$.
    
    Find and prove an explicit improved upper bound $U_b(t)$, which may use the directive data of $t$, for every such regular episturmian word with bounded partial quotients and every allowed base. The estimate must satisfy
    $$\mu(\xi_{t,b})\le U_b(t)<(2d+1)^3\bigl(\operatorname{dio}(t)+1\bigr).$$
    
    For period two, the equality $\mu(\xi_{t,b})=\operatorname{dio}(t)$ is known. The requested estimate must also cover the higher periods.

## Source or original work

    Jarkko Peltomäki, “Initial nonrepetitive complexity of regular episturmian words and their Diophantine exponents,” European Journal of Combinatorics, volume 118, 2024, article 103942. DOI 10.1016/j.ejc.2024.103942. Section Eight, Problem Eight dot Eight, printed page forty-six of the third arXiv version.

## Definitions and assumptions

    The word is aperiodic, meaning it is not ultimately periodic. Its directive word is regular of period $d\ge 2$. There is an integer $M$ such that $1\le a_k\le M$ for every $k\ge 1$. The base is any integer $b\ge 2$ in which every letter of $t$ is a valid digit.
