# Diagnostics

`bmla.solve` exposes a stable `Diagnostics` structure for inspecting solver behavior without depending on implementation-internal data structures.

Depending on the run, available diagnostics include:

- initial and remaining function-evaluation budget;
- budget-exhaustion flag;
- accepted and rejected trials;
- trust-region contractions and expansions;
- geometry-restoration samples, evaluations, and iterations;
- final trust-region radius;
- regularized and Cauchy-safeguarded iterations;
- mean and median acceptance ratio;
- final local-model rank and condition number;
- final model residual;
- final local pool and selected-sample counts;
- final model and normalization radii; and
- final geometry rank.

Use:

```matlab
result = bmla.solve(fun, x0, ...
    bmla.options("ReturnHistory", true));

result.Diagnostics
result.History
```

`History` is intended for detailed research diagnostics and may contain more fields than the stable top-level public API.
