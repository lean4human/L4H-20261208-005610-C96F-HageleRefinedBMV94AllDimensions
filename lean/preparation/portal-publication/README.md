# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hägele’s refined Bessis–Moussa–Villani lower bound at (9,4) in all finite dimensions

## Original statement

    Let $H,K\in M_d(\mathbb C)$ be Hermitian. Let $\mathcal W_{9,4}$ be the set of $\binom{13}{4}=715$ ordered words containing nine first letters and four second letters. Evaluate $w(e^H,e^K)$ by replacing the letters by $e^H$ and $e^K$ and multiplying in the order of the word. Does the following inequality hold for every finite dimension $d$ and all such $H,K$?
    
    $$
    \frac{1}{715}\sum_{w\in\mathcal W_{9,4}}
    \operatorname{Tr}\bigl(w(e^H,e^K)\bigr)
    \;\ge\;\operatorname{Tr}\bigl(\exp(9H+4K)\bigr).
    $$
    
    The average is real because reversing the words pairs complex conjugate traces. The trace on the right is real because $\exp(9H+4K)$ is Hermitian. Lean expresses the inequality in $\mathbb R$ by taking the real parts.

## Source or original work

    Daniel Hägele, On the lower bound of the refined Bessis–Moussa–Villani conjecture: proof of the cases S6,3 and S7,3 for 3 × 3 matrices, arXiv:2611.00129v1 (29 October 2026), DOI 10.48550/arXiv.2611.00129. Equation (1), lower inequality `(Lₙ,ₘ)` in §1, specialized to (9,4). Theorem 1 (PDF p. 2) covers d ≤ 2, which leaves the all-dimensions claim outside the proved range. §7 (PDF p. 8) identifies earlier cases in that range.

## Definitions and assumptions

    The matrices H and K are complex Hermitian and have the same finite size. Matrix exponentials are defined by the power series, and the trace is unnormalized. The Lean target also includes d = 0, where both sides are zero.
