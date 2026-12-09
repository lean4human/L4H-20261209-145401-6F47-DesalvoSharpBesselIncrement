# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    DeSalvo’s Open Problem 8.1 on the sharp Bessel Stein factor

## Original statement

    Let \(k\) be a nonnegative integer, let \(\nu>0\), and let \(N\) have the discrete Bessel law \(\operatorname{Bes}(k,2\sqrt{\nu})\). Write \(p_n=\mathbb P(N=n)\), \(F(m)=\mathbb P(N\le m)\), and \(G(m)=\mathbb P(N\ge m)\). For each integer \(j\ge 1\) put
    \[
    H_{k,\nu}(j)=\frac{G(j+1)}{\nu}+\frac{F(j-1)}{j(j+k)}.
    \]
    Prove that \(H_{k,\nu}\) has maximum \((1-p_0)/\nu\) over \(j\ge 1\). By equation (8) this is the indicator-increment Stein factor \(\Lambda_{k,\nu}\). Prove also that for each fixed \(k\),
    \[
    \lim_{\nu\to+\infty}\nu\Lambda_{k,\nu}=1.
    \]
    The correction \(1-p_0=\mathbb P(N\ge 1)\) plays the role of the Poisson correction \(1-e^{-\lambda}\).

## Source or original work

    Stephen DeSalvo, Two moments suffice for Bessel approximation: Conditioned differences, contingency tables, and probabilistic divide-and-conquer, arXiv:2611.00263v2 (14 November 2026), DOI 10.48550/arXiv.2611.00263. §8, Open Problem 8.1, printed p. 23. Theorem 2.5(a), equation (8), printed p. 5, fixes the positive-index scope and the fixed-order limit.

## Definitions and assumptions

    The parameter in equation (2) is \(a=2\sqrt{\nu}>0\). Equivalently,
    \[
    p_n=\frac{w_n}{\sum_{i\ge 0}w_i},\qquad w_i=\frac{\nu^i}{i!(i+k)!}.
    \]
    In particular both tails in \(H_{k,\nu}\) include their stated endpoint. Equation (8) takes the supremum over arbitrary events \(A\subseteq\mathbb Z_{\ge 0}\) and the absolute increments \(\lvert g_A(j+1)-g_A(j)\rvert\) at positive integer indices \(j\), where \(g_A\) is the centered Stein solution (7) for \(\mathbf 1_A\).
