# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fukś–Fatès question on the exact asymptotic density of diploid rule 10–245

## Original statement

    Consider the diploid cellular automaton 10–245 on the infinite lattice $\mathbb{Z}$, started from the symmetric Bernoulli law. At each time step, sites update simultaneously and, conditional on the current configuration, independently use rule 10 with probability $1-\lambda$ and rule 245 with probability $\lambda$.
    
    Let $d_t(\lambda)=\Pr(s_i(t)=1)$ be the density at time $t$, which is independent of $i$ by translation invariance. Does the following identity hold for every $\lambda\in[0,1]$?
    
    $$\lim_{t\to\infty} d_t(\lambda)=\frac{1}{4}+\frac{\lambda}{2}.$$

## Source or original work

    Henryk Fukś and Nazim Fatès, Analysis of the Asymptotic Density of Endogamous Diploid Cellular Automata, arXiv:2607.01917v1 (2 July 2026). §5 (Conclusions), final paragraph before Acknowledgments, p. 22. The process and density are defined in §2, pp. 3–5, and the transition table for 10–245 is in §3.2, p. 10.

## Definitions and assumptions

    Initially the sites are independent, each with probability $1/2$ of being in state $1$. If $(x,y,z)$ are the left, centre and right states, rule 10 outputs $(1-x)z$ and rule 245 outputs $1-(1-x)z$. Thus the probability of output $1$ is $\lambda+(1-2\lambda)(1-x)z$. The parameter range includes the deterministic rules at $\lambda=0$ and $\lambda=1$.
