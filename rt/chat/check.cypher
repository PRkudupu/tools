// Read-only check for the fictional sample in the approved Neo4j sandbox.
// Expected: Carton Sealer 1 | Carton jam at infeed
MATCH (f:FailureEvent)-[:OCCURRED_ON]->(m:Machine {id: 'PKG-L03-SEAL-01'})
RETURN m.name AS machine, f.description AS failure;
