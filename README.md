# Assistente Personale IA

> Assistente de cuidado **self-hosted** para acompanhamento de pessoa com deficiência: medicação, consultas, rotina e alertas — 100% local, sem dados saindo de casa.

## O que é

Um agente de IA que concentra todas as informações de cuidado de uma pessoa (medicamentos, histórico de consultas, contatos, rotina) e responde perguntas em linguagem natural sobre elas. Em fases futuras, passa a **executar ações** (agendar consultas, lembrar medicação) e **perceber o ambiente** (câmeras para detecção de quedas, alertas à família).

**Motivação**: acompanhar voluntariamente uma pessoa com deficiência que não fala, não escuta e não anda, morando apenas com a mãe — garantindo que qualquer pessoa autorizada encontre a informação certa na hora certa.

## Por que self-hosted

- **Privacidade**: dados médicos e sensíveis (LGPD) nunca saem da rede local.
- **Custo zero de API**: modelos abertos (Mistral) rodando em hardware próprio.
- **Disponibilidade**: funciona mesmo sem internet.

## Stack

| Camada | Tecnologia | Status |
|---|---|---|
| LLM local | [Ollama](https://ollama.com) + Mistral (7B) | 🚧 em setup |
| Memória (RAG) | Python + LlamaIndex + ChromaDB | 🚧 em setup |
| Agentes/ações | Function calling + Google Calendar API | 📋 planejado |
| Voz | Whisper (STT) + Piper (TTS) | 📋 planejado |
| Visão | Frigate + detecção de quedas | 📋 planejado |
| Alertas | Telegram/WhatsApp para a família | 📋 planejado |

## Roadmap

Ver detalhes em [`docs/roadmap.md`](docs/roadmap.md).

1. **Fase 1 — Memória**: ingestão de documentos (receitas, laudos, planilhas) e perguntas/respostas via RAG.
2. **Fase 2 — Ações**: o agente *faz*, não só responde (agendamentos, lembretes, solicitações).
3. **Fase 3 — Ambiente**: voz, câmeras e alertas para a casa.

## Arquitetura

Ver [`docs/arquitetura.md`](docs/arquitetura.md) — diagrama e decisões técnicas (por que RAG em vez de fine-tuning, por que modelos abertos, restrições de hardware).

## Privacidade e LGPD

O repositório **nunca** contém dados reais da pessoa assistida. Dados reais vivem apenas no servidor local e são ignorados pelo git (ver `.gitignore` e [`docs/lgpd.md`](docs/lgpd.md)).

## Demo

📹 *Placeholder — vídeo de demonstração (2 min) em breve.*

## Sobre

Projeto pessoal de estudo em engenharia de IA (RAG, agentes, LLM local e visão computacional) com propósito social real.
