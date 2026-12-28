# Ma’s conjecture on nondegenerate zeros of the chirped circulant system in odd dimensions

## Original statement

For every odd integer $n=2h+1\ge 3$, does Ma’s chirped circulant system with $c_i=i$ have a nondegenerate real zero? More precisely, is there a real phase array $\theta$ with $E_{ij}(\theta)=0$ for every $0\le i<j\le h$ such that the real derivative of $\theta\mapsto (E_{ij}(\theta))_{i<j}$ at this array is bijective?

## Source or original work

Qiyuan Ma states this conjecture in Section five after proving existence of solutions through dimension sixty-seven. The system arises in constructing orthogonal bases of symmetric unitary matrices.

## Definitions and assumptions

Let $\omega=\exp(2\pi\mathrm{i}/n)$. The free phases are $\theta^{(i)}_r\in\mathbb R$ for $0\le i\le h$ and $1\le r\le h$. Fix $\theta^{(i)}_0=0$. For $0\le d<n$ define
$$k^{(i)}_d=\frac{1}{n}\sum_{\ell=0}^{n-1}\exp\!\big(\mathrm{i}\theta^{(i)}_{\min(\ell,n-\ell)}\big)\omega^{\ell d},$$
$$E_{ij}(\theta)=\sum_{d=0}^{n-1}\omega^{(i-j)(h+1)d^2} k^{(i)}_d\overline{k^{(j)}_d}.$$
Take the real and imaginary parts of each component with $i<j$ as separate real outputs. The Jacobian has $h(h+1)$ rows and columns. The factor $h+1$ is the inverse of $2$ modulo $n$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section five, Conjecture eleven on a nondegenerate real solution for the prescribed chirps

https://zenodo.org/records/24246318/files/paper.pdf

Paper 6b32455e05bc58848664f3c6 / 3 / phases

SHA-256: f6b592b72b0d3d2fb907b72518860ce4e299da27b4cc83471ec7522c4e6533bc

Section 5.1, page 6, Conjecture 11, first sentence on a nondegenerate real solution

For every odd $n\ge 3$, the system $F_n=0$ (with $c_i=i$) has a nondegenerate real solution.
