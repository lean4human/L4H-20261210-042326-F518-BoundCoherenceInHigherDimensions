# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do bound-coherent states exist in every dimension at least three?

## Original statement

    Does each integer dimension $d\ge 3$ admit a bound-coherent state for the two-copy concentration protocol? The state must be a positive semidefinite matrix $\rho$ with $\operatorname{tr}\rho=1$ and $[\rho,L]\ne 0$. It must differ from every equal-amplitude pure state $|\psi\rangle\langle\psi|$ with coordinates $\psi_n=e^{i\theta_n}/\sqrt{d}$ for real phases $\theta_n$.
    
    For the same state, every allowed unitary $V$ and every integer $1\le j\le d-1$ must satisfy
    $$
    M^{(j)}\!\left(\operatorname{tr}_B\!\left[V(\rho\otimes\rho)V^\dagger\right]\right)
    \le M^{(j)}(\rho)
    $$
    The input is the product state of two identical copies of $\rho$. The partial trace $\operatorname{tr}_B$ gives the marginal on $A$.

## Source or original work

    Benjamin Stratton, Chung-Yun Hsieh, and Paul Skrzypczyk, Unspeakable Coherence Concentration, arXiv:2512.04255v1 (2025). § IX (Discussion), final paragraph, printed p. 5 and PDF p. 5. “We leave it open to determine if such states exist in higher dimensions.”

## Definitions and assumptions

    Use the number basis $\{|n\rangle\}_{n=0}^{d-1}$ of $\mathbb C^d$ and the truncated number observable $L=\sum_{n=0}^{d-1}n|n\rangle\langle n|$. The two subsystems $A$ and $B$ have the same dimension $d$. An allowed unitary $V$ on $\mathbb C^d\otimes\mathbb C^d$ satisfies $[V,L\otimes I+I\otimes L]=0$.
    
    For a matrix $X$, its $j$th mode $X^{(j)}$ retains the entries $X_{rs}$ with $r-s=j$ and sets the other entries to zero. Set $M^{(j)}(X)=\|X^{(j)}\|_1$, where $\|P\|_1=\operatorname{tr}\sqrt{P^\dagger P}$ is the trace norm.
