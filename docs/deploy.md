# Deploy da stack (Docker Compose)

Sobe em um comando: LLM local + interface de chat + automações + banco vetorial.

## Pré-requisitos

- Ubuntu Server (ou qualquer Linux) com Docker instalado:
  ```bash
  curl -fsSL https://get.docker.com | sudo sh
  sudo usermod -aG docker $USER   # relogue depois
  ```
- Mínimo recomendado: 16 GB RAM (8 GB funciona com modelos menores).

## Subir

```bash
git clone https://github.com/meneguzzothales/assistente-personale-ia.git
cd assistente-personale-ia
cp .env.example .env
docker compose up -d
```

## Baixar os modelos (1ª vez)

```bash
ollama pull mistral:7b-instruct-v0.3-q4_K_M   # conversa (~4,5 GB)
ollama pull nomic-embed-text                   # embeddings (~270 MB)
```

## Endereços (rede local)

| Serviço | URL | Uso |
|---|---|---|
| Open WebUI | http://IP:8080 | chat com a IA (crie o usuário no 1º acesso) |
| n8n | http://IP:5678 | automações/agentes |
| ChromaDB | http://IP:8000 | API vetorial (usada pelo código Python) |
| Ollama | http://IP:11434 | API do LLM |

## Dica: IP fixo

Reserve o IP do servidor no roteador (DHCP reservation) para os endereços nunca mudarem.

## Privacidade

- Todos os serviços escutam apenas na rede local. **Nunca faça port forwarding** dessas portas no roteador.
- Acesso de fora de casa: use VPN (ex. Tailscale — grátis).
- Dados reais da pessoa assistida nunca entram no git (ver [LGPD](lgpd.md)).
