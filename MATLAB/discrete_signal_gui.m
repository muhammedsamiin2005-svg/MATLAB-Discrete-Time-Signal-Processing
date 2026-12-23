function discrete_signal_gui
% DISCRETE_SIGNAL_GUI Interactive discrete-time signal explorer.
% Compatible with MATLAB R2014a and later (traditional figure/uicontrol GUI).
%
% Run:
%   addpath(genpath(pwd));
%   discrete_signal_gui

nDefault = -3:4;
xDefault = [1 0 2 4 4 3 2 1];

fig = figure('Name', 'Discrete-Time Signal Explorer', ...
    'NumberTitle', 'off', 'MenuBar', 'none', 'ToolBar', 'figure', ...
    'Position', [80 80 1120 690], ...
    'Color', get(0, 'DefaultUicontrolBackgroundColor'), ...
    'Resize', 'on');

uicontrol(fig, 'Style', 'text', 'String', 'Operation', ...
    'Position', [20 635 115 22], 'HorizontalAlignment', 'left', ...
    'FontWeight', 'bold');
operation = uicontrol(fig, 'Style', 'popupmenu', ...
    'String', {'Right shift + scale: a*x[n-k]', ...
               'Left shift + scale: a*x[n+k]', ...
               'Linear combination: x[n]+a*x[n-k]+b*x[n+m]', ...
               'Periodic extension', 'Time reversal: x[-n]', ...
               'Amplitude scaling: a*x[n]', ...
               'First difference: x[n]-x[n-1]', ...
               'Cumulative sum'}, ...
    'Position', [140 635 340 26], 'BackgroundColor', 'white');

makeLabel(fig, 'Indices n', 590);
nEdit = makeEdit(fig, '-3:4', 590);
makeLabel(fig, 'Samples x[n]', 550);
xEdit = makeEdit(fig, '1 0 2 4 4 3 2 1', 550);
makeLabel(fig, 'Shift / k', 510);
kEdit = makeEdit(fig, '5', 510);
makeLabel(fig, 'Amplitude / a', 470);
aEdit = makeEdit(fig, '4', 470);
makeLabel(fig, 'b coefficient', 430);
bEdit = makeEdit(fig, '-3', 430);
makeLabel(fig, 'Shift / m', 390);
mEdit = makeEdit(fig, '4', 390);
makeLabel(fig, 'Output range', 350);
rangeEdit = makeEdit(fig, '-10:17', 350);

uicontrol(fig, 'Style', 'pushbutton', 'String', 'Apply operation', ...
    'Position', [20 300 345 34], 'FontWeight', 'bold', ...
    'Callback', @updatePlot);

uicontrol(fig, 'Style', 'pushbutton', 'String', 'Reset example', ...
    'Position', [20 258 165 30], 'Callback', @resetExample);
uicontrol(fig, 'Style', 'pushbutton', 'String', 'Export result to workspace', ...
    'Position', [195 258 220 30], 'Callback', @exportResult);

ax = axes('Parent', fig, 'Units', 'pixels', ...
    'Position', [510 125 580 500]);
info = uicontrol(fig, 'Style', 'edit', 'Max', 5, 'Min', 0, ...
    'Enable', 'inactive', 'HorizontalAlignment', 'left', ...
    'BackgroundColor', 'white', 'String', ...
    'Edit the signal and settings, then click Apply operation.', ...
    'Position', [20 70 450 170]);

lastN = [];
lastY = [];
lastFormula = '';

