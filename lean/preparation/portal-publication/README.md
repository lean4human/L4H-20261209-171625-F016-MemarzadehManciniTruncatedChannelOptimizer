# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Memarzadeh–Mancini Conjecture 1 on minimum output entropy in a truncated Fock space

## Original statement

    Is it true that for every permitted $K,N,\varepsilon,t$ there exists a ket $\lvert\phi\rangle$ in one of the following two families with
    
    $$S\!\left(\Phi_{\varepsilon,t}(\lvert\phi\rangle\langle\phi\rvert)\right)
    \le S\!\left(\Phi_{\varepsilon,t}(\rho)\right).$$
    
    for every admissible input $\rho$?
    
    - A binomial state from Eq. (14), with integer $1\le M\le K$, $0\le\mu\le1$ and $M\mu=N$.
    
      $$\lvert B_{M,\mu}\rangle=\sum_{n=0}^{M}
    \sqrt{\binom{M}{n}\mu^n(1-\mu)^{M-n}}\lvert n\rangle.$$
    
    - A state from Eq. (11), with $\alpha\in\mathbb R$.
    
      $$\lvert\kappa_\alpha\rangle=\sqrt{1-N/K}\,\lvert 0\rangle+
    \sqrt{N/K}\,e^{i\alpha K}\lvert K\rangle.$$

## Source or original work

    Laleh Memarzadeh and Stefano Mancini, Minimum output entropy of a non-Gaussian quantum channel, arXiv:1605.04525v1 (15 May 2016), Phys. Rev. A 94, 022341. Section IV, Conjecture 1, PDF p. 4. The channel, energy constraint, entropy and kappa states are in Eqs. (3)–(5), (9)–(11) on p. 2. The binomial family is in Eq. (14) on p. 3.

## Definitions and assumptions

    Let $K\ge 1$ be an integer and use the Fock basis $\lvert 0\rangle,\ldots,\lvert K\rangle$ of $\mathbb C^{K+1}$. Fix $0\le N\le K$, $0\le\varepsilon\le1$ and $t\ge0$. The number operator is
    
    $$\mathcal N_K=\operatorname{diag}(0,\ldots,K).$$
    
    An admissible input $\rho$ is positive semidefinite with $\operatorname{Tr}\rho=1$ and $\operatorname{Tr}(\rho\mathcal N_K)=N$. Use the loss–dephasing channel from Eqs. (3)–(5) restricted to this subspace.
    
    $$\Phi_{\varepsilon,t}(\rho)=\sum_{j=0}^{K}\sum_{k=0}^{\infty}
    (A_jP_k)\rho(A_jP_k)^\dagger,\qquad
    f=1-e^{-2(1-\varepsilon)t},\quad \eta=\varepsilon t.$$
    
    $$A_j=\sum_{c=j}^{K}\sqrt{\binom{c}{j}}\,(1-f)^{(c-j)/2}f^{j/2}
    \lvert c-j\rangle\langle c\rvert,\qquad
    P_k=\sum_{c=0}^{K}\sqrt{\frac{(2c^2\eta)^k}{k!}}\,e^{-c^2\eta}
    \lvert c\rangle\langle c\rvert.$$
    
    The phase index $k$ still ranges over all nonnegative integers. Let $S(\sigma)=-\operatorname{Tr}(\sigma\log_2\sigma)$ be the von Neumann entropy, with $0\log_2 0=0$.
