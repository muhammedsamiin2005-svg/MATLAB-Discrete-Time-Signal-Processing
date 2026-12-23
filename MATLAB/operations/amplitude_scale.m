function [ny, y] = amplitude_scale(n, x, a)
% AMPLITUDE_SCALE Multiply every sample by scalar a.
if numel(n) ~= numel(x)
    error('n and x must have equal lengths.');
end
if ~isscalar(a) || isnan(a) || isinf(a)
    error('a must be a finite scalar.');
end
ny = n;
y = a .* x;
end
