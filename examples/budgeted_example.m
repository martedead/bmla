% BUDGETED_EXAMPLE Use an explicit residual-evaluation budget.

repositoryRoot = fileparts(fileparts(mfilename('fullpath')));
addpath(repositoryRoot);
setup_bmla();

fun = @(x) [ ...
    10*(x(2) - x(1)^2); ...
    1 - x(1)];

x0 = [-1.2; 1.0];

options = bmla.options( ...
    "FunctionTolerance", 1e-8, ...
    "MaxFunctionEvaluations", 250, ...
    "Display", "final");

result = bmla.solve(fun, x0, options);

disp("Final point:");
disp(result.X);
disp("Diagnostics:");
disp(result.Diagnostics);
