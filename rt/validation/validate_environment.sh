#!/usr/bin/env bash
# Run from the project root in Git Bash. No installs or database connections.
set -u
if [ ! -f .venv/Scripts/activate ]; then
  echo "Missing .venv; run the Python environment setup first."
  exit 1
fi
source .venv/Scripts/activate
status=0
python --version
python -m pip list || status=1
python -m pip check || status=1
python -B - <<'PY' || status=1
import importlib
import importlib.metadata as metadata
import sys
packages = {
    'langgraph': 'langgraph.graph', 'chromadb': 'chromadb',
    'PyMySQL': 'pymysql', 'pytest': 'pytest',
    'pytest-cov': 'pytest_cov', 'ruff': None,
}
failed = False
for name, module in packages.items():
    try:
        version = metadata.version(name)
        if module:
            importlib.import_module(module)
        print(f'PASS {name} {version}')
    except Exception as exc:
        print(f'FAIL {name}: {type(exc).__name__}: {exc}')
        failed = True
try:
    print('OPTIONAL neo4j:', metadata.version('neo4j'))
except metadata.PackageNotFoundError:
    print('OPTIONAL neo4j Python driver: not installed')
sys.exit(int(failed))
PY
python -m ruff --version || status=1
if command -v code >/dev/null 2>&1; then
  extensions=$(code --list-extensions) || status=1
  printf '%s\n' "$extensions"
  for extension in ms-python.python ms-python.vscode-pylance ms-python.debugpy ms-python.vscode-python-envs charliermarsh.ruff redhat.vscode-yaml neo4j-extensions.neo4j-for-vscode; do
    if printf '%s\n' "$extensions" | tr -d '\r' | grep -Fxiq "$extension"; then
      echo "PASS $extension"
    else
      echo "MISSING $extension"
      status=1
    fi
  done
else
  echo 'VS Code CLI unavailable; check Extensions manually.'
  status=1
fi
if [ "$status" -eq 0 ]; then echo 'Validation passed.'; else echo 'Validation found missing or incompatible tools.'; fi
exit "$status"
