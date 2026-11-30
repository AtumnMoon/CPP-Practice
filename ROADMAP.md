# Roadmap

This is entirely suggestion only. We can brainstorm on what to make in-person!

## Ground rules for every project

**Folder layout:** One folder per project in `snake_case`, with its own `justfile` connected to the root `justfile` (like `atm_simulator`) and a `README` with the same "Responsibilities" table.

**Definition of done:**
  - **C++:** Passes `just check` and `clang-tidy` without warnings.
  - **Python:** Passes `ruff check`, `ruff format --check`, and `ty check`.
  - **Both:** Have working tests and a clear `README`.

**Python setup:** Start each project with `uv init` and add `just sync`, `just run`, `just check`, and `just test` commands so the workflow matches C++.

**How our squads work:** Headcounts listed below are minimum and anyone is welcome to join any project if they want to jump in and learn.

## Learning objectives

Instead of tackling everything at once, we'll pick up modern habits step-by-step across the tiers:

- **Modern C++:** Start with safe memory and smart pointers, move on to `optional` and `filesystem`, then explore `ranges` and `expected`.
- **Modern Python:** Use type hints from the start, then gradually adopt `dataclass`, `match` statements, generics, and `async` tasks.

### Helpful Docs & Guides (No AI Allowed — Use These!)

