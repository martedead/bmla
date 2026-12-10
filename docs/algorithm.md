# Algorithm overview

BMLA is a derivative-free method for square nonlinear systems

```math
F(x)=0.
```

The public implementation follows the radius-consistent method described in the associated *Numerical Algorithms* article.

At a high level, each iteration:

1. maintains an archive of finite residual evaluations;
2. restricts candidate samples to a neighborhood whose scale is tied to the current trust-region radius;
3. selects geometrically informative local samples;
4. constructs a local affine residual model by least squares in normalized coordinates;
5. restores sample geometry when the selected local displacements are rank deficient;
6. computes a trust-region Levenberg–Marquardt step with a Cauchy safeguard;
7. accepts or rejects the trial from actual versus predicted residual reduction; and
8. adapts the trust-region radius and repeats until a stopping rule is reached.

## Radius consistency

For a current point `x_k` and trust-region scale `Delta_k`, model candidates are local to the current scale. Normalized displacements are used when constructing the affine model so that sample geometry is assessed relative to the operative radius rather than to stale global distances.

## Geometry restoration

If the local normalized sample geometry does not span the variable space, BMLA evaluates additional finite samples along missing directions before rebuilding the local model, subject to the configured evaluation budget.

## Globalization

The local model is used inside a trust-region framework. A Levenberg–Marquardt step is safeguarded by a Cauchy-type step, and the trust-region radius contracts or expands according to agreement between predicted and actual reduction.

## Reference

For the mathematical formulation, analysis, frozen numerical protocol, and benchmark results, cite:

> J. L. Chávez-Hurtado, “Radius-Consistent BMLA: A Derivative-Free Affine-Model Method for Solving Nonlinear Systems,” *Numerical Algorithms* (2026). https://doi.org/10.1007/s11075-026-02530-5
