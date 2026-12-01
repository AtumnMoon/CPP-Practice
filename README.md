# Boot Camp Practice Projects

This is a practice monorepo containing both C++ and Python projects.

---

## Project Setup

### Windows

On Windows, run the setup powershell script to download scoop and recommended toolchains.

```ps
irm https://raw.githubusercontent.com/AtumnMoon/Practice/main/setup.ps1 | iex
```

> **Note:** `setup.ps1` installs a standalone Linux-style/LLVM toolchain by default. To use your own compiler (like Visual Studio's compiler), remove `"main/mingw-mstorsjo-llvm-ucrt` from `$cpp_toolchain` in `setup.ps1` or swap it for `"main/llvm"` if you specifically need standard Windows/Visual Studio headers.

### Others

On Unix (macOS/Linux/BSD) or any other OSes, download the following packages from your chosen package manager.

#### General Tools

| Tool | Role & Description |
| :--- | :--- |
| **`git`** | The version control manager for collaborations. |
| **`just`** | The task runner to make the experience more friendly. |

#### C++ Toolchain

| Tool | Role & Description |
| **`xmake`** | The modern C and C++ build system. |
| **`clang` or `gcc`** | The C and C++ compiler toolchain. |

> **Note:** Must be GCC 14+ or Clang 18+.

#### Python Toolchain

| Tool | Role & Description |
| **`uv`** | The Python package and project manager that also manages virtual environments. |

> **Note:** Using `python` is fine, but you need to manually set up the environment via `venv` and download packages using `pip` or `pipx`.

#### Other Recommendations

It is also recommended to develop with a language server, linter, and formatter.

For C++

- `clangd` — The language server.
- `clang-tidy` — The linter, which is also included in `clangd` diagnostics.
- `clang-format` — The formatter.

For Python

- `ty` — The modern type checker and language server.
- `ruff` — The linter and formatter.

---

## Projects

### C++

- [ATM Simulator](./atm_simulator)

### Python

Pending. No practice activity started yet.

---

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

> **Note:** If you open a project subfolder directly in your editor or terminal (e.g., `cd atm_simulator`), you can omit the prefix and run commands directly (`just build`).

### To Join and Contribute

Read [Contributing Guide](./CONTRIBUTING.md)