**Modern C++**
* **[LearnCpp.com](https://www.learncpp.com/):** The friendliest step-by-step guide to modern C++. Great for understanding memory, references, and classes without outdated habits.
* **[cppreference.com](https://en.cppreference.com/):** The official dictionary for C++. Use it to look up examples of standard tools like `std::vector`, `std::expected`, or `std::filesystem`.
* **[C++ Core Guidelines](https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines):** Practical rules from the creators of C++ explaining *how* to write safe, clean code.
* **[Raylib Cheatsheet & Examples](https://www.raylib.com/cheatsheet/cheatsheet.html):** Single-page reference for 2D/3D drawing, input, and audio—great for quick C++ visual projects.
* **[Awesome Modern C++](https://github.com/rigtorp/awesome-modern-cpp):** A curated list of great C++ talks, articles, and libraries.

**Modern Python**
* **[Official Python 3 Tutorial & Docs](https://docs.python.org/3/):** Clear guides and "What's New" pages covering `match`, `dataclasses`, and `asyncio`.
* **[Python Typing Guide](https://typing.python.org/en/latest/):** Straightforward examples for type hints and generics—pairs directly with our `ty` checker.
* **[Astral Docs (`uv` & `ruff`)](https://docs.astral.sh/):** Quick guides for the exact tools we use to manage packages, run scripts, and format code.
* **[Pygame CE Docs](https://pyga.me/docs/) & [Qt for Python (PySide6)](https://doc.qt.io/qtforpython-6/):** Guides for building 2D games and desktop GUI apps in Python.
* **[Real Python](https://realpython.com/):** Straightforward, practical tutorials for APIs, async code, and testing.

---

## C++ Track

### Tier 1: Getting Comfortable

#### C1 · ATM Simulator (min. 2 people, in progress)
- **What we're building:** A terminal banking app that tracks balances, deposits, withdrawals, and receipts.
- **What you'll learn:** Reading/writing files (`fstream`), lists (`vector`), grouping data (`struct`), checking user input, and safe error handling (`std::expected`).
- **Goal:** Finish the core logic, save account data to disk, and write unit tests.
- **Bonus challenge:** Hash the user's PIN instead of saving it as plain text.
- *Connects to **X1**.*

#### C2 · Inventory & Store Manager (min. 2 people)
- **What we're building:** A shop tracker where you can add items, search stock, sort by price, and export reports.
- **What you'll learn:** Writing clean classes that clean up after themselves automatically (RAII), fast lookups (`unordered_map`), handling missing items safely (`optional`), and working with folders (`filesystem`).
- **Goal:** Full add/edit/delete/search features saved to disk—without manually managing memory (`new`/`delete`).

### Tier 2: Building Bigger Logic & Visuals

#### C3a · Text Adventure Game (min. 2 people)
- **What we're building:** A playable terminal dungeon/story game with rooms, items, combat, and save files.
- **What you'll learn:** Designing game states (menus, exploring, fighting), loading levels from text/JSON files, and safely managing game objects (`unique_ptr`, `variant`).
- **Goal:** A playable 10-room adventure with save/load support.
- **Core roles:** Game loop & player actions (1 person), room file loader & combat/item rules (1 person).

#### C3b · Markdown Engine & Note-Taking App (min. 2 people — 2 parts: Core Library + CLI/TUI)
- **What we're building:**
  - Part 1 is a reusable C++ library (`libmdcore`) that parses Markdown into structured blocks.
  - Part 2 is a terminal note manager CLI/TUI that links that library to search, preview, and organize notes.
- **What you'll learn:** Separating reusable library headers (`include/`) from app code (`src/`), Meson library targets, string parsing (`string_view`), and file management (`filesystem`).
- **Goal:** Ship a standalone library with unit tests first, then build a CLI app that depends on it without touching library internals.
- **Core roles:** Markdown parser library & tests (1 person), CLI/TUI note manager frontend (1 person).

#### C3c · Raylib 2D Arcade Game or Visualizer (min. 2 people)
- **What we're building:** A classic 2D arcade game (like Snake, Breakout, or Asteroids) or an interactive sorting/pathfinding visualizer using `raylib`.
- **What you'll learn:** Game loops (update vs. draw), 2D coordinates and collision math, keyboard/mouse input, and integrating an external library with Meson.
- **Goal:** A playable window with smooth 60 FPS movement, score tracking, and a start/game-over screen.
- **Core roles:** Game rules & physics/collision (1 person), Raylib rendering, audio & UI screens (1 person).
- *Connects to **X2**.*

#### C4 · Build Your Own Mini-STL (min. 2 people)
- **What we're building:** Your own simplified versions of C++'s built-in tools (`Vector<T>`, `UniquePtr<T>`, `SharedPtr<T>`).
- **What you'll learn:** How C++ actually manages memory under the hood, templates (code that works with any data type), and moving data efficiently without copying.
- **Goal:** Pass all memory-safety checks (`ASan`/`UBSan`) and race your version against the real `std::vector`.

### Tier 3: Speed & Language Design

#### C5 · Fast Log & CSV Cruncher (min. 2 people)
- **What we're building:** A data tool that reads massive 1-million-line CSV or log files and summarizes stats in milliseconds.
- **What you'll learn:** Processing data cleanly with `ranges`, reading text without slow copies (`string_view`/`span`), timing code (`chrono`), and splitting work across CPU cores.
- **Goal:** Crunch a 1M-line file and compare single-core vs. multi-core speed.
- *Connects to **X3**.*

#### C6 · Mini Programming Language Interpreter (min. 2 people)
- **What we're building:** Your own tiny programming language with variables, math, `if/else`, loops, functions, and an interactive prompt (REPL).
- **What you'll learn:** Breaking text into tokens, parsing syntax trees, and reporting helpful syntax errors.
- **Goal:** Run real `.lang` scripts from start to finish.
- *Connects to **X4**.*

### Tier 4: Multitasking & Networking

#### C7 · Thread Pool & Parallel File Hasher (min. 2 people)
- **What we're building:** A background worker system that spreads heavy tasks across all your CPU cores at once.
- **What you'll learn:** Safe multithreading (`jthread`, `mutex`, `atomics`) so multiple workers can share tasks without crashing or corrupting data.
- **Goal:** Hash an entire folder of files in parallel and pass strict thread-safety checks (`ThreadSanitizer`).

#### C8 · Live TCP Chat Server (min. 2 people)
- **What we're building:** A real-time chat server that handles dozens of users, chat rooms, and message history at the same time.
- **What you'll learn:** Network sockets (`Asio`), modern async code (coroutines), and packaging messages cleanly over a network.
- **Goal:** Support 50 connected clients chatting smoothly at once.
- *Connects to **X5**.*

### Tier 5: Capstone *(Pick one together — min. 2 people)*

#### C9a · Mini Database / Key-Value Store (min. 2 people)
- **What we're building:** A fast storage engine (like a mini Redis or SQLite) that saves data safely even if the program crashes.
- **What you'll learn:** Write-ahead logs, fast file lookups, and data integrity checksums.
- *Connects to **X6**.*

#### C9b · Raylib 2D Physics Sandbox or CPU Ray Tracer (min. 2 people)
- **What we're building:** Either an interactive `raylib` particle/rigid-body physics sandbox, or a 3D renderer that traces light rays to generate realistic images.
- **What you'll learn:** 2D/3D vector math, performance optimization, and rendering frames in parallel.
- *Connects to **X6**.*

---

## Python Track

### Tier 1: Getting Comfortable

#### P1 · ATM Simulator Port (min. 3 people)
- **What we're building:** The Python twin of our C++ ATM app—same features, same save files.
- **What you'll learn:** Organizing data (`dataclasses`), handling money safely without rounding bugs (`Decimal`), reading/writing JSON files, and writing automated tests (`pytest`).
- **Goal:** An account saved in the C++ ATM works seamlessly in the Python ATM (and vice versa).
- **Core roles:** Terminal menus & flow (1 person), account & transaction logic (1 person), JSON save/load & parity tests (1 person).
- *Connects to **X1**.*

#### P2 · Personal Expense Tracker CLI (min. 3 people)
- **What we're building:** A command-line budget tracker that stores expenses in a real database and exports monthly summaries.
- **What you'll learn:** Building polished CLI tools (`Typer`), saving data in SQLite (`sqlite3`), working with dates/timezones, and exporting CSVs.
- **Goal:** Track spending by category, set monthly budgets, and generate reports.
- **Core roles:** CLI commands (1 person), SQLite database queries (1 person), monthly report & CSV generator (1 person).

### Tier 2: Web, Data & Desktop GUIs

#### P3a · Website Price Tracker & Scraper (min. 3 people)
- **What we're building:** A bot that checks product prices across 5 websites, saves price history, and spots deals.
- **What you'll learn:** Fetching web pages (`httpx`), extracting info from HTML, handling flaky connections with retries, and summarizing tables (`Polars`).
- **Goal:** Track 5 sites politely (respecting `robots.txt`) and export clean CSV data for C++ to crunch.
- **Core roles:** HTML page scrapers (1 person), HTTP client & retry logic (1 person), Polars price summaries & CSV export (1 person).
- *Connects to **X3**.*

#### P3b · Habit & Study Engine + TUI App (min. 3 people — 2 parts: Core Library + Textual UI)
- **What we're building:**
  - Part 1 is a pure-Python core package (`habit_engine`) handling streaks, scheduling math, and SQLite storage.
  - Part 2 is an interactive `Textual` terminal app (or `Typer` CLI) powered by that package.
- **What you'll learn:** Keeping business logic 100% separate from UI code, multi-package `uv` workspaces, clean public APIs, and testing logic without mocking terminal screens.
- **Goal:** Import `habit_engine` into both automated `pytest` suites and the live TUI app seamlessly.
- **Core roles:** Core engine & SQLite layer (2 people), Textual TUI frontend (1 person).

#### P3c · PySide6 Desktop App or Pygame CE 2D Game (min. 3 people)
- **What we're building:** Either a native desktop app with `PySide6` (such as a Markdown note editor, Pomodoro timer, or audio player) OR a 2D game with `Pygame CE` (with sprites, sound effects, and high scores).
- **What you'll learn:** Event-driven GUI programming (signals & slots in PySide6, or sprite groups & frame loops in Pygame CE) and keeping UI code separate from app logic.
- **Goal:** A packaged desktop window with saved state, keyboard shortcuts, and clean separation between logic and UI.
- **Core roles:** Core logic & state management (1 person), PySide6 widgets / Pygame CE rendering (1 person), asset/file persistence & tests (1 person).
- *Connects to **X2**.*

#### P4 · Task Manager REST API (min. 3 people)
- **What we're building:** A real backend web server with user accounts, login tokens, and a database—just like what powers mobile and web apps.
- **What you'll learn:** Building web APIs (`FastAPI`), validating data (`Pydantic`), talking to databases (`SQLAlchemy`), and user authentication (JWT).
- **Goal:** A working API with login, task creation, pagination, and interactive docs.
- **Core roles:** API routes (1 person), database tables & migrations (1 person), login & security (1 person).

### Tier 3: Language Design & Live Apps

#### P5 · Mini Programming Language Interpreter (min. 3 people)
- **What we're building:** The Python version of our custom `.lang` programming language from Tier 3 C++.
- **What we'll learn:** Structural pattern matching (`match`), clean tree data structures, and modern Python type hints.
- **Goal:** Run the exact same `.lang` scripts as the C++ interpreter and get identical results.
- **Core roles:** Tokenizer (1 person), parser (1 person), code evaluator with `match` (1 person).
- *Connects to **X4**.*

#### P6 · Terminal or Desktop Chat App (Client & Server) (min. 3 people)
- **What we're building:** A sleek terminal (`Textual`) or desktop (`PySide6`) chat UI backed by an async server that handles rooms and automatic reconnects.
- **What you'll learn:** Handling many live connections at once (`asyncio`), graceful error recovery, and building responsive interfaces.
- **Goal:** Chat smoothly with rooms, reconnects, and compatibility with the C++ chat server.
- **Core roles:** `Textual` / `PySide6` client UI (1 person), async server & rooms (1 person), message protocol & reconnects (1 person).
- *Connects to **X5**.*

### Tier 4: Software Architecture

#### P7 · Plugin-Based Data Pipeline (ETL) (min. 3 people)
- **What we're building:** A modular data tool where anyone can drop in new data importers or exporters as plugins without editing the core app.
- **What you'll learn:** Python decorators, plugin discovery, clean interfaces (`Protocol`), and packaging multi-folder projects with `uv`.
- **Goal:** Load external plugins cleanly and process datasets with `DuckDB`/`Polars`.
- **Core roles:** Core pipeline engine (1 person), built-in data transforms (1 person), plugin loader & packaging (1 person).

### Tier 5: Capstone *(Pick one together — min. 3 people)*

#### P8a · Live Control Dashboard for C++ Engine (min. 3 people)
- **What we're building:** A real-time web (`FastAPI`), terminal (`Textual`), or desktop (`PySide6`) dashboard that controls and visualizes our Tier 5 C++ engine live.
- **What you'll learn:** Connecting Python directly to compiled C++ code (`nanobind`), streaming live metrics, and building visual dashboards.
- **Core roles:** Python-to-C++ bridge with `nanobind` (1 person), backend/state stream (1 person), visual dashboard (1 person).
- *Connects to **X6**.*

#### P8b · Background Job Queue & Monitor (min. 3 people)
- **What we're building:** A resilient worker system (like Celery) that runs heavy background jobs, retries failures, and shows live status on a web dashboard.
- **What you'll learn:** Distributed workers (`asyncio`), Redis/Postgres queues, Docker Compose, and live monitoring.
- **Goal:** Kill a worker mid-task and watch another worker automatically pick up and finish the job.
- **Core roles:** Async worker & retry logic (1 person), Redis/Postgres job storage (1 person), FastAPI status dashboard (1 person).

---

## Cross-Language Milestones *(Combined C++ & Python Projects)*

At the end of each tier, our C++ squad and Python squad plug their separate projects together into **one unified system** (minimum 4 people total across both squads, open to everyone):

- **X1 · Tier 1 — Shared ATM Ledger (`C1` + `P1`, min. 4 people):**
  - *How they connect:* Both apps read and write the exact same account save files and receipts.
  - *What we'll prove:* Deposit money in C++, withdraw it in Python, and compare how both languages handle errors.

- **X2 · Tier 2 — Shared Game Save / Replay Format or Level Editor (`C3c` + `P3c`, min. 4 people):**
  - *How they connect:* Build a `PySide6` level editor or replay viewer in Python that exports JSON levels/replays directly playable inside the C++ `raylib` game (or share a cross-language leaderboard/save file).
  - *What we'll prove:* Real game tooling workflow—Python for fast GUI tools, C++ + Raylib for the playable runtime.

- **X3 · Tier 2/3 — Scraper-to-Cruncher Pipeline (`P3a` + `C5`, min. 4 people):**
  - *How they connect:* Python scrapes live prices from the web and hands the CSV files to C++ for ultra-fast parallel analysis.
  - *What we'll prove:* One `just pipeline` command runs the whole workflow end-to-end, comparing C++ speed against Python.

- **X4 · Tier 3 — Two Runtimes, One Language (`C6` + `P5`, min. 4 people):**
  - *How they connect:* Both squads build an interpreter for the exact same custom `.lang` language.
  - *What we'll prove:* `just test_all` runs a shared folder of scripts through both interpreters and verifies identical output.

- **X5 · Tier 3/4 — Mixed-Language Chat Room (`C8` + `P6`, min. 4 people):**
  - *How they connect:* Both squads agree on one message format so the Python `Textual`/`PySide6` chat app can connect directly to the C++ chat server (and vice versa).
  - *What we'll prove:* C++ and Python clients chatting together in the same live room.

- **X6 · Tier 5 Capstone — C++ Engine + Python Dashboard (`C9a`/`C9b` + `P8a`, min. 4 people):**
  - *How they connect:* C++ does the heavy lifting (storage engine, physics, or ray tracing) while Python wraps it (`nanobind`) to provide a live control panel and charts.
  - *What we'll prove:* Real-world hybrid architecture—using Python for fast UI/ergonomics and C++ for raw speed.
