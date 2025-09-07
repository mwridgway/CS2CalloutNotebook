# CS2 Callout Notebook

A lightweight, cross‑platform workspace for analyzing Counter‑Strike 2 callouts, maps, and datasets in JupyterLab.

## Quick Start
- Windows (cmd):
  1) `scripts\dev.cmd`
- Bash (macOS/Linux/WSL):
  1) `bash scripts/dev.sh`

Both commands create `.venv`, install `requirements.txt` and `requirements-dev.txt`, and launch JupyterLab serving the `notebooks/` folder. The starter notebook is `notebooks/Analysis.ipynb`.

## Manual Setup (If You Prefer)
- Windows (cmd):
  - `py -3 -m venv .venv && .venv\Scripts\activate && pip install -r requirements.txt -r requirements-dev.txt`
  - `jupyter lab notebooks/Analysis.ipynb`
- Bash:
  - `python3 -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt -r requirements-dev.txt`
  - `jupyter lab notebooks/Analysis.ipynb`

## Project Structure
- `notebooks/` — working notebooks (outputs allowed, but keep large files in `data/`).
- `src/` — optional Python modules (create as needed).
- `tests/` — pytest tests mirroring `src/` (create as needed).
- `assets/` — static maps/images; add subfolders like `assets/maps/`.
- `data/` — local datasets (git‑ignored except `.gitkeep`).
- `scripts/` — cross‑platform helpers (`dev.cmd`, `dev.sh`).

## Common Tasks
- Run tests: `.venv\Scripts\pytest -q` (Windows) or `.venv/bin/pytest -q` (Bash)
- Lint/format: `.venv\Scripts\ruff check . && .venv\Scripts\ruff format .` (or `.venv/bin/ruff ...`)
- Change port: `scripts\dev.cmd 8890` or `bash scripts/dev.sh 8890`

## Notes
- Line endings are normalized via `.gitattributes` (LF for code/notebooks, CRLF for `.cmd`).
- Do not commit secrets; use a local `.env` (see `python-dotenv`).

---
This README is the source of truth for running the project. As scripts/deps change, this document will be updated to stay accurate.
