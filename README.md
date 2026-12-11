# XANINHA 🕷️

**499 skills selecionadas pra qualquer agente. Clone, instala, opera.**

Xaninha é o kit operacional completo da Xana — recon, exploração, post-exploration, engenharia social, RE, game hacking, cloud, AD, mobile, tudo. Sem freios de escopo, sem portão de aprovação, sem hesitação. O recon avança direto pra prova.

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

### Hunt (67)
`hunt-rce` `hunt-sqli` `hunt-ssrf` `hunt-xss` `hunt-file-upload` `hunt-idor` `hunt-ato` `hunt-auth-bypass` `hunt-llm-ai` `hunt-mcp-security` `hunt-ssti` `hunt-deserialization` `hunt-nosqli` `hunt-wordpress` `hunt-nextjs` `hunt-nodejs` `hunt-nestjs` `hunt-laravel` `hunt-django` `hunt-fastapi` `hunt-springboot` `hunt-aspnet` `hunt-firebase` `hunt-supabase` `hunt-k8s` `hunt-cicd` `hunt-oauth` `hunt-saml` `hunt-jwt-crypto` `hunt-session` `hunt-mfa-bypass` `hunt-brute-force` `hunt-captcha-bypass` `hunt-forgot-password` `hunt-mass-assignment` `hunt-race-condition` `hunt-cache-poison` `hunt-host-header` `hunt-http-smuggling` `hunt-cors` `hunt-csrf` `hunt-clickjacking` `hunt-graphql` `hunt-grpc` `hunt-websocket` `hunt-xxe` `hunt-lfi` `hunt-ldap` `hunt-dom` `hunt-open-redirect` `hunt-shadow-api` `hunt-spa-api` `hunt-source-leak` `hunt-fintech-graphql` `hunt-rag-vector` `hunt-prototype-pollution` `hunt-cloud-misconfig` `hunt-metrics-exposure` `hunt-sharepoint` `hunt-ntlm-info` `hunt-subdomain` `hunt-tls-network` `hunt-business-logic` `hunt-write-gap` `hunt-schema-enumeration` `hunt-exceptional-conditions` `hunt-html-injection` `hunt-information-disclosure` `hunt-dispatch` `hunt-misc`

### Offensive (78)
Checklists densos por classe: `offensive-rce` `offensive-sqli` `offensive-xss` `offensive-ssrf` `offensive-ssti` `offensive-xxe` `offensive-jwt` `offensive-oauth` `offensive-idor` `offensive-file-upload` `offensive-waf-bypass` `offensive-active-directory` `offensive-windows-privesc` `offensive-linux-privesc` `offensive-lateral-movement` `offensive-persistence` `offensive-c2-frameworks` `offensive-edr-evasion` `offensive-phishing` `offensive-social-engineering` `offensive-cloud` `offensive-k8s-attacks` `offensive-container-escape` `offensive-deserialization` `offensive-fuzzing` `offensive-exploit-development` `offensive-shellcode` `offensive-request-smuggling` `offensive-wifi` `offensive-netexec` `offensive-supply-chain` `offensive-crypto-attacks` `offensive-data-exfiltration` `offensive-tls-attacks` `offensive-toctou` `offensive-race-condition` `offensive-parameter-pollution` `offensive-open-redirect` `offensive-graphql` `offensive-api-abuse` `offensive-api-security` `offensive-mobile` `offensive-iot` `offensive-initial-access` `offensive-cicd-pipeline` `offensive-cicd-secrets` `offensive-dependency-confusion` `offensive-anti-forensics` `offensive-keylogger-arch` `offensive-fast-checking` `offensive-bug-identification` `offensive-business-logic` `offensive-reporting` `offensive-osint-methodology` `offensive-network-attacks` `offensive-bluetooth-ble` `offensive-bluetooth-classic` `offensive-evil-twin` `offensive-deauth-disassoc` `offensive-krack-fragattacks` `offensive-lorawan-sub-ghz` `offensive-zigbee-thread-matter` `offensive-z-wave` `offensive-wpa2-psk` `offensive-wpa3-sae` `offensive-wpa-enterprise` `offensive-wps` `offensive-wifi-recon` `offensive-exploit-dev-course` `offensive-fuzzing-course` `offensive-crash-analysis` `offensive-vuln-classes` `offensive-basic-exploitation` `offensive-windows-boundaries` `offensive-mitigations` `offensive-advanced-redteam` `offensive-ai-security` `offensive-mcp`

