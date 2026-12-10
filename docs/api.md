# MATLAB API

## Setup

From the repository root:

```matlab
setup_bmla();
```

## Create options

```matlab
options = bmla.options();
```

Available public options:

| Option | Default | Meaning |
|---|---:|---|
| `FunctionTolerance` | `1e-8` | Residual-norm convergence tolerance |
| `StepTolerance` | `1e-10` | Step-size stopping tolerance |
| `MaxIterations` | `500` | Maximum solver iterations |
| `MaxFunctionEvaluations` | `Inf` | Maximum residual evaluations |
| `Display` | `"off"` | `"off"` or final summary |
| `ReturnHistory` | `false` | Return detailed iteration history |

Example:

```matlab
options = bmla.options( ...
    "FunctionTolerance", 1e-10, ...
    "StepTolerance", 1e-10, ...
    "MaxIterations", 1000, ...
    "MaxFunctionEvaluations", 500, ...
    "Display", "final", ...
    "ReturnHistory", true);
```

## Solve a system

```matlab
result = bmla.solve(fun, x0, options);
```

`fun` must return a finite vector with the same number of entries as `x0`.

Stable public result fields:

- `X`
- `F`
- `ResidualNorm`
- `Iterations`
- `FunctionEvaluations`
- `Converged`
- `StopReason`
- `History`
- `Diagnostics`

Implementation-internal fields are deliberately not part of the public API.
