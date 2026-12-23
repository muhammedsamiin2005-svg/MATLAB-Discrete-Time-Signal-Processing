function [ny, y] = shift_scale(n, x, shift, amplitude, direction)
% SHIFT_SCALE Shift and scale a finite discrete-time signal.
% direction = "right": y[k] = amplitude*x[k-shift]
% direction = "left" : y[k] = amplitude*x[k+shift]

arguments
    n (1,:) double
    x (1,:) double
    shift (1,1) double {mustBeInteger, mustBeNonnegative}
    amplitude (1,1) double
    direction (1,1) string {mustBeMember(direction, ["left","right"])}
end

if numel(n) ~= numel(x)
    error("shift_scale:SizeMismatch", "n and x must have the same length.");
end

if direction == "right"
    ny = n + shift;
else
    ny = n - shift;
end
y = amplitude .* x;
end
