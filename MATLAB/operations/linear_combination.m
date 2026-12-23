function [ny, y] = linear_combination(n, x, a, k, b, m, nRange)
% LINEAR_COMBINATION Compute y[n] = x[n] + a*x[n-k] + b*x[n+m].
% Samples outside the original signal support are zero.

arguments
    n (1,:) double
    x (1,:) double
    a (1,1) double
    k (1,1) double {mustBeInteger}
    b (1,1) double
    m (1,1) double {mustBeInteger}
    nRange (1,:) double
end

if numel(n) ~= numel(x)
    error("linear_combination:SizeMismatch", "n and x must have the same length.");
end
if any(diff(nRange) ~= 1)
    error("linear_combination:InvalidRange", "nRange must be a consecutive integer vector.");
end

ny = nRange;
term1 = signal_at(n, x, ny);
term2 = signal_at(n, x, ny - k);
term3 = signal_at(n, x, ny + m);
y = term1 + a .* term2 + b .* term3;
end
