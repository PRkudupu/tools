# Python virtual environment and LangGraph setup

Windows / VS Code / Git Bash. Run from the intended project folder. Use approved Python and package sources. Do not commit `.venv/`, credentials, or private configuration.

## 1. Validate Python

```bash
"$HOME/.local/bin/python3.15.exe" --version
```

Optional: add the installed Python folder to PATH for the current Git Bash session only.

```bash
export PATH="$HOME/.local/bin:$PATH"
python3.15 --version
```

## 2. Create and activate a virtual environment

If the project does not already have a virtual environment:

```bash
"$HOME/.local/bin/python3.15.exe" -m venv .venv
```

Activate it whenever you open a new Git Bash terminal.

```bash
source .venv/Scripts/activate
python --version
python -m pip --version
```

In VS Code, choose **Python: Select Interpreter** and select `.venv/Scripts/python.exe`.

## 3. Install LangGraph

LangGraph 1.3.5 declares Python >=3.11. Python 3.15 compatibility still needs to be verified in the target environment. Stop if the dry run fails.

```bash
python -m pip install --dry-run --only-binary=:all: "langgraph==1.3.5" && \
python -m pip install --only-binary=:all: "langgraph==1.3.5"
```

## 4. Validate LangGraph

```bash
python -m pip show langgraph
python -m pip check
python -c "from langgraph.graph import StateGraph; print('LangGraph installed successfully')"
```

`pip show` displays the version and location; `pip check` confirms dependency consistency, and the import tests that the installed module can load.

## 5. Document dependencies

Create a file named `requirements.txt` in the project (not a folder), containing:

```text
langgraph==1.3.5
```

Install from the file, after checking compatibility:

```bash
python -m pip install --dry-run --only-binary=:all: -r requirements.txt
python -m pip install --only-binary=:all: -r requirements.txt
```

To capture the exact installed versions separately:

```bash
python -m pip freeze > requirements.lock.txt
```

Review the requirements files before committing. Add `.venv/` to `.gitignore`.
