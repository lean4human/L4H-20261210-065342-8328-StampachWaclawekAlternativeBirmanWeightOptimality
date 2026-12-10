# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Štampach–Waclawek Conjecture 5.6(i) on optimality of the alternative Birman weight

## Original statement

    Is $\tilde\rho^{(\ell,p)}$ an optimal discrete $p$-Hardy–Rellich–Birman weight for every positive integer $\ell$ and every real $p>1$?
    
    For a real sequence $w=(w_n)_{n\ge\ell}$, write
    $$
    E(u)=\sum_{n=\ell}^{\infty}|(\nabla^\ell u)_n|^p,\qquad
    W_w(u)=\sum_{n=\ell}^{\infty}w_n|u_n|^p.
    $$
    Being a weight means that $w_n\ge0$ for all $n\ge\ell$ and $E(u)\ge W_w(u)$ for every $u\in H_0^\ell$. Optimality requires all three properties below.
    
    1. **Criticality.** Every weight $v$ with $v_n\ge w_n$ for all $n\ge\ell$ satisfies $v=w$.
    2. **Non-attainability.** If $u\in H^\ell$, $W_w(u)<\infty$, and $E(u)=W_w(u)$, then $u=0$.
    3. **Optimality near infinity.** For every integer $m\ge\ell$ and every $\varepsilon>0$, there is $u\in H_0^m$ with $E(u)<(1+\varepsilon)W_w(u)$.

## Source or original work

    František Štampach and Jakub Waclawek, Optimal discrete $p$-Hardy–Rellich–Birman inequalities, arXiv:2605.25238v1 (2026). Conjecture 5.6(i), p. 28. The parameter sequence and weight are defined in (2.16)–(2.17), p. 9, using (2.2)–(2.3), pp. 3–4. Definitions 2.1–2.2, pp. 4–5, specify optimality.

## Definitions and assumptions

    Let $\ell$ be a positive integer and $p>1$ a real number. All test sequences are complex-valued and indexed by $\mathbb Z$. For every integer $m\ge\ell$, let $H^m$ consist of the sequences vanishing at every $n<m$, and let $H_0^m$ be its finitely supported subspace.
    
    Set $(\nabla u)_n=u_n-u_{n-1}$ and $(\operatorname{div}u)_n=u_{n+1}-u_n$. Write $\nu^{\langle a\rangle}=\nu|\nu|^{a-1}$ for $\nu\ne0$ and $a>0$, with $0^{\langle a\rangle}=0$. Define
    $$
    \tilde g_n=n^{1-1/p}\prod_{j=1}^{\ell-1}(n-j)\quad(n\ge0),\qquad \tilde g_n=0\quad(n<0).
    $$
    Use the alternative weight
    $$
    \tilde\rho_n^{(\ell,p)}
    =\frac{(-1)^\ell\bigl[\operatorname{div}^{\ell}((\nabla^\ell\tilde g)^{\langle p-1\rangle})\bigr]_n}{\tilde g_n^{p-1}}
    \qquad(n\ge\ell),
    $$
    where the signed power acts pointwise before the $\ell$-fold divergence.
