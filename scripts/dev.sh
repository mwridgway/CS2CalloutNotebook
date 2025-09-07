#!/usr/bin/env bash
# Usage: scripts/dev.sh [PORT]
set -euo pipefail
PORT="${1:-8888}"

echo "[dev] Ensuring virtual environment..."
if [[ ! -d .venv ]]; then
  python3 -m venv .venv
fi

VENV_PY=".venv/bin/python"
if [[ ! -x "$VENV_PY" ]]; then
  echo "[dev] Virtualenv missing. Aborting." >&2
  exit 1
fi

echo "[dev] Upgrading pip..."
"$VENV_PY" -m pip install --upgrade pip

if [[ -f requirements.txt ]]; then
  echo "[dev] Installing requirements..."
  "$VENV_PY" -m pip install -r requirements.txt
fi
if [[ -f requirements-dev.txt ]]; then
  echo "[dev] Installing dev requirements..."
  "$VENV_PY" -m pip install -r requirements-dev.txt
fi

mkdir -p notebooks
echo "[dev] Launching JupyterLab on port $PORT ..."
exec "$VENV_PY" -m jupyter lab --port "$PORT" --notebook-dir notebooks
