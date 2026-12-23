function run_tests
% RUN_TESTS Basic regression tests for the signal-processing operations.
% Run from MATLAB:
%   addpath(genpath(pwd)); run_tests

root = fileparts(fileparts(mfilename('fullpath')));
addpath(genpath(root));

n = -3:4;
x = [1 0 2 4 4 3 2 1];

[ny, y] = shift_scale(n, x, 5, 4, 'right');
assert(isequal(ny, 2:9));
assert(isequal(y, 4*x));

[ny, y] = shift_scale(n, x, 5, 2, 'left');
assert(isequal(ny, -8:-1));
assert(isequal(y, 2*x));

r = -10:10;
[ny, y] = linear_combination(n, x, 2, 5, -3, 4, r);
expected = signal_at(n,x,r) + 2*signal_at(n,x,r-5) ...
    - 3*signal_at(n,x,r+4);
assert(isequal(ny, r));
assert(max(abs(y-expected)) < 1e-12);

r = -10:17;
[ny, y] = periodic_extension(n, x, r);
assert(isequal(ny, r));
assert(isequal(y(1:8), y(9:16)));

[ny, y] = time_reversal(n, x);
assert(isequal(ny, -4:3));
assert(isequal(y, fliplr(x)));

[ny, y] = amplitude_scale(n, x, -2);
assert(isequal(ny, n));
assert(isequal(y, -2*x));

[ny, y] = first_difference(n, x);
assert(isequal(y, [1 -1 2 2 0 -1 -1 -1]));

[ny, y] = cumulative_sum(n, x);
assert(isequal(y, cumsum(x)));

fprintf('All discrete-time signal tests passed.\\n');
end
