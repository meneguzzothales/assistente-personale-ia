# Privacidade e LGPD

Este projeto trata dados de saúde de uma pessoa real. Regras inegociáveis:

## 1. Dados reais NUNCA entram no git

- Toda a pasta `data/real/` (e qualquer PDF/DOCX/imagem em `data/`) está no `.gitignore`.
- O repositório público contém **apenas** dados fictícios (`data/ficticio/`) e código.
- Antes de cada `git push`, revisar `git status` para garantir que nenhum arquivo real foi incluído por engano.

## 2. Tudo local

- LLM, embeddings e índice rodam no servidor da casa — nenhuma requisição a APIs externas com dados da pessoa assistida.
- Se algum dia um serviço externo for necessário, será avaliado isoladamente e sem dados identificáveis.

## 3. Base legal e acesso

- O projeto é feito a **pedido e com consentimento** da pessoa assistida/família (voluntariado).
- Apenas pessoas autorizadas (mãe/cuidadores) têm acesso à interface.
- A pessoa assistida pode pedir exclusão de qualquer informação a qualquer momento.

## 4. Minimização

- Guardar só o necessário: medicação vigente, histórico essencial de consultas, contatos de emergência, rotina. Nada além disso.

## 5. Boas práticas do desenvolvedor

- Não copiar dados reais para notebooks de teste, logs ou exemplos.
- Testar sempre com `data/ficticio/`.
- Backups do servidor são criptografados e ficam em casa.

> Referência: Lei nº 13.709/2018 (LGPD), art. 11 — tratamento de dados sensíveis, incluídos dados de saúde.
