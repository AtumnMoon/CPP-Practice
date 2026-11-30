# Boot Camp Practice Projects

This is a practice monorepo containing both C++ and Python projects.

## Project Setup

On Windows, run the setup powershell script to download scoop and recommended toolchains.

```ps
powershell -ExecutionPolicy Bypass -File .\setup.ps1
```

> **Note:** `setup.ps1` installs a standalone Linux-style/LLVM toolchain by default. To use your own compiler (like Visual Studio's compiler), remove `"main/mingw-mstorsjo-llvm-ucrt` from `$cpp_toolchain` in `setup.ps1` or swap it for `"main/llvm"` if you specifically need standard Windows/Visual Studio headers.

On Unix (macOS/Linux/BSD), download the following packages from your chosen package manager.

| Tool | Role & Description |
| :--- | :--- |
| **`ninja`** | The one that actually runs the compiler. |
| **`meson`** | The more friendly configuration build system. |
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

Pending. No tasks yet.
