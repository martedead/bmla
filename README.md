# BMLA

[![DOI](https://zenodo.org/badge/github/1287337349.svg)](https://doi.org/10.5281/zenodo.25064500)

**BMLA** is a radius-consistent derivative-free solver for square systems of nonlinear equations based on local affine models.

**Project status:** Public MATLAB implementation of radius-consistent BMLA (v1.0.0).

The implementation follows the radius-consistent BMLA method published in *Numerical Algorithms*:

> José L. Chávez-Hurtado, “Radius-Consistent BMLA: A Derivative-Free Affine-Model Method for Solving Nonlinear Systems,” *Numerical Algorithms* (2026).  
> DOI: https://doi.org/10.1007/s11075-026-02530-5

## What this repository is

This repository is a **user-oriented public implementation** intended to make BMLA easy to try on new nonlinear systems.

It is **not** the frozen reproducibility artifact used to generate the benchmark tables in the published article. The article and its official supplementary material remain the archival reference for reproducing the published numerical study.

## Intended use

BMLA targets black-box square systems

```math
F(x)=0, \qquad F:\mathbb{R}^n\rightarrow\mathbb{R}^n,
```

particularly when derivatives are unavailable, inconvenient, or expensive and residual evaluations dominate computational cost.

## Requirements

- MATLAB with support for package folders (`+bmla`)
- No third-party MATLAB toolbox is required by the public API

## Quick start

Clone or download the repository, open MATLAB in the repository root, and run:

```matlab
setup_bmla();

fun = @(x) [ ...
    x(1)^2 + x(2)^2 - 1; ...
    x(1) - x(2)];

x0 = [0.8; 0.2];

options = bmla.options( ...
    "FunctionTolerance", 1e-10, ...
    "Display", "final");

result = bmla.solve(fun, x0, options);
```

The computed solution is available as:

```matlab
result.X
result.F
result.ResidualNorm
```

For expensive residual functions, an explicit evaluation budget can be imposed:

```matlab
options = bmla.options( ...
    "MaxFunctionEvaluations", 300, ...
    "Display", "final");
```

## Public result fields

`bmla.solve` returns a structure containing:

- `X` — final point
- `F` — final residual vector
- `ResidualNorm` — Euclidean residual norm
- `Iterations` — completed iterations
- `FunctionEvaluations` — residual evaluations used by the solver
- `Converged` — convergence flag
- `StopReason` — termination identifier
- `History` — optional iteration history
- `Diagnostics` — trust-region, model, budget, and geometry-restoration diagnostics

## Repository layout

- `src/+bmla/` — public MATLAB package
- `examples/` — runnable examples and templates
- `tests/` — public API and smoke tests
- `docs/` — algorithm, API, and diagnostics documentation
- `reproduction/` — pointer to the archival reproducibility material associated with the article

## Examples

Run:

```matlab
run("examples/basic_example.m")
```

or start from:

```text
examples/custom_problem_template.m
```

## Tests

From the repository root, the release preflight runs the public API tests and smoke examples:

```matlab
results = preflight_release();
```

To run only the test suite:

```matlab
results = runtests("tests");
```

## Reproducibility vs. public software

The public software and the paper artifact have different roles:

- **This repository:** try BMLA on new problems, inspect diagnostics, and build applications.
- **Published supplementary material:** reproduce and audit the numerical campaign reported in the article.

The public implementation may evolve through semantic-versioned releases. The published article remains tied to its archival supplementary material.

## Citation

Citation metadata is provided in [`CITATION.cff`](CITATION.cff).

If you use BMLA in research, please cite the associated article:

```text
Chávez-Hurtado, J. L. Radius-Consistent BMLA: A Derivative-Free Affine-Model
Method for Solving Nonlinear Systems. Numerical Algorithms (2026).
https://doi.org/10.1007/s11075-026-02530-5
```

A software DOI will be added after the first archived Zenodo release.

## License

BMLA is released under the Apache License 2.0. See [`LICENSE`](LICENSE).

## Author

José L. Chávez-Hurtado  
ITESO, Universidad Jesuita de Guadalajara  
ORCID: https://orcid.org/0000-0003-4115-0999
