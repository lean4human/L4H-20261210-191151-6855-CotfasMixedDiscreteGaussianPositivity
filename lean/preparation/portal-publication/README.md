# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cotfas’s conjecture on positivity of mixed discrete-variable Gaussian states

## Original statement

    Let $s\ge1$ be an integer, $d=2s+1$, $h>0$, and let $\sigma$ be a real symmetric positive-definite $2\times2$ covariance matrix. Define the zero-displacement continuous Gaussian Wigner function
    $$
    W_\sigma(q,p)=\frac{2}{h\sqrt{\det\sigma}}\exp\!\left(-\frac{2\pi}{h}\begin{pmatrix}q&p\end{pmatrix}\sigma^{-1}\begin{pmatrix}q\\p\end{pmatrix}\right).
    $$
    
    On the complex Hilbert space of functions $\psi:\{-s,\ldots,s\}\to\mathbb C$, define the displaced parity operator for $n,k\in\{-s,\ldots,s\}$ by
    $$
    (\widetilde\Pi(n,k)\psi)(m)=e^{4\pi i k(m-n)/d}\psi(2n-m).
    $$
    
    The mixed discrete Gaussian construction is the signed lattice sum and trace normalization
    $$
    S_\sigma(n,k)=\sum_{\alpha,\beta\in\mathbb Z}(-1)^{\alpha\beta}W_\sigma\!\left(\left(n+\frac{\alpha d}{2}\right)\sqrt{\frac hd},\left(k+\frac{\beta d}{2}\right)\sqrt{\frac hd}\right),
    $$
    $$
    A_\sigma=\sum_{n,k=-s}^{s}S_\sigma(n,k)\widetilde\Pi(n,k),\qquad \widetilde\rho_\sigma=\frac{A_\sigma}{\operatorname{tr}A_\sigma}.
    $$
    
    Prove or disprove the following conjecture for every such $s,h,\sigma$. Suppose the covariance satisfies the uncertainty condition
    $$
    \sigma+i\begin{pmatrix}0&1\\-1&0\end{pmatrix}\succeq0.
    $$
    Then the trace normalization is well-defined and yields a density operator, i.e.
    $$
    \widetilde\rho_\sigma\succeq 0,\qquad \operatorname{tr}\widetilde\rho_\sigma=1.
    $$

## Source or original work

    Nicolae Cotfas, “Frame-dependent coherence of Gaussian quantum states,” arXiv:2610.05623v1 (2026), DOI: 10.48550/arXiv.2610.05623. Printed and PDF p. 3, left column, “Mixed DVGS,” immediately after Eq. (22). As concern ρ̃_σ, we do not know if (11) is sufficient in order to have ρ̃_σ ≥ 0. Based on our numerical investigations, we conjecture that this is true.

## Definitions and assumptions

    The argument $2n-m$ is taken modulo $d$, using its unique representative in $\{-s,\ldots,s\}$. The indices $\alpha,\beta$ range over all integers; the shifts $\alpha d/2,\beta d/2$ in the Wigner arguments are real. The symbol $\succeq0$ denotes Hermitian positive semidefiniteness over $\mathbb C$. The normalization in Eq. (22) is $c^{\prime}_\sigma=(\operatorname{tr} A_\sigma)^{-1}$. The conclusion includes existence of this normalization, since it requires trace one.
