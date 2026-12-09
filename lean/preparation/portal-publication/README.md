# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The pure-state conjecture for the Hameedi–Tavakoli–Marques–Bourennane inequality

## Original statement

    In the Hameedi–Tavakoli–Marques–Bourennane (HTMB) random access code, Alice prepares a state for each pair of trits $x=(x_1,x_2)\in\mathbb{Z}_3^2$. Bob uses a three-outcome measurement $(M_b)_{b\in\mathbb{Z}_3}$ to guess $x_1$ or $(N_b)_{b\in\mathbb{Z}_3}$ to guess $x_2$. The input pair and the choice of coordinate are uniform. Prove that in every finite dimension, if the preparations are pure and satisfy both operational equivalences below, the average success probability obeys
    
    $$
    \mathcal{A}_{\mathrm{HTMB}}
    =\frac{1}{18}\sum_{x\in\mathbb{Z}_3^2}
    \bigl(\operatorname{Re}\operatorname{tr}(P_xM_{x_1})
    +\operatorname{Re}\operatorname{tr}(P_xN_{x_2})\bigr)
    \le \frac{2}{3}.
    $$

## Source or original work

    Armin Tavakoli, Emmanuel Zambrini Cruzeiro, Roope Uola, and Alastair A. Abbott, Bounding and Simulating Contextual Correlations in Quantum Theory, arXiv:2010.04751v3 (4 June 2021), PRX Quantum 2, 020334 (2021), DOI 10.1103/PRXQuantum.2.020334. Section IV.B, “Mixed states as resources for quantum contextuality,” printed and PDF p. 7, Eq. (33) and the paragraph ending “we conjecture this to indeed be the case exactly” at footnote 6.

## Definitions and assumptions

    Fix any $d\in\mathbb{N}$. For every $x\in\mathbb{Z}_3^2$, let $\psi_x\in\mathbb{C}^d$ be a unit vector and set $P_x=|\psi_x\rangle\langle\psi_x|$. The effects $M_b$ and $N_b$ are positive semidefinite $d\times d$ matrices with $\sum_b M_b=\sum_b N_b=I_d$. For each of the modular sums $x_1+x_2$ and $x_1+2x_2$, the uniform mixtures of the three preparations in each of its three fibres are equal. Equivalently, with the indexing arithmetic taken modulo $3$, assume
    
    $$
    \sum_{x\,:\,x_1+a x_2=k}P_x
    =\sum_{x\,:\,x_1+a x_2=0}P_x
    \qquad(a\in\{1,2\},\ k\in\mathbb{Z}_3).
    $$
