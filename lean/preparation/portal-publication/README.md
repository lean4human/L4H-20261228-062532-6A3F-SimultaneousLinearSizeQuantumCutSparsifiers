# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Linear size quantum cut sparsifiers for all local dimensions at once

## Original statement

    Is there an absolute $C>0$ such that for every integer $n\ge2$, every weight $w$ on $[n]$ and every $0<\varepsilon<1$, one can choose a weight $u$ on $[n]$ with $u_{ij}=0$ whenever $w_{ij}=0$ and $|\{(i,j):i<j,\ u_{ij}\ne0\}|\le Cn/\varepsilon^2$, so that the same $u$ satisfies $(1-\varepsilon)H_w^{(p)}\preceq H_u^{(p)}\preceq (1+\varepsilon)H_w^{(p)}$ for every integer $p\ge2$?

## Source or original work

    Yifeng Li asks for a single reweighting in all local dimensions. Arpon Basu and coauthors asked about sparsity for qubits. Akihiro Koide and Li give linear bounds at fixed local dimension. In a companion paper Li gives a simultaneous bound with a logarithmic loss.

## Definitions and assumptions

    Write $[n]=\{0,\ldots,n-1\}$. Weights are symmetric real matrices with nonnegative entries and zero diagonal. On $(\mathbb C^p)^{\otimes n}$ let $P_{ij}$ exchange factors $i$ and $j$ and set $H_w^{(p)}=\sum_{i<j}w_{ij}(I-P_{ij})$. Use the positive semidefinite order, so the bounds must hold on every complex vector. Disconnected graphs and isolated vertices are allowed.
