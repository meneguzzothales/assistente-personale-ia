# Arquitetura

## Visão geral

```
┌─────────────────────────────────────────────────────────┐
│                    SERVIDOR LOCAL (Ubuntu)               │
│                                                          │
│  ┌────────────┐   ┌──────────────┐   ┌───────────────┐  │
│  │  Interfaces │  │   Agente     │   │  Armazenamento │  │
│  │            │   │              │   │                │  │
│  │ • Open WebUI│←→│ • LLM (Ollama│←→ │ • ChromaDB     │  │
│  │ • n8n/Flow  │  │   Mistral 7B)│   │   (embeddings) │  │
│  │ • Telegram  │  │ • Tools      │   │ • SQLite       │  │
│  │   (futuro)  │  │   (agenda,   │   │   (estruturado)│  │
│  │             │  │   lembretes) │   │ • Documentos   │  │
│  └────────────┘   └──────┬───────┘   └───────────────┘  │
│                          │                               │
│  ┌────────────┐   ┌──────▼───────┐                       │
│  │  Câmeras    │──▶│  Frigate +   │   (Fase 3)           │
│  │  (Fase 3)   │   │  det. quedas │                       │
│  └────────────┘   └──────────────┘                       │
└─────────────────────────────────────────────────────────┘
          │
          ▼  (apenas alertas, nunca dados)
   📱 Telegram/WhatsApp → mãe/cuidadores
```

## Fluxo da Fase 1 (memória)

1. **Ingestão** (`src/ingest/`): documentos (PDF de receitas, laudos, planilhas de medicação) são lidos, divididos em *chunks* e convertidos em embeddings.
2. **Índice** (`src/rag/`): embeddings ficam no ChromaDB, no disco local.
3. **Consulta**: pergunta do usuário → embedding → busca por similaridade → os trechos mais relevantes entram no contexto do LLM → resposta com citação da fonte original.

## Decisões técnicas

### RAG em vez de fine-tuning
- Fine-tuning ensina *estilo/comportamento*; RAG armazena *fatos* (quais remédios, quando foi a consulta). Nosso problema é 100% de fatos mutáveis → **RAG**.
- Fatos mudam (medicação ajustada, nova consulta): no RAG basta re-ingestar o documento; no fine-tuning seria preciso retreinar.
- RAG cita a fonte — essencial em contexto de saúde.

### Modelos abertos self-hosted (Mistral) em vez de API
- Dados de saúde de terceiros → LGPD → nada sai da rede local.
- Custo marginal zero por consulta.
- Trade-off aceito: respostas mais lentas em CPU (3–8 tok/s) — suficiente para o caso de uso.

### Quantização Q4
- Modelos 7–8B quantizados cabem em RAM modesta com perda de qualidade mínima para tarefas de recuperação + síntese.

## Hardware

- Fase inicial: CPU (ex. i5/i7 8ª gen+) + 32 GB RAM — roda 7B/14B via Ollama.
- Fase 3 (visão): GPU usada (RTX 3060 12 GB) ou Coral TPU para o Frigate.
