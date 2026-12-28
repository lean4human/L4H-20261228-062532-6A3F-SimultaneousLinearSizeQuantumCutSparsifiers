# Linear size quantum cut sparsifiers for all local dimensions at once

## Original statement

Is there an absolute $C>0$ such that for every integer $n\ge2$, every weight $w$ on $[n]$ and every $0<\varepsilon<1$, one can choose a weight $u$ on $[n]$ with $u_{ij}=0$ whenever $w_{ij}=0$ and $|\{(i,j):i<j,\ u_{ij}\ne0\}|\le Cn/\varepsilon^2$, so that the same $u$ satisfies $(1-\varepsilon)H_w^{(p)}\preceq H_u^{(p)}\preceq (1+\varepsilon)H_w^{(p)}$ for every integer $p\ge2$?

## Source or original work

Yifeng Li asks for a single reweighting in all local dimensions. Arpon Basu and coauthors asked about sparsity for qubits. Akihiro Koide and Li give linear bounds at fixed local dimension. In a companion paper Li gives a simultaneous bound with a logarithmic loss.

## Definitions and assumptions

Write $[n]=\{0,\ldots,n-1\}$. Weights are symmetric real matrices with nonnegative entries and zero diagonal. On $(\mathbb C^p)^{\otimes n}$ let $P_{ij}$ exchange factors $i$ and $j$ and set $H_w^{(p)}=\sum_{i<j}w_{ij}(I-P_{ij})$. Use the positive semidefinite order, so the bounds must hold on every complex vector. Disconnected graphs and isolated vertices are allowed.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section 15. Question two on simultaneous quantum cut sparsification

https://zenodo.org/records/25679025/files/comparison-interchange-processes-weighted-graphs-linear-size-quantum-cut-sparsifiers-fixed-local-dimension.pdf

Paper 6b31f9b805bc58848664e906 / 3 / cut

SHA-256: 60dc3572171f3ba57a211e5a563aa10e66174dc1d64dd260cd87f1746da5b60f

Section 15, page 32, question (2)

Is there an absolute constant $C$ such that for every $n \ge 2$, every weight $w$ on $[n]$ and every $0 < \varepsilon < 1$ there is a weight $w'$ on $[n]$ with $w'_{ij} = 0$ whenever $w_{ij} = 0$, with $\mathrm{supp}(w') \le Cn/\varepsilon^2$, and with $(1 - \varepsilon)H_w^{(p)} \preceq H_{w'}^{(p)} \preceq (1 + \varepsilon)H_w^{(p)}$ for every $p \ge 2$?
