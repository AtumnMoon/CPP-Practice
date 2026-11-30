# Contributing

Welcome!

This repo is all about learning, experimenting, and having fun with C++ and Python.

> **Note:** Strictly no A.I. usage; you won't learn much if you keep using A.I. since this is mainly a brain exercise, not a job.

## Workflow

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

## Commit Messages

To keep history easy to read, try to follow [Conventional Commits](https://conventionalcommits.org) when you can but don't be too strict with yourself.

```text
<type>(<optional-scope>): <short description>
```

Use the project folder name as the scope when working on a specific project.

| Type | When to Use | Example |
| :--- | :--- | :--- |
| **`feat`** | New project or feature | `feat(atm_simulator): add balance inquiry` |
| **`fix`** | Bug or logic fix | `fix(atm_simulator): stop infinite money glitch` |
| **`build`** | Build files, `justfile`, or dependencies | `build(atm_simulator): update justfile` |
| **`docs`** | `README.md` or code comments | `docs: explain how to run atm_simulator` |
| **`refactor`** | Cleaning up code without changing behavior | `refactor(atm_simulator): untangle nested ifs` |
| **`chore`** | Tooling, formatting, or misc tweaks | `chore: update setup.ps1` |
