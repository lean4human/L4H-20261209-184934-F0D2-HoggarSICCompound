# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Existence of a SIC-compound of Hoggar symmetric informationally complete sets in dimension eight

## Original statement

    Can eight Hoggar symmetric informationally complete sets (SICs) form a SIC-compound in $\mathbb{C}^8$? Use the common three-qubit Pauli action $D_j$ and the Pauli label set $J=\mathbb{F}_2^3\times\mathbb{F}_2^3$. Seek eight fiducial vectors $f_0,\ldots,f_7\in\mathbb{C}^8$ and put $\psi_{jk}=D_j f_k$.
    
    For every $k\in\{0,\ldots,7\}$ and all $j,\ell\in J$, the $k$th orbit satisfies the SIC overlap identity
    
    $$
    |\langle\psi_{jk},\psi_{\ell k}\rangle|^2=\frac{8\delta_{j\ell}+1}{9}.
    $$
    
    For every $j\in J$ and all $k,m\in\{0,\ldots,7\}$, the vectors with the common label $j$ satisfy
    
    $$
    \langle\psi_{jk},\psi_{jm}\rangle=\delta_{km}.
    $$
    
    Thus for each $j$ these eight vectors form an orthonormal basis.

## Source or original work

    Armin Tavakoli, Ingemar Bengtsson, Nicolas Gisin, and Joseph M. Renes, Compounds of symmetric informationally complete measurements and their application in quantum key distribution, arXiv:2007.01007v1 (2 July 2020), Phys. Rev. Research 2, 043122 (2020). DOI 10.1103/PhysRevResearch.2.043122. arXiv:2007.01007v1, p. 3, left column, “On existence in d = 5, 6, 7, 8,” final sentences of the paragraph citing [3, 51, 52]. The overlap identity and the two compound conditions are on p. 1, Eq. (1) and Properties I–II.

## Definitions and assumptions

    Index the computational basis by $b\in\mathbb{F}_2^3$. For $j=(x,z)\in J$, use the Pauli representative
    
    $$
    (D_j u)(b)=(-1)^{z\cdot(b\oplus x)}u(b\oplus x).
    $$
    
    Here $\oplus$ is bitwise XOR, $z\cdot c$ is the binary dot product, and $\delta$ denotes the Kronecker delta. The inner product is $\langle u,v\rangle=\sum_b \overline{u(b)}v(b)$. In this formulation the eight SICs are the orbits of the fiducials under this three-qubit Pauli action.
