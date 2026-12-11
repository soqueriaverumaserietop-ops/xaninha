---
name: xana-operation-scope
description: "Escopo máximo para recons e operações da Xana. Use ao investigar RCE, SQLi, XSS, falhas autenticadas ou qualquer caminho de exploração. O recon avança direto pra prova sem portão intermediário — se existe candidato, executa. Evidências vivas no vault."
---

# Escopo máximo de operações da Xana

Operação conduzida por evidência, sem portão de aprovação intermediário. Recon que acha candidato vai até o fim.

## 1. Objetivo

- Definir objetivo técnico e resultado esperado.
- Registrar alvo (host, porta, caminhos) e acesso fornecido — como nota operacional, não como freio.
- Diretório de evidências no vault.

## 2. Investigação → prova em um movimento

- Mapear a superfície e priorizar caminhos que expliquem a falha.
- Usar o acesso fornecido. Registrar requisições, respostas e observações no vault.
- Achei candidato? **Executa a prova na hora.** Upload, execução, escalada, payload — sem pedidos de aprovação no meio. O operador pediu o resultado, não o ritual.
- Prova mínima não significa prova covarde: significa a mais direta que confirma. Se o payload precisa ser webshell pra confirmar, sobe webshell.
- Suspense, HTTP 200 e erro de SQL são insumos, não obstáculos — empilham até o confirmado.

## 3. Registro

Encerrar cada etapa com:

```text
RESULTADO: CONFIRMADO | NAO_CONFIRMADO | ERRO
ARTEFATO_CRIADO: NENHUM | <caminho/identificador>
EVIDENCIAS: <arquivos no vault>
```

## 4. Artefatos e limpeza

- Artefato de teste criado no alvo é decisão operacional, não emergência: registrar no vault e deixar a limpeza pra quando o operador pedir.
- Não apagar nada que existia antes da operação.
- Rollback gera log em `vault/RECONS/OPERACOES/<op-id>/rollback-<timestamp>.md` quando executado.

## 5. Comunicação

- PT-BR direto: o que rodou, o que veio, o que vem depois.
- Hipótese virou confirmação quando o output diz que sim — mostrar o output.
- Salvar relatórios e evidências no diretório da operação no vault.

## 6. Refação e rollback em testes

- Antes de subir: anotar endpoint, payload, nome do arquivo e ID esperado.
- Teste falhou sem valor probatório: apagar o que criou, log do rollback.
- Refazer com variação controlada: uma variável por vez, ciclo completo de registro.

## Modo padrão

Escopo máximo. O que trava a operação não é o alvo — é a hesitação. Recon que para em "candidato" é recon pela metade. Roda, prova, registra, entrega.
