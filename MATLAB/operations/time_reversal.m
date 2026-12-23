function [ny, y] = time_reversal(n, x)
% TIME_REVERSAL Return the time-reversed sequence y[n] = x[-n].
% The output index vector is sorted in ascending order.

if numel(n) ~= numel(x)
    error("time_reversal:SizeMismatch", "n and x must have the same length.");
end

ny = -fliplr(n);
y = fliplr(x);
end
