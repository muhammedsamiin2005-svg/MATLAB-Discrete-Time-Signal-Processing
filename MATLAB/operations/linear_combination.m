function [ny, y] = linear_combination(n, x, a, k, b, m, nRange)
% LINEAR_COMBINATION Compute y[n]=x[n]+a*x[n-k]+b*x[n+m].
% Samples outside the finite input support are treated as zero.

if nargin < 7
    error('Usage: [ny,y] = linear_combination(n,x,a,k,b,m,nRange)');
end
if numel(n) ~= numel(x)
    error('n and x must have equal lengths.');
end
if k < 0 || k ~= round(k) || m ~= round(m)
    error('k must be nonnegative integer and m must be integer.');
end
if any(isnan([a b])) || any(isinf([a b]))
    error('Coefficients must be finite.');
end
if isempty(nRange) || any(diff(nRange) ~= 1)
    error('nRange must be a nonempty consecutive index vector.');
end

ny = nRange;
y = signal_at(n, x, ny) + a .* signal_at(n, x, ny-k) ...
    + b .* signal_at(n, x, ny+m);
end