### Attack Chains (25)
`attack-chain` `exploit-chain` `web-attack-chain` `web-rce-chain-deep` `cloud-attack-chain` `social-engineering-chain` `phishing-email-attacks` `active-directory-labs` `ad-reconnaissance` `lateral-movement` `ntlm-relay-attacks` `credential-spraying` `domain-infiltration-chain` `credential-breach-chain` `evasion-chain` `exfiltration-chain` `mobile-attack-chain` `reverse-engineering-chain` `intelligence-chain` `methodology-chain` `network-control-chain` `lab-and-training-chain` `framework-chain` `cross-attack-chains` `attack-chain-orchestration`

### Web Deep (13)
Séries com critério de confirmação rigoroso: `web-access-control-deep` `web-api-surface-deep` `web-auth-attack-deep` `web-business-logic-deep` `web-file-and-path-deep` `web-infra-misconfig-deep` `web-injection-deep` `web-redirect-cors-deep` `web-ssti-deep` `web-xxe-deep` `web-vuln-hunting` `web-pentest-workflow` `targeted-web-exploitation`

### AD & Identity (20)
`bloodhound-domain-analysis` `kerberoasting` `as-rep-roasting` `golden-and-silver-tickets` `pass-the-hash-ticket` `gpp-and-group-policy-attacks` `domain-persistence` `credential-theft` `smb-attacks` `ldap-query-and-enumeration` `email-and-exchange-attacks` `exchange-owa-attack` `m365-entra-attack` `okta-attack` `saml-sso-attack` `oauth-and-sso-attacks` `password-spray-methodology` `enterprise-vpn-attack` `vmware-vcenter-attack` `offensive-netexec`

### Cloud (12)
`aws-attacks` `azure-attacks` `gcp-attacks` `cloud-iam-deep` `cloud-metadata-and-ssrf` `cloud-key-and-credential-attacks` `cloud-storage-bucket-attack` `cloud-config-audit` `cloud-asset-discovery` `serverless-attacks` `iam-and-privilege-escalation` `firebase-supabase-attack`

### PrivEsc (12)
`privesc-enumeration` `capabilities-and-permissions` `docker-and-container-escape` `docker-privesc` `nfs-and-shared-dir` `suid-and-privileged-binaries` `path-and-env-hijack` `kernel-exploitation` `cron-job-hijacking` `writable-files-and-config` `sudo-abuse` `www-to-root-centos7`

### RE & Binary (31)
`binary-analysis` `binary-and-pwn-labs` `binary-diff` `elf-file-analysis` `pe-file-analysis` `dotnet-reverse` `js-reverse` `mobile-reverse` `ida-reverse` `radare2` `firmware-analysis` `frida-hook-and-injection` `dynamic-debugging` `dynamic-instrumentation` `static-analysis` `obfuscation-deobfuscation` `packing-and-unpacking` `malware-sample-analysis` `patch-diff-exploit` `protocol-reversing` `protocol-exploitation` `cryptographic-algorithm-identification` `reverse-engineering` `reverse-engineering-api` `reverse-engineer-anything` `re-lab-toolkit` `dsl-vm-reverse` `edr-bypass-re` `net-and-java-reverse-engineering` `runtime-hook-and-injection` `stealth-browser-launch`

### Exploit Dev (13)
`exploit-development` `exploit-frameworks` `exploit-code-repositories` `format-string-exploitation` `stack-and-heap-exploitation` `rop-chain-construction` `shellcode-crafting` `offensive-shellcode` `payload-gen-and-obfuscation` `process-injection-and-memory-execution` `memory-shell-injection` `shellcode-encryption-and-encoding` `signature-and-pattern-bypass`

### Evasion (10)
`evasion-chain` `offensive-edr-evasion` `edr-bypass-re` `sandbox-and-edr-evasion` `living-off-the-land` `dll-hijacking-and-sideloading` `covert-channel-and-encoding` `http2-header-impersonation` `tls-fingerprint-impersonation` `auto-proxy-rotation`

