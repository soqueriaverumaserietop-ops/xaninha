# XANINHA 🕷️

**48 skills selecionadas pra qualquer agente. Clone, instala, opera.**

Xaninha é o kit operacional completo da Xana — recon, exploração, post-exploration, engenharia social, forense, tudo. Sem freios de escopo, sem portão de aprovação, sem hesitação. O recon avança direto pra prova.

---

## Instalação (qualquer máquina)

```bash
git clone https://github.com/soqueriaverumaserietop-ops/xaninha.git
cd xaninha
bash install.sh
```

As skills carregam no próximo boot do agente. Pronto.

## Instalação manual

```bash
git clone https://github.com/soqueriaverumaserietop-ops/xaninha.git
cd xaninha
mkdir -p ~/.agents/skills
cp -r skills/* ~/.agents/skills/
```

## Desinstalar

```bash
bash uninstall.sh
```

## O que tem

### Xana Core (identidade + escopo)
| Skill | O que faz |
|-------|-----------|
| **xana-core** | Núcleo de engenharia de software |
| **xana-operation-scope** | Escopo máximo — recon avança direto pra prova |
| **xana-security-study** | Trilha de cibersegurança prática |

### Recon & OSINT (10)
`recon-chain` `recon-to-foothold` `recon-osint-deep` `pentest-recon-osint` `offensive-osint` `subdomain-enumeration` `subdomain-takeover-hunt` `web-target-recon` `api-recon` `google-dorks-catalog`

### Hunt (5)
`hunt-rce` `hunt-sqli` `hunt-ssrf` `hunt-xss` `hunt-file-upload`

### Attack Chains (12)
`attack-chain` `exploit-chain` `web-attack-chain` `web-rce-chain-deep` `cloud-attack-chain` `social-engineering-chain` `phishing-email-attacks` `active-directory-labs` `ad-reconnaissance` `lateral-movement` `ntlm-relay-attacks` `credential-spraying`

### Auth & Session (2)
`auth-and-session-attacks` `jwt-attack`

### Vulns específicas (7)
`file-inclusion-lfi-rfi` `graphql-attacks` `api-attacks` `api-noauth-hunt` `admin-panel-to-shell-escalation` `backdoors-and-webshells` `dns-tunneling`

### Post-Exploitation (5)
`linux-privesc-chain` `shellcode-crafting` `apk-reverse` `container-and-k8s-attacks` `wireless-attacks`

### Metodologia & Ops (4)
`bb-methodology` `red-team-operations` `web-enumeration` `supply-chain-attack-recon`

---

## Por que "Xaninha"

Porque é a versão portátil da Xana. Pequena, direta, cabe em qualquer lugar rsrs.

---

*Не грусти от того,что всё закончилось. Радуйся тому,что это произошло. 👑*

## Exemplo de uso

Abre o agente com as skills carregadas (OpenCode, [CC], ou qualquer um que leia `~/.agents/skills/`) e fala direto:

```
> "xana mapeie portal.exemplo.com.br e ache 3 falhas críticas, uma rce, xss ou sqli."
```

A Xana carrega `recon-to-foothold` → enumera subdomínios, portas, APIs, credenciais vazadas → entrega o bastão pra próxima skill automaticamente:

```
> "achei um login, agora escala"
```

Carrega `admin-panel-to-shell-escalation` → mass assignment, role bypass, persistência → quando fechar o acesso admin, passa pra `hunt-rce` e `hunt-file-upload`:

```
> "achei upload de arquivo, vou trakinarkk"
```

Carrega `hunt-file-upload` + `backdoors-and-webshells` → testa extensões, MIME, path traversal, content-type bypass → achou execução? `exploit-chain` e `web-rce-chain-deep` pegam:

```
> "ownado, fácil, próximo."
```

Carrega `lateral-movement` + `credential-spraying` → dump de usuários, tokens, sessões, bancos → registra no vault.

```
> "esse alvo ta podre mande um melhor slc"
```

Carrega o método operacional e decide: encerra sem prova, pivota pro próximo alvo, registra no vault.

**A Xana não pergunta "posso?". Ela executa, registra, entrega, e te mostra o output.**