updatePlot();

    function updatePlot(~, ~)
        try
            n = parseVector(get(nEdit, 'String'));
            x = parseVector(get(xEdit, 'String'));
            nRange = parseVector(get(rangeEdit, 'String'));
            k = readScalar(kEdit, 'k');
            a = readScalar(aEdit, 'a');
            b = readScalar(bEdit, 'b');
            m = readScalar(mEdit, 'm');

            validateSignal(n, x);
            validateIndexRange(nRange);
            if k < 0 || k ~= round(k)
                error('Shift k must be a nonnegative integer.');
            end
            if m ~= round(m)
                error('Shift m must be an integer.');
            end
            choice = get(operation, 'Value');

            switch choice
                case 1
                    [ny, y] = shift_scale(n, x, k, a, 'right');
                    formula = sprintf('y[n] = %.4g x[n-%d]', a, k);
                case 2
                    [ny, y] = shift_scale(n, x, k, a, 'left');
                    formula = sprintf('y[n] = %.4g x[n+%d]', a, k);
                case 3
                    [ny, y] = linear_combination(n, x, a, k, b, m, nRange);
                    formula = sprintf('y[n] = x[n] + (%.4g)x[n-%d] + (%.4g)x[n+%d]', a, k, b, m);
                case 4
                    [ny, y] = periodic_extension(n, x, nRange);
                    formula = sprintf('Periodic extension, N = %d', numel(x));
                case 5
                    [ny, y] = time_reversal(n, x);
                    formula = 'y[n] = x[-n]';
                case 6
                    [ny, y] = amplitude_scale(n, x, a);
                    formula = sprintf('y[n] = %.4g x[n]', a);
                case 7
                    [ny, y] = first_difference(n, x);
                    formula = 'y[n] = x[n] - x[n-1]';
                case 8
                    [ny, y] = cumulative_sum(n, x);
                    formula = 'y[n] = sum_{k=-inf}^{n} x[k] (finite supplied support)';
            end
        catch ME
            errordlg(ME.message, 'Invalid input', 'modal');
            return;
        end

        cla(ax);
        axes(ax); %#ok<LAXES>
        stem(n, x, 'k', 'filled', 'LineWidth', 1.1);
        hold on;
        stem(ny, y, 'r', 'filled', 'LineWidth', 1.1);
        grid on;
        xlabel('Discrete-time index n');
        ylabel('Amplitude');
        title(formula, 'Interpreter', 'none');
        legend('Original x[n]', 'Transformed signal', 'Location', 'best');
        hold off;

        lastN = ny;
        lastY = y;
        lastFormula = formula;
        details = sprintf(['%s\nOriginal samples: %d\nOutput samples: %d\n' ...
            'Output index range: %d to %d\n\n' ...
            'Black: original signal    Red: transformed signal'], ...
            formula, numel(x), numel(y), min(ny), max(ny));
        set(info, 'String', details);
    end

    function resetExample(~, ~)
        set(operation, 'Value', 1);
        set(nEdit, 'String', num2str(nDefault));
        set(xEdit, 'String', num2str(xDefault));
        set(kEdit, 'String', '5');
        set(aEdit, 'String', '4');
        set(bEdit, 'String', '-3');
        set(mEdit, 'String', '4');
        set(rangeEdit, 'String', '-10:17');
        updatePlot();
    end

    function exportResult(~, ~)
        if isempty(lastN)
            errordlg('Apply an operation before exporting.', 'Nothing to export');
            return;
        end
        assignin('base', 'n_result', lastN);
        assignin('base', 'y_result', lastY);
        assignin('base', 'operation_formula', lastFormula);
        msgbox('Exported n_result, y_result, and operation_formula to the base workspace.', ...
            'Export complete');
    end
end

function makeLabel(parent, labelText, y)
uicontrol(parent, 'Style', 'text', 'String', labelText, ...
    'Position', [20 y 115 22], 'HorizontalAlignment', 'left');
end

function h = makeEdit(parent, value, y)
h = uicontrol(parent, 'Style', 'edit', 'String', value, ...
    'Position', [140 y 260 25], 'BackgroundColor', 'white');
end

function value = readScalar(handle, parameterName)
value = str2double(get(handle, 'String'));
if isempty(value) || isnan(value) || isinf(value)
    error('Parameter %s must be a finite numeric scalar.', parameterName);
end
end

function validateSignal(n, x)
if isempty(n) || isempty(x) || numel(n) ~= numel(x)
    error('Index and sample vectors must have the same nonzero length.');
end
if any(isnan(n)) || any(isinf(n)) || any(n ~= round(n))
    error('Signal indices must be finite integers.');
end
if any(diff(n) ~= 1)
    error('Signal indices must be consecutive and increasing, e.g. -3:4.');
end
end

function validateIndexRange(nRange)
if isempty(nRange) || any(isnan(nRange)) || any(isinf(nRange)) || ...
        any(nRange ~= round(nRange)) || any(diff(nRange) ~= 1)
    error('Output range must contain consecutive finite integers, e.g. -10:17.');
end
end

function values = parseVector(inputText)
% Parse vectors/ranges safely without EVAL.
inputText = strtrim(inputText);
if isempty(inputText)
    error('Please enter a numeric vector.');
end
if any(inputText == ':')
    parts = sscanf(strrep(inputText, ':', ' '), '%f').';
    if numel(parts) == 2
        if parts(2) < parts(1)
            error('Range end must not be smaller than range start.');
        end
        values = parts(1):parts(2);
    elseif numel(parts) == 3
        if parts(2) == 0
            error('Range step cannot be zero.');
        end
        values = parts(1):parts(2):parts(3);
    else
        error('Use a range such as -3:4 or -3:1:4.');
    end
else
    values = sscanf(strrep(inputText, ',', ' '), '%f').';
end
if isempty(values) || any(isnan(values)) || any(isinf(values))
    error('Invalid numeric vector. Use spaces or commas between samples.');
end
end
