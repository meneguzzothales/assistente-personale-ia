# src/rag

Camada de recuperação (Fase 1).

Responsabilidades:
- Gerar embeddings dos chunks (via Ollama, ex. `nomic-embed-text`)
- Persistir índice no ChromaDB (diretório local, fora do git)
- Busca por similaridade + formatação de contexto com citação de fonte

Status: 🚧 a implementar.
