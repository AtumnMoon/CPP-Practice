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

Pending. No practice activity yet.

## Running Projects

This repository uses `just` tasks runner.

From the root directory, list all available project modules:

```sh
just
```

To list or run task for a specific project from the root, prefix the command with the project's alias (e.g., `atm_sim` for `atm_simulator`):

```sh
# List recipes inside a project (e.g., atm_simulator/)
just --list atm_sim

# Run a project recipe from the root
just atm_sim build
```

> **Note:** If you open a project subfolder directly in your editor or terminal (e.g., `cd atm_simulator`), you can omit the prefix and run commands directly (`just build`).

## To Join and Contribute

### New Contributors

1. **Fork** this repository to your GitHub account.
2. **Clone** your fork locally:
   ```sh
   git clone https://github.com/<your-username>/Practice.git
   ```
3. **Create a new branch** to scope your changes:
   ```sh
   git checkout -b <branch-name> # It can be any name
   ```
4. **Commit** your changes and push the branch to your fork:
   ```sh
   git push -u origin <branch-name> # The name you used in checkout
   ```
5. **Open a Pull Request** from your branch targeting the `main` branch of this repository.

### Existing Contributors

1. **Switch to `main` and pull the latest changes** from the upstream repository (or click **Sync fork** on GitHub and run `git pull`):
   ```sh
   git checkout main
   git pull https://github.com/AtumnMoon/Practice.git main
   ```
2. **Create a new branch** for your changes:
   ```sh
   git checkout -b <branch-name>
   ```
3. **Commit** your changes and push the branch to your fork:
   ```sh
   git push -u origin <branch-name>
   ```
4. **Open a Pull Request** from your branch targeting the `main` branch of this repository.

