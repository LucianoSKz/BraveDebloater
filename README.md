# BraveDebloater — Linux

[![CI](https://img.shields.io/github/actions/workflow/status/LucianoSKz/BraveDebloater/ci.yml?branch=main&style=flat-square&logo=githubactions&logoColor=white&label=CI)](https://github.com/LucianoSKz/BraveDebloater/actions/workflows/ci.yml)
[![License](https://img.shields.io/github/license/LucianoSKz/BraveDebloater?style=flat-square&label=license)](LICENSE)
![Linux](https://img.shields.io/badge/Linux-nativo-FCC624?style=flat-square&logo=linux&logoColor=black)
![Bash](https://img.shields.io/badge/Bash-script%20%C3%BAnico-4EAA25?style=flat-square&logo=gnubash&logoColor=white)

Fork de [osfv/BraveDebloater](https://github.com/osfv/BraveDebloater) com uma **versão Linux nativa, em um único script Bash interativo** — sem PowerShell, sem instalar nada no Brave.

Ele marca o que você quer **remover** (Rewards, Wallet, VPN, Leo AI, News, telemetria…) e o que quer **restaurar**, aplica as políticas oficiais do Brave em `/etc/brave/policies/managed/BraveDebloater.json`, e desfaz tudo com um comando quando você mudar de ideia.

- **Prévia antes de gravar.** Nada muda até você confirmar na revisão.
- **Backup automático.** Cada aplicação salva o estado anterior; restauração em 1 comando.
- **Nada escondido.** Todas as políticas aparecem em `brave://policy`.

## Começo rápido

Baixe o script único (o manifesto de políticas vai embutido nele — funciona até copiado sozinho pra outra pasta):

```bash
curl -fsSL https://raw.githubusercontent.com/LucianoSKz/BraveDebloater/main/brave-debloater-linux.sh -o brave-debloater-linux.sh
chmod +x brave-debloater-linux.sh
./brave-debloater-linux.sh
```

Ou clone o repositório e rode da raiz:

```bash
git clone https://github.com/LucianoSKz/BraveDebloater.git
cd BraveDebloater
./brave-debloater-linux.sh
```

Requisitos: Linux com `bash` e `python3` (presente em praticamente toda distro) e o Brave instalado. O `sudo` só é pedido na hora de gravar em `/etc/brave/policies/managed/`.

## A lista interativa

Sem argumentos, num terminal, ele abre mostrando o estado atual de cada recurso (`ATIVO` = já aplicado):

| Tecla | Ação |
| --- | --- |
| `↑` `↓` navegar · `←` `→` ±10 linhas · `PgUp`/`PgDn` página · `Home`/`End` início/fim | (as teclas `j`/`k` também navegam) |
| `Espaço` | marcar para **remover** / desmarcar para **restaurar** |
| `a` | marcar tudo para remover |
| `n` | desmarcar tudo (restaurar tudo) |
| `s` / `h` / `e` | presets Standard / High / Extreme |
| `/` | buscar por texto (ex.: `vpn`) |
| `Esc` | limpa a busca |
| `Enter` | revisa a lista de mudanças — **nada foi gravado ainda** |
| `q` | sai sem alterar nada |

Na revisão: `Enter` aplica (com backup antes), `v` volta pra lista, qualquer outra tecla cancela. No fim da lista há dois extras: **travar o Shields** no baseline estrito e **preferências de perfil** (fundos da nova aba etc.; exige o Brave fechado).

Desmarcar um recurso remove as políticas dele do arquivo — o Brave volta ao padrão na próxima abertura, sem reinstalar nada.

## Uso por linha de comando

Sem `--apply`, tudo é prévia (dry-run), igual à versão original:

```bash
./brave-debloater-linux.sh --preset Standard                   # prévia do preset
./brave-debloater-linux.sh --preset Standard --apply           # aplica (pede sudo p/ /etc)
./brave-debloater-linux.sh --only Rewards,Wallet,LeoAI --apply # só estes recursos
./brave-debloater-linux.sh --preset High --exclude News --apply
./brave-debloater-linux.sh --restore-all --apply               # restaura tudo
./brave-debloater-linux.sh --doctor                            # status atual, somente leitura
./brave-debloater-linux.sh --list-features                     # lista recursos e estados
./brave-debloater-linux.sh --export brave-policies.json --preset Standard
./brave-debloater-linux.sh --dns secure --dns-templates https://dns.quad9.net/dns-query --apply
./brave-debloater-linux.sh --lock-shields --profile-prefs --preset High --apply
```

Depois de aplicar, reinicie o Brave e abra `brave://policy` para conferir. Outras opções (`--policy-path`, `--backup-dir`, `--profile-root`, `--no-backup`): `./brave-debloater-linux.sh --help`.

## O que ele remove

| Preset | O que desliga |
| --- | --- |
| `Standard` | Extras do Brave: Rewards, Wallet, VPN, Leo AI, News, Talk, Playlist, Email Aliases, Speedreader, prompts do Wayback; telemetria do Brave (P3A, stats ping, Web Discovery). |
| `High` | Tudo do `Standard`, mantendo as proteções de privacidade ligadas (De-AMP, debouncing, Global Privacy Control…) e desligando métricas do Chromium, sugestões de busca remotas, previsão de rede e corretor remoto. |
| `Extreme` | Tudo do `High`, mais UI: modo em segundo plano, promoções, Browser Labs, recomendações de mídia, cards da nova aba, lista de compras, gerador de QR, consultas de pagamento, autofill, prompts de tradução e painel lateral do Google. |

Extras opcionais: `--lock-shields` trava os padrões do Shields (bloqueio de ads, anti-fingerprinting, upgrade HTTPS, referrers estritos) e `--profile-prefs` esconde fundos patrocinados/ícones nas preferências de cada perfil (**exige o Brave fechado**).

## Restaurar e desfazer

Três formas, da mais cirúrgica pra mais ampla:

1. **Por recurso:** desmarque na lista interativa e confirme — só aquele recurso volta ao padrão.
2. **Tudo:** `./brave-debloater-linux.sh --restore-all --apply` remove as políticas do BraveDebloater.
3. **Por backup:** cada aplicação salva uma cópia em `~/.local/share/brave-debloater/backups/<data-hora>/`. Para voltar ao estado anterior a uma aplicação:

```bash
./brave-debloater-linux.sh --undo-backup latest          # prévia
./brave-debloater-linux.sh --undo-backup latest --apply  # restaura
./brave-debloater-linux.sh --list-backups                # vê os backups salvos
```

## O que ele não faz

- Não desliga as atualizações do Brave (essas políticas estão na blocklist e o script se recusa a escrevê-las).
- Não enfraquece o Shields nem o Safe Browsing — o `--lock-shields` só aperta os padrões.
- Não altera hosts, não remove extensões, não faz patch em binário nenhum. Só políticas oficiais, visíveis em `brave://policy`.
- Não grava nada sem a sua confirmação: fora da tela interativa, `--apply` é obrigatório.

## Estrutura deste fork

- **`brave-debloater-linux.sh`** — o script Linux único e interativo (é este fork).
- O restante do repositório é a ferramenta PowerShell original do upstream, mantida intacta (`Invoke-BraveDebloat.ps1`, `src/`, `scripts/`, `tests/`). Guia dela: [docs/usage.md](docs/usage.md).
- O script Linux lê o mesmo `config/policies.json` do projeto quando roda dentro do clone; copiado sozinho, usa a cópia embutida nele.

## Origem e licença

Fork de [osfv/BraveDebloater](https://github.com/osfv/BraveDebloater) — o trabalho original (PowerShell, manifesto de políticas, testes) é do upstream; este fork adiciona a versão nativa para Linux. Sem afiliação com a Brave Software.

Nomes e valores de políticas vêm da documentação oficial de Group Policy do Brave ([support.brave.app](https://support.brave.app/hc/en-us/articles/360039248271-Group-Policy) e os [templates oficiais](https://brave-browser-downloads.s3.brave.com/latest/policy_templates.zip), validados contra o template `160.1.104.10`).

Licença [MIT](LICENSE), igual ao upstream.
