function results = preflight_release()
%PREFLIGHT_RELEASE Run the public test suite and example smoke checks.
%
%   Run from the repository root with:
%
%       results = preflight_release();

    repositoryRoot = fileparts(mfilename('fullpath'));

    oldFolder = pwd;
    cleanup = onCleanup(@() cd(oldFolder)); %#ok<NASGU>
    cd(repositoryRoot);

    addpath(repositoryRoot);
    setup_bmla();

    results = runtests("tests/test_public_api.m");
    disp(results);

    if any([results.Failed])
        error( ...
            'bmla:preflight:TestFailure', ...
            '%d public API tests failed.', ...
            sum([results.Failed]));
    end

    fprintf('\nRunning basic example...\n');
    run(fullfile(repositoryRoot, 'examples', 'basic_example.m'));

    fprintf('\nRunning budgeted example...\n');
    run(fullfile(repositoryRoot, 'examples', 'budgeted_example.m'));

    fprintf('\nBMLA public-release preflight completed successfully.\n');
end
