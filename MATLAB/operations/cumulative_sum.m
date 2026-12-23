function [ny, y] = cumulative_sum(n, x)
% CUMULATIVE_SUM Cumulative sum over the supplied finite signal support.
if numel(n) ~= numel(x) || isempty(x)
    error('n and x must have the same nonzero length.');
end
ny = n;
y = cumsum(x);
end