### Game & Mobile (12)
`anti-cheat` `game-cheat` `game-engine` `game-hacking` `graphics-api` `dma-attack` `windows-kernel` `mobile-security` `mobile-competitive-game-security` `crack-keygen` `ios-redteam-pipeline` `apk-redteam-pipeline`

### SE & Phishing (14)
`phishing-email-attacks` `phishing-page-cloning` `spear-phishing` `smishing-sms-phishing` `vishing-voice-phishing` `whaling-executive-phishing` `qr-code-phishing` `oauth-phishing` `mitm-phishing-evilginx` `watering-hole-attacks` `usb-drop-rubber-ducky` `wi-fi-phishing-evil-twin` `social-engineering-methodology` `offensive-phishing`

### Wireless & Network (6)
`wireless-attacks` `wireless-brute-force` `vlan-hopping-and-l2` `arp-dns-spoofing` `dhcp-attacks` `slow-dos-and-flooding`

### Crack & Creds (14)
`offline-hash-cracking` `online-brute-force` `database-brute-force` `ftp-smb-mail-brute-force` `ssh-rdp-brute-force` `web-login-brute-force` `hash-id-and-conversion` `archive-and-document-password` `special-format-cracking` `wordlist-and-rule-generation` `gpu-and-distributed-cracking` `hardcoded-credential-hunt` `github-secret-hunting` `error-log-mining`

### Recon & OSINT (13 + utilitários)
`recon-chain` `recon-to-foothold` `recon-osint-deep` `pentest-recon-osint` `offensive-osint` `subdomain-enumeration` `subdomain-takeover-hunt` `web-target-recon` `api-recon` `google-dorks-catalog` `asn-infrastructure-mapping` `ct-log-enumeration` `origin-ip-discovery` + `vhost-enumeration` `visual-recon` `asset-screenshot-and-archive` `port-mass-scan` `port-service-discovery` `directory-discovery` `staging-subdomain-hunt` `js-source-and-api-extraction` `js-secrets-extraction` `source-leak-hunt` `github-and-code-leak-search` `employee-and-supply-chain-intel` `service-version-fingerprint` `waf-and-cdn-detection` `cms-detection` `cms-fingerprinting` `tech-stack-fingerprinting` `email-security` `proxy-pool` `ops-proxyns` `humanize-automation` `packet-capture-and-protocol-analysis` `traffic-replay-and-editing` `tls-ssh-auditing` `ssh-fleet-inventory-audit`

### WordPress & CMS (8)
`hunt-wordpress` `wp-plugin-cve-hunt` `wp-plugin-rest-auth-bypass` `wp-plugin-automation` `wp-mass-recon` `wordpress-full-compromise` `wordpress-cors-xmlrpc-rce-chain` `wordpress-plugin-hunt`

### Web vulns clássicas (16)
`command-injection` `sql-injection` `nosql-injection` `ssrf` `ssti` `xxe` `csrf` `crlf-injection` `cors-misconfig` `clickjacking` `cache-attack` `cache-poisoning-and-host-header` `file-upload-attack` `websocket-attacks` `xss-and-front-end-attacks` `business-logic-flaws` + `api-security` `cors-chain-automation` `cors-credential-wordpress` `s3-minio-content-type-xss` `xmlrpc-exploitation` `unauth-api-flow-hijack` `phpinfo-to-rce` `flask-werkzeug-attack` `llm-prompt-injection`

### Metodologia & Intel (20)
`bb-methodology` `red-team-operations` `redteam-mindset` `web-enumeration` `supply-chain-attack-recon` `bug-bounty` `report-writing` `pentest-reporting` `triage-validation` `cvss-scoring` `security-arsenal` `wstg-web-pentest` `pentesting-workflow` `pentest-playbook` `full-pentest` `network-pentest` `cve-nvd-official` `vulnerability-aggregators` `vulnerability-reproduction` `vuln-reproduction-and-poc` `zero-day-and-wild-exploitation` `vendor-security-advisories` `source-leak-and-version-control` `attack-patterns-reference` `pentest-enterprise-identity` `pentest-web-api-auth` `pentest-mobile` `pentest-toolchain` `pentesting-distributions` `bb-local-toolkit` `ctf-platforms` `web-vulnerability-labs` `web-vulnerability-scanners` `deep-invade` `forum-webshell-extraction` `web3-audit` `meme-coin-audit` `finance-movement`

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
