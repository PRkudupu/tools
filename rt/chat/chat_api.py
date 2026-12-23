"""Local FastAPI adapter for the LangGraph workflow."""
import os
import re
from getpass import getpass
from pathlib import Path
from fastapi import FastAPI
from fastapi.responses import FileResponse
from pydantic import BaseModel, Field
from neo4j_orchestrator import workflow

app = FastAPI()

class ChatRequest(BaseModel):
    question: str = Field(min_length=1, max_length=500)

@app.get('/')
def home():
    return FileResponse(Path(__file__).with_name('index.html'))

@app.post('/chat')
def chat(request: ChatRequest):
    match = re.search(r'\bPKG-[A-Z0-9]+(?:-[A-Z0-9]+)+\b', request.question, re.IGNORECASE)
    if not match:
        return {'answer': 'Please include a machine ID, such as PKG-L03-SEAL-01.'}
    try:
        rows = workflow.invoke({'machine_id': match.group(0).upper()}).get('response', [])
        mode = '[Fictional demo] ' if os.getenv('CHAT_DEMO') == '1' else ''
        if not rows:
            return {'answer': mode + 'No matching machine found.'}
        lines = [f"{row['machine']}: {row['failure'] or 'No failure recorded'}" for row in rows]
        return {'answer': mode + '\n'.join(lines)}
    except Exception:
        return {'answer': 'Neo4j query failed. Check the approved connection settings.'}

if __name__ == '__main__':
    import uvicorn
    if os.getenv('CHAT_DEMO') != '1':
        if not os.getenv('NEO4J_URI') or not os.getenv('NEO4J_USER'):
            raise SystemExit('Set NEO4J_URI and NEO4J_USER locally first.')
        if not os.getenv('NEO4J_PASSWORD'):
            os.environ['NEO4J_PASSWORD'] = getpass('Neo4j password: ')
    uvicorn.run(app, host='127.0.0.1', port=8000)
