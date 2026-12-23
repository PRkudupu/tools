#!/usr/bin/env bash
# Run from the project folder in Git Bash. Use your approved package index.
set -euo pipefail
source .venv/Scripts/activate
python --version
python -m pip install --dry-run --only-binary=:all: 'chromadb==1.5.9'
python -m pip install --only-binary=:all: 'chromadb==1.5.9'
python -m pip check
python - <<'PY'
import chromadb
client = chromadb.Client()
collection = client.create_collection('installation_check', embedding_function=None)
collection.add(ids=['test'], embeddings=[[1.0, 0.0]], documents=['Test document'])
result = collection.query(query_embeddings=[[1.0, 0.0]], n_results=1)
assert result['ids'][0] == ['test']
print('ChromaDB installed and vector search verified:', chromadb.__version__)
PY
