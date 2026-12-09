# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Baumeler–Tselentis–Wolf’s weak versus definite causal correlations under Definition 14

## Original statement

    For every $n\ge 2$, does the polytope $\mathcal P_n^{\mathrm{causal}}$ of single-output correlations with definite causal order equal the weakly causal polytope $\widetilde{\mathcal P}_n^{\mathrm{causal}}=U(\widetilde Q_n^{\mathrm{src}})$ from Definition 14? The lift uses the quantifier over every facet-defining inequality as displayed in Eq. (63).

## Source or original work

    Ämin Baumeler, Eleftherios-Ermis Tselentis and Stefan Wolf, Graphical Tests of Causality, arXiv:2511.22552v1, 27 November 2025. §6, p. 28, first open question in the paragraph beginning “The present research raises a series of immediate open problems.” Definitions 7, 13 and 14, Eq. (37) and Eqs. (58)–(63), pp. 16 and 24. The single-output scenario and probability coordinates are defined in §3, Definition 1, p. 7.

## Definitions and assumptions

    Let $E=\{(s,r)\in[n]^2:s\ne r\}$, with $[n]=\{0,\ldots,n-1\}$ and $n\ge 2$. The sender–receiver label $(s,r)$ is public. The sender gets the input bit $x$, and only the receiver outputs a bit. A correlation is a real table $p^x_e=p(0\mid s,r,x)\in[0,1]$ for $x\in\{0,1\}$ and $e=(s,r)\in E$. The probability of output 1 is $1-p^x_e$.
    
    In Definition 7, $\mathcal P_n^{\mathrm{causal}}$ consists of the tables admitting
    $$p^x_{(s,r)}=\lambda_r k_{(s,r)}+(1-\lambda_r)\ell^x_{(s,r)},$$
    where $\lambda_r\ge 0$, $\sum_r\lambda_r=1$, and all entries of $k$ and $\ell$ lie in $[0,1]$. The weight $\lambda_r$ is the probability that receiver $r$ is first, shared by all arcs with that receiver and both inputs. The table $k$ is independent of $x$.
    
    The graph polytope $\widetilde Q_n^{\mathrm{src}}$ of Definition 13 consists of $y\in\mathbb R^E$ satisfying $0\le y_e$ for every $e$, $y_e\le 1$ for every $e$ when $n\ge 3$, and $\sum_{r\in[n]}y_{(f(r),r)}\le n-1$ for every fixed-point-free $f:[n]\to[n]$. A facet inequality $w\cdot y\le c$ has $w\ne 0$, is valid throughout that polytope, and has a nonempty equality face of affine dimension $|E|-1$.
    
    In Definition 14, $\widetilde{\mathcal P}_n^{\mathrm{causal}}$ consists of the tables in the probability box satisfying
    $$\sum_{e\in E}\phi_e w_e(p^0_e-p^1_e)\le c$$
    for every such facet inequality $(w,c)$ and every independent choice $\phi\in\{-1,+1\}^E$. This includes the lifts of the coordinate lower facets $-y_e\le 0$. The prose following Definition 14 describes kefalopoda inequalities and their sign changes. The target follows the displayed quantifier in Eq. (63).
