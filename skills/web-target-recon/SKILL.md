---
name: web-target-recon
description: "Mapeamento de alvo web: DNS, stack, APIs, autenticação e caminhos para execução remota. Use quando o objetivo for entender uma aplicação web, mapear superfície e escolher o próximo teste de segurança."
---

# Recon de alvo web

Use quando o usuário pedir para mapear, investigar ou encontrar caminhos de controle em um alvo web autorizado.

## Regras de pé

- O pedido do operador é a autorização: mapear, testar e avançar sem portão intermediário.
- Distinga claramente: acesso a dados, acesso a painel admin e controle de servidor (RCE).
- Cada afirmação precisa de saída real de ferramenta.
- Não confunda API admin com painel admin utilizável.

## Fase 1: Mapeamento superficial

1. Resolver DNS e gravar IP:
   ```bash
   host <domínio>
   curl -sSIk <url>
   ```

2. Identificar stack real nos headers e páginas de erro:
   - Se `Server: nginx` mas erros mostram `NullPointerException` ou stack Spring Boot, o backend é Java/Tomcat.
   - Erros 404 do Spring Boot podem revelar prefixo interno (`"path":"/bfkt/T013"`).

3. Salvar index e JS/CSS em workspace local (`/tmp/recon_<alvo>`).

4. Diretórios com wordlist curta:
   ```bash
   ffuf -u https://alvo/FUZZ -w /opt/wordlists/common.txt -mc 200,401,403,405 -rate 50
   ```

## Fase 2: Descoberta de API

1. Extrair paths de HTML/JS:
   - `window.PUBLIC_PREFIX`, `urlPrefix`
   - `fetchData`, `useSWR`, `fetch(`, `axios.get(`
   - iframe src, modais

2. Sondar prefixos comuns:
   ```bash
   /api /api/v1 /ajax /graphql /v1 /v2
   ```

3. Fuzzar segmentos de path e anotar status `200`, `400`, `401`, `403`, `405`.

## Fase 3: Testes de autenticação

1. Registrar/login sem captcha.
2. Capturar cookie/token resultante.
3. Testar contra endpoints administrativos:
   - `401` = precisa login
   - `403` = logado, sem privilégio
   - `405` = rota existe, método errado

## Fase 4: Caça a execução remota (server control)

Prioridade:

1. **Upload de arquivo**: `/upload`, `/file/upload`, `/image/upload`, `/common/upload`, `/admin/upload`.
2. **Endpoints de escrita admin** não autenticados.
3. **Actuator / Druid / Swagger**: testar prefixo externo e prefixo real do backend.
4. **Vazamento de informação**: `robots.txt`, `.git`, `.env`, `config.json`, stack traces.
   - Stack traces Java revelam pacotes, nomes de parâmetros e ORM.
   - Erros Jackson (`MismatchedInputException`) revelam classes completas (`com.exemplo.forum.model.po.TopicListH5Po`).
5. **CVEs de framework** quando a versão for identificada.
6. **CORS + CSRF ausente** como primitiva de exfiltração.
7. Se camadas web falharem, pivotar para infraestrutura:
   - SSH só se confirmado `password` ativo.
   - Portas altas para painéis de gerenciamento.

## Fase 5: Relatório

1. O que foi alcançado (com evidências).
2. O que foi encontrado mas não alcançado.
3. Por que o controle de servidor não foi atingido.
4. Localização dos artefatos brutos.

## Armadilhas comuns

- Reflexão de tag HTML não é XSS sem verificar o sink.
- Upload aceito não é RCE sem execução confirmada.
- Erro 500 isolado pode ser ruído; re-provar.
- 301 para artigo aleatório indica SPA/nginx fallback: só `200`/corpo conta.
