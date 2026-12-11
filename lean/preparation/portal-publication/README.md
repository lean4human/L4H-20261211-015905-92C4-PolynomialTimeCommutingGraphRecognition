# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Polynomial-time recognition of commuting graphs within three graph classes

## Original statement

    Is there a deterministic polynomial-time algorithm that, given a finite simple undirected graph $X$ promised to be perfect, a cograph, or chordal, decides whether $X$ is isomorphic to the commuting graph $\Gamma(G)$ of some finite group $G$?
    
    The vertex set of $\Gamma(G)$ is the whole group $G$. Two distinct vertices $g$ and $h$ are adjacent exactly when $gh=hg$. A single algorithm must accept every realizable graph in the promised classes and reject every other graph in those classes.

## Source or original work

    V. Arvind, Peter J. Cameron, Xuanlong Ma, and Natalia V. Maslova, Aspects of the commuting graph, arXiv:2305.07301v5 (2025). Section 1, Question 3, page 3.

## Definitions and assumptions

    A graph is perfect if $\chi(H)=\omega(H)$ for every induced subgraph $H$, where $\chi(H)$ is the chromatic number and $\omega(H)$ is the clique number. A cograph has no induced path on four vertices, and a chordal graph has no induced cycle of length at least four.
    
    The Lean target encodes a graph on $n$ labeled vertices as $n$ ones, a zero separator, and the adjacency matrix in row order. A deterministic single-tape Turing machine must reach its accepting or rejecting state within $C(L+1)^d$ steps on every promised input, where $L$ is the input length and $C$ and $d$ are fixed natural numbers. Existence of a realizing group is expressed by the existence of a group law on the vertex set.
