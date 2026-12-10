# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp separable CHSH bound under imprecise qubit measurements

## Original statement

    For every common inaccuracy bound $\varepsilon\in[0,1]$, show that the greatest value of $W(\rho;A_1,A_2,B_1,B_2)$ over separable two-qubit states and admissible observables is $V(\varepsilon)$, where
    
    $$
    \begin{aligned}
    \varepsilon_0 &= \tfrac12-\tfrac{1}{2\sqrt2},\\
    V(\varepsilon)&=
    \begin{cases}
    4(1-2\varepsilon)\sqrt{\varepsilon(1-\varepsilon)}
    +\sqrt{2-16\varepsilon(1-\varepsilon)(1-2\varepsilon)^2}, & \varepsilon\le \varepsilon_0,\\
    2, & \varepsilon>\varepsilon_0.
    \end{cases}
    \end{aligned}
    $$
    
    Thus every feasible choice gives a value at most $V(\varepsilon)$, and for each $\varepsilon$ there is a feasible choice attaining it.

## Source or original work

    Simon Morelli, Hayata Yamasaki, Marcus Huber and Armin Tavakoli (2022). Entanglement detection with imprecise measurements. Physical Review Letters 128, 250501. DOI 10.1103/PhysRevLett.128.250501. arXiv:2202.13131v2. Page 2, Two-qubit systems, paragraph introducing the CHSH quantity and Eq. (6). Appendix B, page 6, Eqs. (B1)–(B6).

## Definitions and assumptions

    On each qubit the target observables are the Pauli matrices $X=\begin{pmatrix}0&1\\1&0\end{pmatrix}$ and $Z=\begin{pmatrix}1&0\\0&-1\end{pmatrix}$, in that order. The lab observables $A_1,A_2$ on the first qubit and $B_1,B_2$ on the second are Hermitian $2\times2$ complex matrices. Each lab observable $M$ must have $I-M$ and $I+M$ positive semidefinite, so its two measurement effects are $(I+M)/2$ and $(I-M)/2$. The four calibration inequalities are
    
    $$
    \begin{aligned}
    \operatorname{Re}\operatorname{tr}(A_1X)&\ge 2-4\varepsilon,&
    \operatorname{Re}\operatorname{tr}(A_2Z)&\ge 2-4\varepsilon,\\
    \operatorname{Re}\operatorname{tr}(B_1X)&\ge 2-4\varepsilon,&
    \operatorname{Re}\operatorname{tr}(B_2Z)&\ge 2-4\varepsilon.
    \end{aligned}
    $$
    
    The state $\rho$ belongs to the real convex hull of product matrices $\sigma\otimes\tau$, where $\sigma$ and $\tau$ are positive semidefinite $2\times2$ complex matrices of trace one. The CHSH witness is
    
    $$
    W(\rho;A_1,A_2,B_1,B_2)
    =\operatorname{Re}\operatorname{tr}\!\left[\rho\left(
    A_1\otimes B_1+A_1\otimes B_2+A_2\otimes B_1-A_2\otimes B_2
    \right)\right].
    $$
