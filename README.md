ServiceExample — Reproducer for duplicate Shell Script entries in Services

Overview
This minimal project provides several long‑running shell scripts (Docker, Rails, Resque, Vite, Overmind). When each script is configured as a Shell Script run configuration and you use the Services tool window’s “Run selected” button to start all of them at once, some IntelliJ IDEA builds may display duplicate entries for each started configuration. Stopping one duplicate stops both, which indicates the duplicates are only visual.

Prerequisites
- IntelliJ IDEA 2024.3 or newer (tested with 2025.3 EAP).  
- macOS/Linux with `/bin/bash` available.

Project contents
- `src/Main.java` — irrelevant sample Java class (project scaffold).  
- `scripts/*.sh` — five simple scripts that print a heartbeat and keep running until stopped.

How to set up run configurations
1) Open this project in IntelliJ IDEA.
2) Make the scripts executable (optional; IDEA can run them without +x):
   - macOS/Linux: `chmod +x scripts/*.sh` (from a terminal).
3) Create Shell Script run configurations for each script:
   - Go to Run | Edit Configurations…
   - Click + and select “Shell Script”.
   - Name: `Docker` (repeat for `Rails`, `Resque`, `Vite`, `Overmind`).
   - Script text or file: select the corresponding file under `scripts/` (e.g., `scripts/docker.sh`).
   - Interpreter path: `/bin/bash`.
   - Working directory: project root (default).
   - Optionally enable “Run with pty” and “Single instance only” (defaults are fine).
   - Save each configuration (they can be stored as project files or IDE‑level).

Add them to the Services tool window
4) Open the Services tool window (View | Tool Windows | Services).
5) Click the gear icon (three dots) → “Service View Options” → “Configure Services…”.
6) Under “Run Configurations”, ensure your five Shell Script configurations are checked so they appear in Services.

Steps to reproduce the issue
7) In the Services tool window, multi‑select all five Shell Script items (Cmd/Ctrl‑A also works inside the list).
8) Click the green Run button in the Services toolbar (top of the right pane) to start all selected at once.

Observed behavior (bug)
- For some users/builds, each started configuration appears twice in the left tree/list (e.g., two “Docker”, two “Rails”, etc.).
- Stopping one of a pair stops the other as well. The duplicates seem to be superficial UI twins of the same underlying process.

Expected behavior
- Each configuration should appear only once when started via “Run selected”.

What the scripts do
- Each script prints a line every two seconds and traps SIGINT/SIGTERM to exit cleanly. They are intentionally long‑running to stay visible in Services.

Notes
- If you want ready‑made shared run configurations committed to the project, let me know your exact IDEA version; I can add `.run/*.run.xml` files using the matching schema so the configurations show up immediately without manual creation.

Cleanup
- Stop the services from the Services window (square Stop button) or by closing IDEA. The scripts exit on SIGINT/SIGTERM.
