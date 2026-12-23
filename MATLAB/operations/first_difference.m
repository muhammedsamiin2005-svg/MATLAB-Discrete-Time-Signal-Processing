function [ny, y] = first_difference(n, x)
% FIRST_DIFFERENCE Compute y[n]=x[n]-x[n-1] on the supplied index range.
% x[n-1] is zero outside the supplied finite support.
if numel(n) ~= numel(x) || isempty(x)
    error('n and x must have the same nonzero length.');
end
ny = n;
y = x - signal_at(n, x, n-1);
end
