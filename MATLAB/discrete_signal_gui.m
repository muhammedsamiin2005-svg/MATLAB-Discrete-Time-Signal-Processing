function discrete_signal_gui()
% DISCRETE_SIGNAL_GUI Interactive explorer for discrete-time signal operations.
% Users can edit the signal samples and indices as well as operation settings.

fig = uifigure("Name", "Discrete-Time Signal Explorer", ...
    "Position", [100 100 1120 700]);

layout = uigridlayout(fig, [2 2]);
layout.RowHeight = {265, "1x"};
layout.ColumnWidth = {340, "1x"};
layout.Padding = [12 12 12 12];
layout.RowSpacing = 10;
layout.ColumnSpacing = 12;

panel = uipanel(layout, "Title", "Signal and operation settings");
panel.Layout.Row = 1;
panel.Layout.Column = 1;
controls = uigridlayout(panel, [9 2]);
controls.RowHeight = {25, 30, 25, 30, 25, 30, 25, 30, 35};
controls.ColumnWidth = {115, "1x"};
controls.Padding = [8 8 8 8];

uilabel(controls, "Text", "Operation");
operation = uidropdown(controls, ...
    "Items", {"Right shift + scale", "Left shift + scale", ...
    "Linear combination", "Periodic extension", "Time reversal"}, ...
    "Value", "Right shift + scale");
operation.Layout.Row = 1; operation.Layout.Column = 2;

uilabel(controls, "Text", "Indices n");
nField = uieditfield(controls, "text", "Value", "-3:4");
nField.Layout.Row = 2; nField.Layout.Column = 2;

uilabel(controls, "Text", "Samples x[n]");
xField = uieditfield(controls, "text", "Value", "1 0 2 4 4 3 2 1");
xField.Layout.Row = 3; xField.Layout.Column = 2;

uilabel(controls, "Text", "Shift / k");
shiftField = uieditfield(controls, "numeric", "Value", 5);
shiftField.Layout.Row = 4; shiftField.Layout.Column = 2;

uilabel(controls, "Text", "Amplitude / a");
ampField = uieditfield(controls, "numeric", "Value", 4);
ampField.Layout.Row = 5; ampField.Layout.Column = 2;

uilabel(controls, "Text", "b coefficient");
bField = uieditfield(controls, "numeric", "Value", -3);
bField.Layout.Row = 6; bField.Layout.Column = 2;

uilabel(controls, "Text", "m");
mField = uieditfield(controls, "numeric", "Value", 4);
mField.Layout.Row = 7; mField.Layout.Column = 2;

uilabel(controls, "Text", "Plot n min:max");
rangeField = uieditfield(controls, "text", "Value", "-10:17");
rangeField.Layout.Row = 8; rangeField.Layout.Column = 2;

runButton = uibutton(controls, "push", "Text", "Apply operation", ...
    "ButtonPushedFcn", @updatePlot);
runButton.Layout.Row = 9; runButton.Layout.Column = [1 2];

ax = uiaxes(layout);
ax.Layout.Row = [1 2];
ax.Layout.Column = 2;
title(ax, "Original and transformed signals");
xlabel(ax, "Discrete-time index n"); ylabel(ax, "Amplitude");
grid(ax, "on");

info = uitextarea(layout, "Editable", "off", ...
    "Value", {"Edit the signal and settings, then click Apply operation."});
info.Layout.Row = 2;
info.Layout.Column = 1;

updatePlot();

    function updatePlot(~, ~)
        try
            n0 = parseVector(nField.Value);
            x0 = parseVector(xField.Value);
            nPlot = parseVector(rangeField.Value);
        catch ME
            uialert(fig, ME.message, "Invalid input");
            return;
        end

        if numel(n0) ~= numel(x0) || isempty(x0)
            uialert(fig, "The index and sample vectors must have the same nonzero length.", ...
                "Invalid signal");
            return;
        end
        if any(diff(n0) ~= 1) || any(abs(n0 - round(n0)) > 1e-10)
            uialert(fig, "Signal indices must be consecutive integers, such as -3:4.", ...
                "Invalid indices");
            return;
        end
        if any(diff(nPlot) ~= 1) || any(abs(nPlot - round(nPlot)) > 1e-10)
            uialert(fig, "Plot indices must be consecutive integers, such as -10:17.", ...
                "Invalid plot range");
            return;
        end

        shift = round(shiftField.Value);
        a = ampField.Value;
        b = bField.Value;
        m = round(mField.Value);
        if shift < 0
            uialert(fig, "Shift k must be zero or a positive integer.", "Invalid shift");
            return;
        end

        cla(ax);
        hold(ax, "on");
        stem(ax, n0, x0, "filled", "DisplayName", "Original x[n]");

        switch operation.Value
            case "Right shift + scale"
                [ny, y] = shift_scale(n0, x0, shift, a, "right");
                stem(ax, ny, y, "filled", "DisplayName", "Transformed signal");
                formula = sprintf("y[n] = %.3g x[n - %d]", a, shift);

            case "Left shift + scale"
                [ny, y] = shift_scale(n0, x0, shift, a, "left");
                stem(ax, ny, y, "filled", "DisplayName", "Transformed signal");
                formula = sprintf("y[n] = %.3g x[n + %d]", a, shift);

            case "Linear combination"
                [ny, y] = linear_combination(n0, x0, a, shift, b, m, nPlot);
                stem(ax, ny, y, "filled", "DisplayName", "Transformed signal");
                formula = sprintf("y[n] = x[n] + (%.3g)x[n-%d] + (%.3g)x[n+%d]", ...
                    a, shift, b, m);

            case "Periodic extension"
                [ny, y] = periodic_extension(n0, x0, nPlot);
                stem(ax, ny, y, "filled", "DisplayName", "Periodic extension");
                formula = sprintf("Periodic extension, N = %d", numel(x0));

            case "Time reversal"
                [ny, y] = time_reversal(n0, x0);
                stem(ax, ny, y, "filled", "DisplayName", "Time-reversed signal");
                formula = "y[n] = x[-n]";
        end

        title(ax, formula);
        xlabel(ax, "Discrete-time index n");
        ylabel(ax, "Amplitude");
        legend(ax, "Location", "best");
        grid(ax, "on");
        hold(ax, "off");
        info.Value = {formula; ...
            sprintf("Original samples: %d", numel(x0)); ...
            sprintf("Displayed output samples: %d", numel(y)); ...
            "Non-periodic operations use zero outside the supplied signal support."};
    end
end

function values = parseVector(inputText)
% Parse vectors entered as MATLAB-style ranges or comma/space-separated values.
inputText = strtrim(inputText);
if contains(inputText, ":")
    parts = sscanf(strrep(inputText, ":", " "), "%f").';
    if numel(parts) == 2
        values = parts(1):parts(2);
    elseif numel(parts) == 3
        values = parts(1):parts(2):parts(3);
    else
        error("Use a range such as -3:4 or -3:1:4.");
    end
else
    values = sscanf(strrep(inputText, ",", " "), "%f").';
end
if isempty(values) || ~isnumeric(values) || any(~isfinite(values))
    error("Enter a valid numeric vector, for example -3:4 or 1 0 2 4.");
end
values = values(:).';
end
