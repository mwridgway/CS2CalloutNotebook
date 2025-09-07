# Repository Guidelines

## Project Structure & Module Organization
- `src/`: Core source code (modules, utilities, CLI).
- `notebooks/`: Exploratory work and callout prototypes; keep outputs cleared.
- `tests/`: Automated tests mirroring `src/` layout (`tests/module/test_*.py`).
- `assets/`: Static files (maps, images, icons). Use subfolders like `assets/maps/`.
- `data/`: Versionable small samples; keep large or sensitive data out of Git.
- `scripts/`: One-off maintenance or data prep commands.

## Build, Test, and Development Commands
- `python -m venv .venv && .venv\Scripts\activate`: Create/activate env (Windows).
- `pip install -r requirements.txt`: Install dependencies (if present).
- `pytest -q`: Run unit tests.
- `pytest -q --maxfail=1 --disable-warnings`: Quick feedback loop.
- `ruff check . && ruff format .`: Lint and auto-format (if configured).
- `jupyter lab` or `jupyter notebook`: Work on notebooks locally.

## Coding Style & Naming Conventions
- **Python**: PEP 8, 4-space indent, type hints required in `src/`.
- **Names**: `snake_case` for functions/vars, `PascalCase` for classes, `UPPER_SNAKE` for constants.
- **Structure**: Public APIs in `__init__.py`; avoid circular imports; prefer pure functions in utilities.
- **Docs**: Short docstrings (one-liners OK) plus examples where helpful.

## Testing Guidelines
- **Framework**: `pytest` with `tests/` mirroring `src/` packages.
- **Conventions**: Files `test_*.py`; functions `test_*` per behavior; use fixtures for IO.
- **Coverage**: Aim ≥80% on new/changed code; add edge-case tests.
- **Run**: `pytest -q` locally and ensure green before pushing.

## Commit & Pull Request Guidelines
- **Commits**: Conventional Commits style: `feat:`, `fix:`, `docs:`, `chore:`, `refactor:`.
- **Scope**: One logical change per commit; keep diffs focused.
- **PRs**: Include description, linked issue (e.g., `Closes #123`), screenshots for UI/maps, and test notes.
- **Checks**: CI must pass lint + tests; no failing notebooks or large binaries.

## Security & Configuration Tips
- Do not commit secrets; use `.env` and add `.env.example` with placeholders.
- Keep large media in release assets or storage; consider Git LFS for maps/images.
- Verify third-party asset licenses before adding to `assets/`.
