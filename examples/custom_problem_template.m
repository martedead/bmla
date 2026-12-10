% CUSTOM_PROBLEM_TEMPLATE Start here to try BMLA on your own system.

repositoryRoot = fileparts(fileparts(mfilename('fullpath')));
addpath(repositoryRoot);
setup_bmla();

% Replace this function with your square residual function F: R^n -> R^n.
fun = @(x) [ ...
    x(1)^2 + x(2)^2 - 1; ...
    x(1) - x(2)];

% Replace with your initial point.
x0 = [0.8; 0.2];

options = bmla.options( ...
    "FunctionTolerance", 1e-8, ...
    "MaxIterations", 500, ...
    "MaxFunctionEvaluations", Inf, ...
    "Display", "final", ...
    "ReturnHistory", false);

result = bmla.solve(fun, x0, options);

disp(result)
