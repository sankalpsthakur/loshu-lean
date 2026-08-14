# Lo Shu as operator, Hamiltonian, and transformer

Date occupancy: **24 / 12 / 1999**.
Reproduce: `python3 scripts/spectral.py`.
This is linear algebra on the square, not a forecast.

The Lean agent is separately proving the magic-square combinatorics.
Physlib is the wrong home (that library is continuum/quantum mechanics in Lean).
The Hamiltonian here is the **symmetric part of a 3×3 real matrix**, plus a
**line-incidence operator** on the 9-cell complex.

## 1. The square as a linear map \(L : \mathbb{R}^3 \to \mathbb{R}^3\)

\[
L =
\begin{pmatrix}
4 & 9 & 2 \\
3 & 5 & 7 \\
8 & 1 & 6
\end{pmatrix}
\]

Combinatorial facts (magic): every row, column, and both diagonals sum to 15.
Algebraic consequences:

- \(\operatorname{tr} L = 15\)
- \(L\mathbf{1} = 15\,\mathbf{1}\) where \(\mathbf{1}=(1,1,1)^\top\)
- \(\det L = 360\)
- Characteristic polynomial
  \[
  \chi_L(\lambda)=\lambda^3-15\lambda^2+24\lambda-360
  =(\lambda-15)(\lambda^2+24)
  \]
- Spectrum
  \[
  \sigma(L)=\bigl\{15,\; i\sqrt{24},\; -i\sqrt{24}\bigr\}
  =\bigl\{15,\; 2i\sqrt{6},\; -2i\sqrt{6}\bigr\}
  \]

So \(L\) is a **rank-1 magic projector plus a pure rotation/circulation** in the
plane orthogonal to \(\mathbf{1}\). It is **not normal**:
\(\|LL^\top-L^\top L\|_F=24\sqrt{2}\approx 50.91\). Left and right eigenbases
differ. A transformer-style interpretation is therefore closer to a
**non-Hermitian mixer** than to a unitary gate.

Singular values (energy scales of the mixing):

\[
\sigma(L)=\bigl\{15,\; 4\sqrt{3},\; 2\sqrt{3}\bigr\}
\approx\{15,\; 6.928,\; 3.464\}
\]

Condition number \(\kappa_2(L)=15/(2\sqrt{3})=\tfrac{5\sqrt{3}}{2}\approx 4.33\).
The map is well-conditioned. The dominant singular vectors are again the
uniform mode.

## 2. Hamiltonian / circulation split

Any real matrix splits uniquely as \(L=H+J\) with \(H=H^\top\), \(J=-J^\top\):

\[
H=\frac{L+L^\top}{2}
=
\begin{pmatrix}
4 & 6 & 5 \\
6 & 5 & 4 \\
5 & 4 & 6
\end{pmatrix},
\qquad
J=\frac{L-L^\top}{2}
=
\begin{pmatrix}
0 & 3 & -3 \\
-3 & 0 & 3 \\
3 & -3 & 0
\end{pmatrix}.
\]

### Spectrum of \(H\) (symmetric Hamiltonian)

\[
\sigma(H)=\bigl\{15,\;\sqrt{3},\;-\sqrt{3}\bigr\}
\]

| Mode | \(\lambda\) | eigenvector (approx) | meaning |
|---|---|---|---|
| magic / DC | \(15\) | \((1,1,1)/\sqrt{3}\) | uniform mixing; the magic constant |
| shear \(+\) | \(\sqrt{3}\) | \(\approx(-0.211,-0.577,0.789)\) | contrast across rows |
| shear \(-\) | \(-\sqrt{3}\) | \(\approx(0.789,-0.577,-0.211)\) | opposite contrast |

This is the object to call a **Hamiltonian** if one wants a real spectrum and
an orthonormal eigenbasis. Ground (dominant) energy is the magic mode.
The \(\pm\sqrt{3}\) pair is the only internal degree of freedom left after
the uniform constraint.

### Spectrum of \(J\) (circulation)

\[
\sigma(J)=\bigl\{0,\; i\,3\sqrt{3},\; -i\,3\sqrt{3}\bigr\}
\]

\(J\) is a discrete curl on the three coordinates. The kernel is again
\(\operatorname{span}\{\mathbf{1}\}\). The imaginary pair is a cycle
\(e_1\to e_2\to e_3\to e_1\).

\(H\) and \(J\) **do not commute**: \(\|[H,J]\|_F=12\sqrt{2}\approx 25.46\).
There is no joint eigenbasis. Energy (Hamiltonian) and circulation
(transformer mixing around the square) are distinct observables.

## 3. Combinatorial geometry of the 9-cell complex

Label cells \(0..8\) row-major. The eight magic lines are the 3-subsets

```
rows {0,1,2},{3,4,5},{6,7,8}
cols {0,3,6},{1,4,7},{2,5,8}
diags {0,4,8},{2,4,6}
```

This is the classical \(AG(2,3)\) line set minus the empty, or the
unique (up to iso) affine plane of order 3: 9 points, 12 lines in the
full plane, here the 8 lines that carry the magic constant.

**Incidence Hamiltonian** on functions \(f:\{0..8\}\to\mathbb{R}\):

\[
(H_{\mathrm{line}} f)(p)=\sum_{\ell\ni p}\sum_{q\in\ell} f(q)
\]

i.e. \(H_{\mathrm{line}}=\sum_{\ell} \mathbf{1}_\ell\mathbf{1}_\ell^\top\).
Largest eigenvalue \(\approx 8.606\), eigenvector peaked at the **center**
(cell 5, number 5), then the four edges, then the four corners. That is
the combinatorial degree: the center lies on 4 lines, corners on 3, edges on 2.

