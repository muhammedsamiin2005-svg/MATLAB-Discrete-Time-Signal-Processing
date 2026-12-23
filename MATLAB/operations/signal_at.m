function values = signal_at(n, x, queryN)
% SIGNAL_AT Return x[n] at requested integer indices.
% Samples outside the supplied finite support are treated as zero.

validateattributes(n, {"numeric"}, {"vector", "real", "finite"});
validateattributes(x, {"numeric"}, {"vector", "real", "finite"});
validateattributes(queryN, {"numeric"}, {"vector", "real", "finite"});

n = n(:).';
x = x(:).';
queryN = queryN(:).';

if numel(n) ~= numel(x)
    error("signal_at:SizeMismatch", "n and x must have the same number of elements.");
end
if numel(unique(n)) ~= numel(n)
    error("signal_at:DuplicateIndices", "The index vector n must not contain duplicates.");
end
if any(abs(n - round(n)) > 1e-10) || any(abs(queryN - round(queryN)) > 1e-10)
    error("signal_at:IntegerIndices", "Discrete-time indices must be integers.");
end

values = zeros(size(queryN), "like", x);
[found, locations] = ismember(queryN, n);
values(found) = x(locations(found));
end
