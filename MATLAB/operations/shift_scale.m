function [ny, y] = shift_scale(n, x, k, a, direction)
% SHIFT_SCALE Shift a discrete-time signal and scale its amplitude.
% direction='right': y[n] = a*x[n-k]
% direction='left' : y[n] = a*x[n+k]

if nargin < 5
    error('Usage: [ny,y] = shift_scale(n,x,k,a,''right''|''left'')');
end
if numel(n) ~= numel(x)
    error('n and x must have equal lengths.');
end
if k < 0 || k ~= round(k)
    error('k must be a nonnegative integer.');
end
if isnan(a) || isinf(a)
    error('a must be finite.');
end

if strcmpi(direction, 'right')
    ny = n + k;
elseif strcmpi(direction, 'left')
    ny = n - k;
else
    error('direction must be ''right'' or ''left''.');
end
y = a .* x;
end
