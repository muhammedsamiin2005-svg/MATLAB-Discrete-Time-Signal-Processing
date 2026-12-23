function [ny, y] = periodic_extension(n, x, nRange)
% PERIODIC_EXTENSION Repeat a finite sequence with period N=numel(x).
% The first supplied sample x(1) is assigned to index n(1).

if numel(n) ~= numel(x) || isempty(x)
    error('n and x must have the same nonzero length.');
end
if any(diff(n) ~= 1)
    error('n must be consecutive and increasing.');
end
if isempty(nRange) || any(nRange ~= round(nRange))
    error('nRange must contain integer indices.');
end

N = numel(x);
ny = nRange;
indices = mod(ny - n(1), N) + 1;
y = x(indices);
end
