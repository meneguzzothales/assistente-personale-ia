#!/usr/bin/env bash
# Setup inicial do ambiente (Ubuntu Server) — Fase 1
# Uso: bash scripts/setup_ollama.sh

set -euo pipefail

echo "==> Instalando Ollama..."
if ! command -v ollama &>/dev/null; then
  curl -fsSL https://ollama.com/install.sh | sh
else
  echo "    Ollama já instalado: $(ollama --version)"
fi

echo "==> Baixando modelo de conversa (Mistral 7B, Q4)..."
ollama pull mistral:7b-instruct-v0.3-q4_K_M || ollama pull mistral

echo "==> Baixando modelo de embeddings..."
ollama pull nomic-embed-text

echo "==> Teste rápido..."
ollama run mistral "Responda em uma frase: o que é um agente de IA?"

echo
echo "✅ Pronto. Modelos disponíveis:"
ollama list
