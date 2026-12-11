---
name: api-recon
description: "Mapear APIs de aplicações web: endpoints, métodos, parâmetros e pontos de autenticação. Use antes de testar SQLi, IDOR, SSRF ou outras falhas em APIs."
---

# Recon de APIs web

Use quando for necessário mapear a superfície de API de uma aplicação web autorizada, antes de testar vulnerabilidades.

## Limite

Esta skill é **somente reconhecimento**: enumera path, método, parâmetros e rotas. Não executa SQLi, XSS, fuzzing destrutivo, brute force ou alteração de estado.

## Abordagem em duas camadas

| Camada | Fonte | Produz |
|---|---|---|
| Estática | Bundles JS | Paths, rotas, campos candidatos |
| Dinâmica | Navegador + hook/stub | Método, body, headers, parâmetros reais |

## 1. Coleta estática

### 1.1 HTML de entrada

```bash
curl -s https://alvo.com.br/ -o /tmp/index.html
```

Identificar:
- `<script src="...">` e lazy chunks.
- `manifest.json`, `asset-manifest.json`.
- Variáveis de configuração em `window.__CONFIG__` etc.

### 1.2 Extração de paths de JS

```bash
mkdir -p /tmp/js
cat /tmp/index.html | grep -oE 'https?://[^"'"'<>]+\.js' | sort -u > /tmp/js-urls.txt
while read u; do curl -s "$u" -o "/tmp/js/$(basename $u)"; done < /tmp/js-urls.txt
```

Grep por padrões:

```bash
grep -rhoaE '"/api[^"]*"' /tmp/js/*.js | sort -u | head -100
grep -rhoaE '"/v[0-9]+[^"]*"' /tmp/js/*.js | sort -u | head -100
```

### 1.3 Parâmetros candidatos

```bash
grep -rhoaE '(params|data|body|payload)\s*:\s*\{' /tmp/js/*.js | head -30
grep -rhoaE '"/api[^"]+"' /tmp/js/*.js | head -30
```

## 2. Análise dinâmica (sem credenciais reais)

Quando a aplicação exige login:

1. Interceptar bootstrap (login, permissões, menu) via script injetado.
2. Stubbar respostas com sucesso e dados vazios.
3. Navegar pela SPA para forçar chamadas.
4. Registrar outbound: URL, método, headers, body.

Ferramentas úteis:
- Puppeteer/Playwright com `page.on('request', ...)`.
- Browser DevTools → Network → HAR.

## 3. Documentação da API

Procurar:

```bash
/swagger-ui.html
/openapi.json
/v2/api-docs
/api-docs
/graphql
```

## 4. Entrega

Produza:

- `api_list.txt`: `METHOD /path [parâmetros] [origem: static\|runtime]`.
- `param_candidates.json`: path, campos, transporte (`query|json|form|graphql`), confiança.
- Registro de endpoints no vault.

Depois disso, carregue a skill de ataque apropriada:

| Padrão | Skill |
|---|---|
| Parâmetros numéricos de ID | `hunt-idor`, `hunt-sqli` |
| Parâmetros `url=`, `src=`, `endpoint=` | `hunt-ssrf` |
| Upload/import/export | `hunt-file-upload` |
| Autenticação/sessão | `hunt-auth-bypass` |
