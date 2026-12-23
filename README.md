# MATLAB Discrete-Time Signal Processing Toolkit

An educational MATLAB toolkit for visualizing and exploring basic discrete-time signal operations. The project uses traditional MATLAB figures and `uicontrol`, so it is designed to run on **MATLAB R2014a and later** without App Designer.

## Features

- Right and left time shifting with amplitude scaling
- Linear combination: `y[n] = x[n] + a*x[n-k] + b*x[n+m]`
- Periodic extension of a finite sequence
- Time reversal: `y[n] = x[-n]`
- Amplitude scaling
- First difference
- Cumulative sum
- Interactive stem plots with original and transformed signals
- Input validation and export of results to the MATLAB base workspace
- Basic regression tests

## Repository layout

```text
MATLAB-Discrete-Time-Signal-Processing/
├── Examples/
│   └── example_signals.m
├── MATLAB/
│   ├── main.m
│   ├── discrete_signal_gui.m
│   ├── operations/
│   │   ├── amplitude_scale.m
│   │   ├── cumulative_sum.m
│   │   ├── first_difference.m
│   │   ├── linear_combination.m
│   │   ├── periodic_extension.m
│   │   ├── shift_scale.m
│   │   ├── signal_at.m
│   │   └── time_reversal.m
│   └── tests/
│       └── run_tests.m
├── .gitignore
├── LICENSE
└── README.md
```

## Requirements

- MATLAB R2014a or later
- No additional toolboxes are required for the core operations

## Quick start

1. Download or clone this repository.
2. Open MATLAB.
3. Set the Current Folder to the repository root.
4. Run:

```matlab
addpath(genpath(pwd));
discrete_signal_gui
```

Alternatively, open the `MATLAB` folder and run `main.m`.

## Using the GUI

The default example is:

```matlab
n = -3:4;
x = [1 0 2 4 4 3 2 1];
```

Edit the index vector, sample vector, operation parameters, and output range, then select an operation and click **Apply operation**.

### Supported operations

| Operation | Definition |
|---|---|
| Right shift + scale | `y[n] = a*x[n-k]` |
| Left shift + scale | `y[n] = a*x[n+k]` |
| Linear combination | `y[n] = x[n] + a*x[n-k] + b*x[n+m]` |
| Periodic extension | Repeat the supplied sequence with period `N = length(x)` |
| Time reversal | `y[n] = x[-n]` |
| Amplitude scaling | `y[n] = a*x[n]` |
| First difference | `y[n] = x[n] - x[n-1]` |
| Cumulative sum | Cumulative sum over the supplied finite support |

For non-periodic operations, samples outside the supplied finite support are treated as zero where required.

## Exporting results

Click **Export result to workspace** after applying an operation. The GUI creates:

- `n_result`: output time indices
- `y_result`: output samples
- `operation_formula`: formula used for the selected operation

## Running tests

From MATLAB, at the repository root:

```matlab
addpath(genpath(pwd));
run_tests
```

The test script checks the numerical output of each operation using MATLAB assertions.

## Notes and limitations

- Signal indices must be consecutive integer values in the GUI.
- The periodic extension uses the first supplied index as the sequence's reference index.
- Cumulative sum is computed over the finite sample vector provided by the user; it does not model an infinite-duration sequence.
- This is an educational tool, not a replacement for a full DSP simulation environment.

## Contributing

Contributions are welcome. Please open an issue to describe a bug or proposed feature before submitting a pull request. Keep new functions compatible with MATLAB R2014a unless the documentation explicitly states otherwise.

## License

See the `LICENSE` file in this repository.
