## graphify

This project has a knowledge graph at graphify-out/ with god nodes, community structure, and cross-file relationships.

When the user types `/graphify`, use the installed graphify skill or instructions before doing anything else.

Rules:
- When graphify-out/graph.json exists, run `graphify query "<question>"` before your first grep, search or source-file read for a codebase question, and put this rule in every subagent prompt that explores code. Read raw files only for lines the graph or an earlier read already located. Use `graphify path "<A>" "<B>"` for relationships and `graphify explain "<concept>"` for focused concepts. When the answer is under a Markdown heading, `graphify section "<heading>"` prints that section's text, so the .md need not be opened. These return a scoped subgraph, usually much smaller than GRAPH_REPORT.md or raw grep output.
- Dirty graphify-out/ files are expected after hooks or incremental updates; dirty graph files are not a reason to skip graphify. Only skip graphify if the task is about stale or incorrect graph output, or the user explicitly says not to use it.
- If graphify-out/wiki/index.md exists, use it for broad navigation instead of raw source browsing.
- Read graphify-out/GRAPH_REPORT.md only for broad architecture review or when query/path/explain do not surface enough context.
- After modifying code, run `graphify update .` to keep the graph current (AST-only, no API cost).
- A committed graphify-out/graph.json is rewritten whole on every build, so a large diff to it in a pull request is expected. Do not flag it as churn or suggest skipping the graph rebuild or its hooks.

## Consultas de estudio para el examen

- Responder en español, de forma directa, según el material de las clases. Primero dar la respuesta y después una explicación breve si ayuda.
- Consultar Graphify primero y verificar el detalle en `Biblioteca de estudio/NN - Clase.md` o en el original de `Transcripciones/`. Citar clase/tema y fuente. No tratar una conexión del grafo como prueba clínica.
- Los 39 originales están inventariados en `graphify-out/documentos.json`, agrupados en 27 temas conforme a `tmp/registro_clases.json`. Los PDF y audios existentes son resúmenes derivados, no fuentes independientes.
- La biblioteca de texto integra resúmenes y extracción del texto original. No asegura lectura completa de las imágenes incrustadas. Las cuatro dietas ABO tienen texto defectuoso: extracción/OCR parcial, consultar originales para detalles de listas alimentarias.
- Medicina ortomolecular contiene diapositivas de un tema y transcripción de microbiota: mantener la distinción. El documento de exposoma duplica casi por completo la consulta de toxicología del 20 de abril.
- Distinguir lo que sostiene el docente o un documento de postura de lo que tiene evidencia clínica establecida. No inventar contenido ausente. Si el material no basta, decirlo.
- Para ejecutar Graphify en este equipo, usar `graphify.ps1` o el intérprete registrado en `graphify-out/.graphify_python` con `-m graphify`. Evitar reconstruir el grafo con AST solamente: esta biblioteca requiere extracción semántica.

Para localizar detalles que no aparecen en el mapa conceptual, se puede buscar en el texto de las 27 clases con el intérprete de .graphify_python y `tmp/buscar_material.py "términos"`. El resultado indica clase y línea para verificar el pasaje completo.

El mapa conceptual se extrae de los 27 resúmenes íntegros. Los 39 originales se incorporan como documentos enlazados a sus clases; no se afirma extracción semántica íntegra de todos sus contenidos.


- Matrix viviente (clase 26): fuente aportada íntegra hasta 1:59:51, donde se corta. Los ocho ejes no están completos; horarios de vitaminas, unidades y cálculo de pH presentan inconsistencias. Responder solo con lo documentado y atribuir las propuestas a Mariana Gómez.
- Preferencia expresa del usuario: responder consultas de estudio exclusivamente con sus apuntes, sin añadir fuentes externas. Cuando algo falta o es ambiguo, indicarlo.
