# Roadmap

## Fase 1 — Memória 🚧 (em andamento)

**Objetivo**: a IA sabe tudo sobre a pessoa assistida e responde perguntas.

- [x] Definir arquitetura e stack
- [ ] Instalar Ollama + modelo Mistral 7B no servidor
- [ ] Script de ingestão de documentos (PDF, DOCX, planilhas)
- [ ] Indexação com embeddings (ChromaDB)
- [ ] Pipeline de pergunta/resposta com citação de fonte
- [ ] Interface de teste (CLI primeiro, Open WebUI depois)
- [ ] Dataset fictício para validação (`data/ficticio/`)

**Aprendizados**: embeddings, chunking, RAG, prompts, avaliação de recuperação.

## Fase 2 — Ações 📋 (planejada)

**Objetivo**: o agente *executa*, não só responde.

- [ ] Function calling com Ollama (definição de tools)
- [ ] Tool: agendar consulta (Google Calendar API)
- [ ] Tool: lembrete de medicamento (rotina agendada)
- [ ] Tool: solicitação de medicamento à farmácia (e-mail/WhatsApp)
- [ ] Camada de validação humana antes de ações críticas (ex. nada de medicação sai sem confirmação)

**Aprendizados**: agentes com estado, tool use, guardrails e validação de ações.

## Fase 3 — Ambiente 📋 (planejada)

**Objetivo**: percepção da casa e alertas proativos.

- [ ] STT local (Whisper) — para a mãe/visitantes conversarem com o sistema
- [ ] TTS local (Piper) — respostas faladas
- [ ] Câmeras + Frigate com detecção de quedas
- [ ] Alertas automáticos (Telegram/WhatsApp) em evento anômalo

**Aprendizados**: visão computacional aplicada, sistemas de tempo real, notificações.

> ⚠️ Nota: a pessoa assistida não fala, não escuta e não anda. A interface de voz é para os **cuidadores**; a percepção por câmera cobre emergências (quedas).
