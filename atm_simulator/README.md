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
| **`xmake`** | The modern C and C++ build system. |
| **`just`** | The task runner to make the experience more friendly. |
| **`clang` or `gcc`** | The C and C++ compiler toolchain. |

> **Note:** For development, `clangd`, `clang-tidy`, and `clang-format` are recommended for diagnostics and formatting.

## Running the Code

With `just` installed, run `just` (or `just --list`) inside the `atm_simulator` directory to see all available recipes:

```sh
just
```

The project is built with `xmake`, which saves the mode and options chosen at **configure** time. `build` then compiles with whatever was configured last, so rebuilding is fast and never changes your settings.

### Available Recipes

| Command | Alias | Description |
| :--- | :--- | :--- |
| `just configure [mode] [options]` | `just c` | Configure only. `mode` is `debug` (default) or `release`. Options not given go back to their defaults. |
| `just build` | `just b` | Build with the saved configuration. A fresh clone builds `debug`. |
| `just configure-build [mode] [options]` | `just cb` | Configure, then build. |
| `just run` | `just r` | Run the already-built program. |
| `just build-run` | `just br` | Build, then run. |
| `just check [options]` | | Strict debug build: sanitizers forced on, warnings as errors. **Overwrites the saved configuration**, so run `just cb` afterwards to go back to normal. |
| `just clean` | | Delete all build output and the saved configuration. |
| `just list` | | List available recipes. |

Typical use:

```sh
just cb              # configure (debug) + build
just br              # rebuild + run after editing code
just cb release     # switch to a release build
```

### Build Options

Pass options after the mode, e.g. `just cb release --native=y --lto=off`. Run `xmake f --menu` for an interactive editor listing every option, or `xmake f --help` for descriptions.

| Option | Default | Description |
| :--- | :--- | :--- |
| `--werror=[y\|n]` | `y` | Treat warnings as errors. Use `--werror=n` if a new compiler adds a warning that blocks you. |
| `--extra_warnings=[y\|n]` | `y` | Warnings beyond `-Wall -Wextra -Wpedantic` (`-Wshadow`, `-Wconversion`, ...; the `/w1xxxx` set on MSVC). |
| `--sanitizers=auto\|on\|off` | `auto` | Debug builds: ASan/UBSan where the toolchain supports them. `on` fails if they are unavailable. |
| `--stdlib_checks=[y\|n]` | `y` | Debug builds: standard library debug mode and hardening. |
| `--hardening=[y\|n]` | `y` | Stack protector, control-flow protection, `_FORTIFY_SOURCE`, RELRO/now, `/GS` and `/guard:cf`. |
| `--lto=auto\|on\|off` | `auto` | Release builds: link-time optimization (`auto` = only if the toolchain can link it). |
| `--native=[y\|n]` | `n` | Release builds: tune for the build machine (`-march=native`). Not portable! |

> **Note:** The project needs a C++23 standard library with `<print>`, `<expected>` and `<format>` (GCC 14+, Clang 18+ with a matching standard library, or MSVC 2022 17.7+). Older toolchains stop at configure time with a clear message.

> **Note:** For cross-compiling, pass xmake's platform options through the same recipes (e.g. `just cb release -p windows -a x64 --toolchain=...`). `just run` only works for builds that can run on your machine.
