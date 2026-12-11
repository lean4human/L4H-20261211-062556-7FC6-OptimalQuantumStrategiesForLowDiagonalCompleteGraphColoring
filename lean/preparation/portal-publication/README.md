# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Optimal quantum strategies for complete-graph coloring at low diagonal weight

## Original statement

    Construct a general optimal quantum strategy for the following complete-graph coloring game. For every choice of the game parameters in the stated range, give the two local dimensions, the shared state and the measurement for each local input. Prove that its winning probability is at least that of every finite-dimensional quantum strategy for those parameters.
    
    The referee draws an ordered pair of vertices $(x,y)\in[n]^2$. Each pair with $x=y$ has probability $p/n$, and each pair with $x\ne y$ has probability $(1-p)/(n(n-1))$. Alice receives $x$ and Bob receives $y$. They return colors $a,b\in[m]$ and win exactly when $(x=y)\iff(a=b)$.
    
    For a strategy $S$ with state $\psi$ and local projections $A_x^a,B_y^b$, set
    $$c_{xy}(S)=\sum_{a\in[m]}\langle\psi,(A_x^a\otimes B_y^a)\psi\rangle.$$
    The winning probability to be maximized is
    $$W_{n,m,p}(S)=\frac{p}{n}\sum_{x\in[n]}c_{xx}(S)
    +\frac{1-p}{n(n-1)}\sum_{\substack{x,y\in[n]\\x\ne y}}\bigl(1-c_{xy}(S)\bigr).$$

## Source or original work

    Will Bolduc and Michael Jennings, Quantum Coloring Games on Complete Graphs, version one, 2026. Section Five, subsection One, opening paragraph, quantum clause of the first sentence and the request for a general strategy in the second sentence, printed page twenty-eight.

## Definitions and assumptions

    Let $n,m$ be natural numbers with $2\le m<n$, write $[k]=\{0,\ldots,k-1\}$, and let $p$ be real with
    $$0<p<\frac{2n-m}{(m+2)n-2m}.$$
    The players can prepare a shared state before receiving their inputs and cannot communicate after the inputs arrive. A pure strategy consists of arbitrary positive finite dimensions $d_A,d_B$, a unit vector $\psi\in\mathbb{C}^{d_A}\otimes\mathbb{C}^{d_B}$, and a complete projective measurement with outcomes in $[m]$ for each player's input. Each measurement is a family of pairwise orthogonal self-adjoint projections summing to the identity. Both synchronous and nonsynchronous strategies are allowed. Mixed strategies average pure-strategy winning probabilities, so an attained upper bound over pure strategies also bounds all mixtures.
