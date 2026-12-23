# MATLAB Discrete-Time Signal Processing

An educational MATLAB project for learning and visualizing fundamental operations on discrete-time signals.

## Features

- Time shifting (left and right)
- Amplitude scaling
- Signal addition and subtraction
- Linear combinations of shifted signals
- Time reversal
- Periodic extension
- Interactive MATLAB GUI
- Reusable functions and worked examples

## Requirements

- MATLAB R2020a or newer is recommended.
- No additional toolboxes are required.
- The GUI uses `uifigure`, `uidropdown`, `uieditfield`, and `uiaxes`.

## Quick start

1. Download or clone this repository.
2. Open MATLAB.
3. Set the MATLAB current folder to the repository root.
4. Run:

```matlab
addpath(genpath("MATLAB"));
main
```

To run the interactive interface directly:

```matlab
discrete_signal_gui
```

To run the examples:

```matlab
run("Examples/example_signals.m")
```

## Default signal

The example signal is:

```matlab
n = -3:4;
x = [1 0 2 4 4 3 2 1];
```

Its samples are zero outside the defined index range unless a periodic extension is explicitly requested.

## Operations

| Operation | Definition |
|---|---|
| Right shift and scale | `y[n] = A x[n-k]` |
| Left shift and scale | `y[n] = A x[n+k]` |
| Linear combination | `y[n] = x[n] + a x[n-k] + b x[n+m]` |
| Time reversal | `y[n] = x[-n]` |
| Periodic extension | Repeat the finite sequence with period `N` |

## Project structure

```text
MATLAB-Discrete-Time-Signal-Processing/
├── README.md
├── LICENSE
├── .gitignore
├── MATLAB/
│   ├── main.m
│   ├── discrete_signal_gui.m
│   └── operations/
│       ├── signal_at.m
│       ├── shift_scale.m
│       ├── linear_combination.m
│       ├── periodic_extension.m
│       └── time_reversal.m
├── Examples/
│   └── example_signals.m
└── Images/
```

## Mathematical convention

For a finite sequence `x[n]`, this project treats samples outside the supplied index range as zero for non-periodic operations. The periodic extension is a separate operation and repeats the supplied samples with period equal to the sequence length.

## Contributing

Contributions are welcome. Please open an issue to discuss a substantial change, or submit a pull request with a clear description and an example.

## License

This project is released under the MIT License. See [LICENSE](LICENSE).
