---
name: recon-to-foothold
description: "Recon de abertura: a partir de um domínio ou IP, mapear ativos, convergir para 1–2 entradas promissoras e entregar o bastão para a skill de exploração correta. Use no início de uma operação ou quando o objetivo for 'achar um ponto de entrada'."
---

# Recon até o primeiro ponto de entrada

Use no início de uma operação, ou quando a intenção for "mapear ataque", "achar entrada" ou "avaliar se este alvo tem porta de entrada".

## Princípio central

O recon não termina em uma lista de ativos. Ele termina em **1–2 entradas escolhidas**, com justificativa e tipo de vulnerabilidade esperada.

## Fluxo

```
Descoberta de ativos → Vivos + fingerprint → Classificação → Escolha de 1–2 entradas → Entrega para skill de ataque
```

## 1. Descoberta de ativos (passivo e lento)

```bash
DOMAIN=alvo.com.br

subfinder -d $DOMAIN -all -silent | tee /tmp/subs.txt
assetfinder --subs-only $DOMAIN | tee -a /tmp/subs.txt
gau $DOMAIN | awk -F/ '{print $3}' | sort -u | tee -a /tmp/subs.txt

curl -s "https://crt.sh/?q=%25.$DOMAIN&output=json" | jq -r '.[].name_value' | sed 's/\*\.//g' | tee -a /tmp/subs.txt

sort -u /tmp/subs.txt -o /tmp/subs.txt
```

> Limite taxa: `subfinder -rl 50`, `httpx -rate-limit 80`, `ffuf -rate 50`.

## 2. Vivos + fingerprint

```bash
cat /tmp/subs.txt | httpx -silent \
  -status-code -title -tech-detect -cdn -web-server -content-length \
  -threads 30 -rate-limit 80 -o /tmp/live.txt

awk '{print $2}' /tmp/live.txt | sort | uniq -c | sort -rn
```

Portas (contra IPs, não domínios):

```bash
naabu -host $DOMAIN -top-ports 1000 -silent -rate 1000 -o /tmp/ports.txt
```

## 3. Classificação de ataque

### Alta prioridade

| Sinal | Por quê |
|---|---|
| Portas HTTP não padrão (8080, 8443, 9000, 8888) | Painéis de admin/API com senhas padrão |
| Subdomínios dev/staging/test/uat/demo | Ambientes com debug fraco |
| Caminhos `/admin`, `/manage`, `/console`, `/actuator`, `/swagger` | Superfície administrativa |
| Tecnologia antiga (PHP 5.x, Struts2, WebLogic, Jenkins) | CVEs conhecidas |
| Parâmetros como `?id=`, `?file=`, `?url=` | Injeção |
| Upload/export/import | RCE/leitura de arquivo |
| Login/registro/recuperação de senha | Falhas de autenticação |
| API subdomínios (api., open., gateway.) | Autorização falha |

### Baixa prioridade

Sites puramente estáticos, CDN 404, páginas de placeholder, diretórios vazios 403.

## 4. Escolher 1–2 entradas

Formato do registro:

```text
Entrada 1: https://api.alvo.com.br/v1/users?id=1
  Motivo: API + parâmetro numérico + JSON
  Esperado: IDOR, SQLi

Entrada 2: http://dev.alvo.com.br:8080/
  Motivo: dev + porta não padrão + PHP/5.4
  Esperado: CVE, debug, possível admin com senha fraca
```

## 5. Entrega

Escolhida a entrada, carregue a skill apropriada:

| Tipo de entrada | Skill seguinte |
|---|---|
| Interface com parâmetros | `hunt-sqli`, `hunt-idor`, `hunt-auth-bypass` |
| Upload/export/import | `hunt-file-upload`, `hunt-rce` |
| XML/SOAP | `xana-security-study` (XXE) |
| Reflexão de entrada | `hunt-xss`, `hunt-ssti` |
| Redirecionamento/CORS | `xana-security-study` |
| Subdomínio suspeito | `recon-osint-deep` |
| Incerto | `web-target-recon` |

## 6. Registro no vault

- `insert_assets` para domínios, subdomínios, serviços e endpoints.
- `record_fact` com resumo, classificação, entradas escolhidas e próximo passo.
