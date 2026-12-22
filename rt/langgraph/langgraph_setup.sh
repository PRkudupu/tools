#!/usr/bin/env bash
# LangGraph 1.3.5 setup for Python 3.15 on Windows (Git Bash).
# Run from the target project directory. Use an approved package index.
set -euo pipefail

if [ ! -f .venv/Scripts/python.exe ]; then
  "$HOME/.local/bin/python3.15.exe" -m venv .venv
fi

PYTHON=".venv/Scripts/python.exe"
"$PYTHON" --version
"$PYTHON" -c "import sys; assert sys.version_info[:2] == (3, 15), 'Use a Python 3.15 virtual environment'"

# Check whether compatible binary packages are available before installing.
"$PYTHON" -m pip install --dry-run --only-binary=:all: "langgraph==1.3.5"
"$PYTHON" -m pip install --only-binary=:all: "langgraph==1.3.5"
"$PYTHON" -m pip check
"$PYTHON" -c "from langgraph.graph import StateGraph; print('LangGraph installed successfully')"

# After successful setup, activate the environment in your current shell:
# source .venv/Scripts/activate
# Keep .venv/ out of version control.