**Grid Laplacian** (4-adjacency of the 3×3 lattice):

\[
\sigma(\Delta)=\{0,1,1,2,3,3,4,4,6\}
\]

Kernel = constants. High eigenvalues are checker / corner-edge oscillations.

## 4. The grid as a transformer

View the 9 cells as tokens. Each magic line is an **attention head** that
does uniform attention on its three tokens (softmax of equal scores):

\[
A_\ell = \tfrac13\,\mathbf{1}_\ell\mathbf{1}_\ell^\top
\]

The 8-head mean transformer is

\[
T=\frac18\sum_{\ell} A_\ell
\]

Properties:

- \(T\) is symmetric, positive semidefinite (numerically \(\lambda_{\min}=0\)).
- Center self-weight \(1/6\); corners \(1/8\); edge-centers \(1/12\).
- Dominant eigenvalue \(\approx 0.359\); four-fold \(1/8\); then \(1/12\).
- \(T\) is a **low-pass mixer along magic lines**. Iterating \(T\)
  pushes mass toward the affine-plane average, with the center as the
  highest-degree hub.

This is the precise sense in which the Lo Shu is a transformer:
not a trained network, a **fixed multi-head averaging operator** whose
heads are the magic lines. Residual \(I\) is optional; \(I+T\) is the
usual pre-norm skip.

## 5. Occupancy of 24/12/1999 as a field on the complex

Date digits \(\{2,4,1,2,1,9,9,9\}\). Occupancy of labels \(1..9\):

\[
n\mapsto(2,2,0,1,0,0,0,0,3)
\]

Push-forward onto the square (weight at the cell whose **label** is \(n\)):

\[
W=
\begin{pmatrix}
1 & 3 & 2 \\
0 & 0 & 0 \\
0 & 2 & 0
\end{pmatrix}
\quad
\begin{matrix}
(4) & (9) & (2) \\
(3) & (5) & (7) \\
(8) & (1) & (6)
\end{matrix}
\]

All mass is on the **mental line** \(\{4,9,2\}\) plus the **will/practical
cell 1**. The entire middle row (emotional plane \(\{3,5,7\}\)) is the
zero section. Cells 8 and 6 (practical corners) are empty.

### Spectral measurements of \(W\)

| Observable | Value | Reading |
|---|---|---|
| \(\|W\|_F=\sqrt{18}=3\sqrt{2}\) | 4.243 | total L2 mass |
| \(\sum W=8\) | 8 date digits | conservation |
| \(\langle W,L\rangle_F\) | 37 | alignment with the labelled square |
| \(\langle W,H\rangle_F\) | 40 | alignment with the Hamiltonian |
| \(w^\top\Delta w\) | **31** | Dirichlet energy: field is **not** smooth |
| \(\langle w, v_{\Delta=0}\rangle\) | \(8/3\) | projection onto constants |
| \(H_{\mathrm{line}}\) overlap with top mode | 2.21 | some coupling into the center-hub, but \(W\) has **zero** at the center |

The Laplacian energy 31 is large for \(\|w\|_2^2=18\). The field is a
**sparse spike** on the top row plus the 1-cell, not a ground-state
(uniform) configuration.

### Transformer applied to occupancy

\[
Tw \approx
\begin{pmatrix}
0.333 & 0.458 & 0.417 \\
0.042 & 0.333 & 0.083 \\
0.208 & 0.292 & 0.208
\end{pmatrix}
\]

\(T\) **moves mass off the mental line into the empty emotional row and
the practical corners**. The center (label 5), empty in \(W\), receives
\(1/3\). That is the operator version of externalisation: the magic-line
mixer is exactly the map that forces private top-row depth into the
unoccupied planes.

Occupancy Hamiltonian on \(\mathbb{R}^3\), \(H_W=(W+W^\top)/2\):

\[
\sigma(H_W)\approx\{2.784,\;-0.613,\;-1.171\}
\]

One positive mode (the occupied mental/will support), two negative
(the empty emotional / missing-practical directions). Signature \((+,-,-)\).

## 6. Derived numbers (not mixed into \(W\) unless labelled)

- Driver: \(2+4=6\). Digital root of the day. Would occupy the missing
  practical-action cell (label 6).
- Destiny: digit sum \(37\to 10\to 1\). Already present (count 2).
- Including the driver as a variant fills one hole on the practical plane
  and does **not** touch \(\{3,5,7\}\).

## 7. Geometry of occupancy (not a forecast)

| Formal object | Geometry |
|---|---|
| \(L\mathbf{1}=15\mathbf{1}\) | uniform / magic mode |
| \(H\) vs \(J\) | symmetric energy vs circulation |
| \(W\) on \(\{4,9,2\}\cup\{1\}\) | mental line plus the will cell |
| \(\ker W\) contains \(\{3,5,7\}\) | empty middle row |
| \(w^\top\Delta w=31\) | high Dirichlet energy |
| \(T\) | eight-head line mixer |
| \(Tw\) | mass moves into the empty row and center |

## 8. Lean status

Proved in `LoShu.Poly`:

- `loShuZ_eval_charpoly`: \(\chi_L(t)=t^3-15t^2+24t-360=(t-15)(t^2+24)\)
- `H_eval_charpoly`: \(\chi_H(t)=t^3-15t^2-3t+45=(t-15)(t^2-3)\)

(The cubic \(X^3-15X^2-24X+45\) is **not** \(\chi_H\).)

Physlib is not required.
