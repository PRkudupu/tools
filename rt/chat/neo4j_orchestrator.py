"""Generic packaging-machine graph example. Uses a fixed read-only query."""
import os
from typing import TypedDict
from langgraph.graph import END, START, StateGraph
from neo4j import GraphDatabase

class GraphState(TypedDict, total=False):
    machine_id: str
    response: list[dict]

def query_neo4j(state: GraphState) -> dict:
    machine_id = state['machine_id']
    if os.getenv('CHAT_DEMO') == '1':
        # Fictional local fixture; no database or external service is contacted.
        rows = [{'machine_id': machine_id, 'machine': 'Carton Sealer 1',
                 'failure': 'Fictional carton jam at infeed'}] if machine_id == 'PKG-L03-SEAL-01' else []
        return {'response': rows}
    with GraphDatabase.driver(
        os.environ['NEO4J_URI'],
        auth=(os.environ['NEO4J_USER'], os.environ['NEO4J_PASSWORD']),
    ) as driver:
        records, _, _ = driver.execute_query(
            '''MATCH (m:Machine {id: $machine_id})
               OPTIONAL MATCH (f:FailureEvent)-[:OCCURRED_ON]->(m)
               RETURN m.id AS machine_id, m.name AS machine,
                      f.description AS failure
               LIMIT 20''',
            machine_id=machine_id,
            database_=os.getenv('NEO4J_DATABASE', 'neo4j'),
            routing_='r',
        )
    return {'response': [record.data() for record in records]}

builder = StateGraph(GraphState)
builder.add_node('query_neo4j', query_neo4j)
builder.add_edge(START, 'query_neo4j')
builder.add_edge('query_neo4j', END)
workflow = builder.compile()
