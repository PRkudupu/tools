# Knowledge Graph Chat — local starter

HTML → FastAPI → LangGraph → Neo4j → response.

Copy this entire folder into your approved project. The sample uses fictional packaging equipment; no external service is contacted in demo mode. Do not commit credentials or production data.

## 1. Open Git Bash in your project root

Activate your existing Windows virtual environment before changing directories. If you copied the folder into dev/chat, use:

```bash
source .venv/Scripts/activate
cd dev/chat
ls
```

Confirm index.html, chat_api.py, neo4j_orchestrator.py and requirements.txt are present. Adjust the folder path if you copied it elsewhere. Save all VS Code files (Ctrl+S).

## 2. Install the chat packages

Use your approved package index. This chat does not require ChromaDB.

```bash
python --version
python -m pip install --dry-run --only-binary=:all: -r requirements.txt
```

A dry run only checks resolution. If the output says Would install and there are no errors, run the real installation:

```bash
python -m pip install --only-binary=:all: -r requirements.txt
python -m pip check
python -m pip show langgraph fastapi uvicorn neo4j
```

## 3. Start the local demo

```bash
CHAT_DEMO=1 python -m uvicorn chat_api:app --host 127.0.0.1 --port 8000
```

Keep this terminal open. Wait for Uvicorn running on http://127.0.0.1:8000. Open that address in your browser on the same computer. Ask:

> What failures occurred on PKG-L03-SEAL-01?

Expected response: [Fictional demo] Carton Sealer 1: Fictional carton jam at infeed. The fixture tests the UI and workflow, not a database connection. Close the server with Ctrl+C.

## 4. Connect to an approved Neo4j sandbox

Use an approved read-only account and connection URI (including the required TLS scheme). Set NEO4J_URI, NEO4J_USER and NEO4J_DATABASE in your local environment; do not hardcode them in the source. After stopping the demo, run:

```bash
unset CHAT_DEMO
python chat_api.py
```

The Python entry point prompts for the password if it is not already set securely. It runs a fixed parameterized MATCH query, never arbitrary Cypher. The server is bound to localhost. No third-party LLM is required.

## Troubleshooting

- Cannot open file: run pwd and ls; ensure you are inside the chat folder.
- Module not found: verify that the virtual environment is active and perform the actual dependency installation, not just a dry run.
- No browser response: the server must still be running. If the shell prompt returned immediately, check that the file is saved and contains code (wc -l chat_api.py). The Uvicorn command above will report import errors.
- If dependency resolution fails on Python 3.15, use an approved compatible Python environment; do not bypass company package restrictions.
- No matching machine: use the fictional ID in demo mode or an authorized existing sample ID in the sandbox.

This starter is not production-ready. Test locally with fictional data first; no client credentials or private data belong in GitHub.


## Quick fix: No module named uvicorn

If LangGraph is already installed but the combined requirements file fails on ChromaDB / ONNX Runtime, install the chat packages directly in the active virtual environment using your approved package index. This is the actual install, not a dry run:

```bash
python -m pip install --only-binary=:all: fastapi uvicorn neo4j
python -m uvicorn --version
python -m pip show fastapi uvicorn neo4j
```

Only after Uvicorn prints its version, start the demo from inside the chat folder:

```bash
CHAT_DEMO=1 python -m uvicorn chat_api:app --host 127.0.0.1 --port 8000
```

If the version check still fails, stop and inspect the installation error. Do not force ONNX Runtime or recreate the existing environment just to run this chat.


## Next step: connect to Neo4j after check.cypher succeeds

If check.cypher returned the expected fictional machine and failure, do not seed the database again. The VS Code Neo4j extension and the Python app have separate connections.

1. Stop the running Uvicorn server with Ctrl+C. Stay in the chat folder with the virtual environment active.
2. In Git Bash, enter the following, replacing the URI and user with your approved read-only sandbox connection settings (use the exact scheme, host and port from your approved connection):

```bash
export NEO4J_URI="YOUR_APPROVED_NEO4J_URI"
export NEO4J_USER="YOUR_USERNAME"
export NEO4J_DATABASE="neo4j"
unset CHAT_DEMO
python chat_api.py
```

3. Type the password at the local prompt; it is not displayed. Do not put credentials in this README, source files, GitHub, or chat. If the database name differs, use the approved database name.
4. Wait until Uvicorn reports it is running on http://127.0.0.1:8000, refresh that page and ask: What failures occurred on PKG-L03-SEAL-01?

The expected response is Carton Sealer 1: Carton jam at infeed, with no Fictional demo prefix. If the app reports a Neo4j query failure, review your configured URI, user, database, TLS requirements, and approved access. Do not change certificate validation or write to the database.
