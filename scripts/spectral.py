"""Lo Shu as operator, Hamiltonian, and line-transformer.

Reproduces the spectral facts in SPECTRAL.md.
"""

from __future__ import annotations

import numpy as np
from numpy.linalg import eig, svd, det, norm

L = np.array([[4.0, 9.0, 2.0], [3.0, 5.0, 7.0], [8.0, 1.0, 6.0]])
OCC = {1: 2, 2: 2, 3: 0, 4: 1, 5: 0, 6: 0, 7: 0, 8: 0, 9: 3}


def occupancy_field(L: np.ndarray) -> np.ndarray:
    W = np.zeros_like(L)
    for r in range(3):
        for c in range(3):
            W[r, c] = OCC[int(L[r, c])]
    return W


def grid_laplacian() -> np.ndarray:
    A = np.zeros((9, 9))

    def ix(r: int, c: int) -> int:
        return r * 3 + c

    for r in range(3):
        for c in range(3):
            for dr, dc in ((0, 1), (1, 0), (0, -1), (-1, 0)):
                rr, cc = r + dr, c + dc
                if 0 <= rr < 3 and 0 <= cc < 3:
                    A[ix(r, c), ix(rr, cc)] = 1
    return np.diag(A.sum(1)) - A


def line_heads() -> dict[str, list[int]]:
    return {
        "row0": [0, 1, 2],
        "row1": [3, 4, 5],
        "row2": [6, 7, 8],
        "col0": [0, 3, 6],
        "col1": [1, 4, 7],
        "col2": [2, 5, 8],
        "diag": [0, 4, 8],
        "adiag": [2, 4, 6],
    }


def transformer_avg() -> np.ndarray:
    T = np.zeros((9, 9))
    for cells in line_heads().values():
        A = np.zeros((9, 9))
        for i in cells:
            for j in cells:
                A[i, j] = 1 / 3
        T += A
    return T / 8


def line_hamiltonian() -> np.ndarray:
    H = np.zeros((9, 9))
    for cells in line_heads().values():
        for i in cells:
            for j in cells:
                H[i, j] += 1
    return H


def main() -> None:
    np.set_printoptions(precision=6, suppress=True)
    H = 0.5 * (L + L.T)
    J = 0.5 * (L - L.T)
    W = occupancy_field(L)
    w = W.reshape(9)
    print("L\n", L)
    print("charpoly", np.poly(L))
    print("eig L", eig(L)[0])
    print("eig H", np.sort(eig(H)[0].real)[::-1])
    print("eig J", eig(J)[0])
    print("svd", svd(L, compute_uv=False))
    print("W\n", W)
    print("w^T Lap w", float(w @ grid_laplacian() @ w))
    print("Tw\n", (transformer_avg() @ w).reshape(3, 3))
    print("H_line eigs", np.sort(eig(line_hamiltonian())[0].real)[::-1])


if __name__ == "__main__":
    main()
