#!/usr/bin/env bash
# Python development essentials for VS Code / Git Bash.
# Activate your project .venv first. Use only approved package and extension sources.
# Run: bash install_dev_tools.sh --all
# Or:  bash install_dev_tools.sh --packages
#      bash install_dev_tools.sh --extensions
set -euo pipefail

mode="${1:---packages}"
case "$mode" in
  --all|--packages|--extensions) ;;
  *) echo "Usage: bash install_dev_tools.sh [--all|--packages|--extensions]"; exit 2 ;;
esac

if [[ "$mode" == --all || "$mode" == --packages ]]; then
  # Refuse to install packages into the global Python environment.
  python -c "import sys; assert sys.prefix != sys.base_prefix, 'Activate your project virtual environment first'"
  python --version
  # pytest: tests; pytest-cov: coverage; Ruff: linting and formatting.
  packages=("pytest==9.2.0" "pytest-cov==7.1.0" "ruff==0.17.8")
  python -m pip install --dry-run --only-binary=:all: "${packages[@]}"
  python -m pip install --only-binary=:all: "${packages[@]}"
  python -m pip check
  python -m pytest --version
  python -m ruff --version
fi

if [[ "$mode" == --all || "$mode" == --extensions ]]; then
  command -v code >/dev/null || { echo "VS Code CLI not available; use the approved Extensions view instead."; exit 1; }
  extensions=(
    ms-python.python
    ms-python.vscode-pylance
    ms-python.debugpy
    ms-python.vscode-python-envs
    charliermarsh.ruff
    redhat.vscode-yaml
    neo4j-extensions.neo4j-for-vscode
  )
  installed=$(code --list-extensions)
  for extension in "${extensions[@]}"; do
    if grep -Fxiq "$extension" <<< "$installed"; then
      echo "Already installed: $extension"
    else
      code --install-extension "$extension"
    fi
  done
  code --list-extensions
fi

# If any package or extension is blocked, stop and consult IT.
# This script does not change OS policies or run at startup.
