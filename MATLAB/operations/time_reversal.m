function [ny, y] = time_reversal(n, x)
% TIME_REVERSAL Compute y[n]=x[-n] by reflecting sample indices.
if numel(n) ~= numel(x)
    error('n and x must have equal lengths.');
end
ny = -fliplr(n);
y = fliplr(x);
end
