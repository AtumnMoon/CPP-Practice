# ATM Simulator

A console system where users can log in with a PIN, check balances, deposit/withdraw funds, and save transaction histories to a file.

> **Note:** Your turn `Owen` ✊

## Responsibilities

| Assignee | Focus Area | Tasks & Details |
| :--- | :--- | :--- |
| **Owen** | Accounts & File Storage | Handles PIN verification, balance math (preventing overdrafts), and reading/writing account records to a text file so data persists after closing. |
| **Moon** | ATM Terminal | Builds the login screen, menu navigation, receipt formatting, and input checks (preventing negative deposits). |

### Key Concepts
- File input/output (`fstream`)
- `std::vector` and `structs`
- Defensive input validation

## Required Packages

Ensure you have the C++ toolchain from the [root setup](../README.md#project-setup) installed:

| Tool | Role & Description |
| :--- | :--- |
| **`ninja`** | The one that actually runs the compiler. |
| **`meson`** | The more friendly configuration build system. |
| **`just`** | The task runner to make the experience more friendly. |
| **`clang` or `gcc`** | The C and C++ compiler toolchain. |

> **Note:** For development, `clangd`, `clang-tidy`, and `clang-format` are recommended for diagnostics and formatting.

## Running the Code

With `just` installed, run `just` (or `just --list`) inside the `atm_simulator` directory to see all available recipes:

```sh
just
```

### Available Recipes

| Command | Description |
| :--- | :--- |
| `just build` | Build in `debug` (default) or `release` mode (e.g., `just build release`). |
| `just check` | Strict debug compile with warnings as errors and sanitizers enabled. |
| `just clean` | Delete all build output. |
| `just default` | List available recipes. |
