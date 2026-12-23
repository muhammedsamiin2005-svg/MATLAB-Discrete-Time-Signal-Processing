function value = signal_at(n, x, queryIndex)
% SIGNAL_AT Return x[queryIndex], assuming zero outside the supplied support.
% n must contain unique integer indices; x must have the same number of samples.

if numel(n) ~= numel(x)
    error('n and x must have the same number of elements.');
end
if numel(unique(n)) ~= numel(n)
    error('Signal indices must be unique.');
end

value = zeros(size(queryIndex));
for q = 1:numel(queryIndex)
    index = find(n == queryIndex(q), 1);
    if ~isempty(index)
        value(q) = x(index);
    end
end
end
