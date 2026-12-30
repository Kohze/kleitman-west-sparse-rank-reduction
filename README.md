# Exact rank reduction for sparse Johnson families

**Robin Gounder** (Vaionex Corporation) and **Samuel Schmidt** (Vaionex Corporation and Cornell University)  
Research preprint · 30 December 2026 · [v1.1.0](https://github.com/Kohze/kleitman-west-sparse-rank-reduction/releases/tag/v1.1.0) · [Correspondence](mailto:robin@vaionex.com)

[PDF](https://github.com/Kohze/kleitman-west-sparse-rank-reduction/releases/download/v1.1.0/Exact-Rank-Reduction-for-Sparse-Johnson-Families.pdf) · [LaTeX](https://github.com/Kohze/kleitman-west-sparse-rank-reduction/blob/v1.1.0/Exact-Rank-Reduction-for-Sparse-Johnson-Families.tex) · [BibTeX](https://github.com/Kohze/kleitman-west-sparse-rank-reduction/blob/v1.1.0/Exact-Rank-Reduction-for-Sparse-Johnson-Families.bib) · [Download all files](https://github.com/Kohze/kleitman-west-sparse-rank-reduction/releases/download/v1.1.0/Exact-Rank-Reduction-for-Sparse-Johnson-Families-source.zip)

For fixed rank and all sufficiently large ground sizes, some family with the maximum number of induced edges in a Johnson graph has as many common elements as the size permits. Erasing these letters reduces the rank exactly. We also obtain superadditivity of the optimum with an added term equal to the smaller of the two sizes.

The dimension threshold is asymptotic. The included computations exhibit smaller dimensions where exact rank reduction fails. The arguments use fixed-rank asymptotics and the companion papers on exact dense recursion, near-complete families and sparse insertion.

## Changes in v1.1.0

Links the sparse rank reduction to the revised dense and frequency results. [Previous edition](https://github.com/Kohze/kleitman-west-sparse-rank-reduction/releases/tag/v1.0.0).

## Formal checks

The checks cover selected margin, dimension, boundary and insertion calculations. The structural proofs, the induction and the full statements remain written arguments.

[Sparse.lean](https://github.com/Kohze/kleitman-west-sparse-rank-reduction/blob/v1.1.0/lean/Sparse.lean) (23)

The [Lean log](https://github.com/Kohze/kleitman-west-sparse-rank-reduction/blob/v1.1.0/evidence/lean.txt) records 23 axiom reports, module source hashes and the kernel replay. The formalized declarations cover selected steps.

## Reproduce the checks

First check the unmodified source archive from its top-level directory with `python -B verify.py`. This verifies the manifest and the recorded reports. Use a fresh copy for the remaining commands because some regenerate files. Use Python 3.11 with assertions enabled. The numerical checks use only the standard library.

```text
python -B checks/sparse.py
```

The program checks two-size inequalities and one-step rank reduction against the supplied table. This is a comparison with stored integer search results. The table itself is an input to these tests.

To repeat the kernel replay, use Lean 4.34.1 with a [built Mathlib checkout](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612) including dependencies in .lake/packages. The optional argument `--prefix` accepts the Lean installation directory containing bin.

```text
python -B checks/replay.py --mathlib PATH_TO_BUILT_MATHLIB
```

## Build the paper

Run the following command three times with a TeX installation including newtx and microtype.

```text
pdflatex -interaction=nonstopmode -halt-on-error Exact-Rank-Reduction-for-Sparse-Johnson-Families.tex
```

## Generative AI disclosure

OpenAI Codex contributed substantially to the mathematical development, checking, literature search, writing, formalization and numerical tests. This preprint awaits independent mathematical and author review.
