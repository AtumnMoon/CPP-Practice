# Boot Camp Practice Projects

This is a practice monorepo containing both C++ and Python projects.

## Project Setup

On Windows, run the setup powershell script to download scoop and recommended toolchains.

```ps
irm https://raw.githubusercontent.com/AtumnMoon/Practice/main/setup.ps1 | iex
```

> **Note:** `setup.ps1` installs a standalone Linux-style/LLVM toolchain by default. To use your own compiler (like Visual Studio's compiler), remove `"main/mingw-mstorsjo-llvm-ucrt` from `$cpp_toolchain` in `setup.ps1` or swap it for `"main/llvm"` if you specifically need standard Windows/Visual Studio headers.

On Unix (macOS/Linux/BSD), download the following packages from your chosen package manager.

| Tool | Role & Description |
| :--- | :--- |
| **`xmake`** | The modern C and C++ build system. |
| **`just`** | The task runner to make the experience more friendly. |
| **`clang` or `gcc`** | The C and C++ compiler toolchain. |
| **`uv`** | The Python package and project manager that also manages virtual environments. |

> **Note:** Using `python` is fine, but you need to manually set up the environment via `venv` and download packages using `pip` or `pipx`.

It is also recommended to develop with a language server, linter, and formatter.

For C++

- `clangd` — The language server.
- `clang-tidy` — The linter, which is also included in `clangd` diagnostics.
- `clang-format` — The formatter.

For Python

- `ty` — The modern type checker and language server.
- `ruff` — The linter and formatter.

## C++

- [ATM Simulator](./atm_simulator)

## Python

Pending. No practice activity yet.

## Running Projects

This repository uses the `just` task runner.

From the root directory, list all available project modules:

```sh
just
```

To list or run a task for a specific project from the root, prefix the command with the project's alias (e.g., `atm_sim` for `atm_simulator`):

```sh
# List recipes inside a project (e.g., atm_simulator/)
just --list atm_sim

# Configure and build a project from the root (debug is the default)
just atm_sim configure-build

# Build and run it
just atm_sim build-run
```

Every recipe also has a short alias, so `just atm_sim cb release` and `just atm_sim br` work too.

> **Note:** If you open a project subfolder directly in your editor or terminal (e.g., `cd atm_simulator`), you can omit the prefix and run commands directly (`just build`).

> **Note:** C++ projects use `xmake`, which remembers the mode and options from the last `configure`. See each project's README for its recipes and build options.

### To Join and Contribute

Read [Contributing Guide](./CONTRIBUTING.md)
