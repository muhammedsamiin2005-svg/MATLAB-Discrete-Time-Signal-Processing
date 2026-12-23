function [ny, y] = periodic_extension(n, x, nRange)
% PERIODIC_EXTENSION Repeat a finite sequence over the requested index range.
% The sequence is repeated in the order supplied by n.

arguments
    n (1,:) double
    x (1,:) double
    nRange (1,:) double
end

if numel(n) ~= numel(x) || isempty(x)
    error("periodic_extension:InvalidSignal", "n and x must have the same nonzero length.");
end
if any(diff(n) ~= 1)
    error("periodic_extension:ConsecutiveIndices", "n must be a consecutive integer vector.");
end
if any(abs(nRange - round(nRange)) > 1e-10)
    error("periodic_extension:IntegerIndices", "nRange must contain integer indices.");
end

N = numel(x);
ny = nRange;
indices = mod(ny - n(1), N) + 1;
y = x(indices);
end
