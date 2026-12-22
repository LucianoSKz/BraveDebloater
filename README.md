# BraveDebloater — Linux

[![CI](https://img.shields.io/github/actions/workflow/status/LucianoSKz/BraveDebloater/ci.yml?branch=main&style=flat-square&logo=githubactions&logoColor=white&label=CI)](https://github.com/LucianoSKz/BraveDebloater/actions/workflows/ci.yml)
[![License](https://img.shields.io/github/license/LucianoSKz/BraveDebloater?style=flat-square&label=license)](LICENSE)

Fork de [osfv/BraveDebloater](https://github.com/osfv/BraveDebloater) com uma **versão Linux nativa, em um único script Bash interativo** — sem PowerShell. Ele marca o que remover (Rewards, Wallet, VPN, Leo AI, telemetria…) e o que restaurar, e aplica políticas oficiais do Brave em `/etc/brave/policies/managed/BraveDebloater.json`.

- **Prévia antes de gravar** — nada muda até você confirmar.
- **Backup automático** a cada aplicação; restauração em 1 comando.
- **Nada escondido** — tudo aparece em `brave://policy`.

## Começo rápido

```bash
curl -fsSL https://raw.githubusercontent.com/LucianoSKz/BraveDebloater/main/brave-debloater-linux.sh -o brave-debloater-linux.sh
chmod +x brave-debloater-linux.sh
./brave-debloater-linux.sh
```

Requisitos: Linux com `bash`, `python3` e o Brave. O `sudo` só é pedido ao gravar em `/etc`. O script é standalone (manifesto embutido).

## A lista interativa

Sem argumentos, ele abre mostrando o estado de cada recurso (`ATIVO` = já aplicado):

| Tecla | Ação |
| --- | --- |
| `↑` `↓` · `←` `→` ±10 · `PgUp`/`PgDn` · `Home`/`End` | navegar (`j`/`k` também) |
| `Espaço` | marcar para **remover** / desmarcar para **restaurar** |
| `a` / `n` | marcar tudo / desmarcar tudo |
| `s` / `h` / `e` | presets Standard / High / Extreme |
| `/` · `Esc` | buscar (ex.: `vpn`) · limpa a busca |
| `Enter` | revisa as mudanças — nada gravado ainda |
| `q` | sai sem alterar nada |

Na revisão: `Enter` aplica (com backup), `v` volta, outra tecla cancela. Últimas linhas: **travar Shields** e **preferências de perfil** (exige Brave fechado).

## Uso por linha de comando

Sem `--apply`, tudo é prévia:

```bash
./brave-debloater-linux.sh --preset Standard --apply            # aplica o preset
./brave-debloater-linux.sh --only Rewards,Wallet,LeoAI --apply  # só estes recursos
./brave-debloater-linux.sh --restore-all --apply                # restaura tudo
./brave-debloater-linux.sh --doctor                             # status atual (leitura)
```

Reinicie o Brave após aplicar e confira em `brave://policy`. Restante (`--exclude`, `--dns`, `--export`, `--lock-shields`, `--profile-prefs`, caminhos...): `--help`.

## O que ele remove

| Preset | O que desliga |
| --- | --- |
| `Standard` | Rewards, Wallet, VPN, Leo AI, News, Talk, Playlist, Speedreader, Wayback e a telemetria do Brave. |
| `High` | `Standard` + métricas do Chromium, sugestões de busca remotas, previsão de rede e corretor remoto — mantendo as proteções de privacidade. |
| `Extreme` | `High` + modo em segundo plano, promoções, Browser Labs, cards da nova aba, autofill, tradução e afins. |

## Restaurar e desfazer

- **Por recurso:** desmarque na lista interativa e confirme.
- **Tudo:** `--restore-all --apply`.
- **Por backup** (`~/.local/share/brave-debloater/backups/`):

```bash
./brave-debloater-linux.sh --undo-backup latest          # prévia
./brave-debloater-linux.sh --undo-backup latest --apply  # restaura
```

## O que ele não faz

- Não desliga atualizações do Brave nem enfraquece Shields/Safe Browsing (políticas bloqueadas; `--lock-shields` só aperta os padrões).
- Não altera hosts, extensões ou binários — só políticas oficiais, visíveis em `brave://policy`.
- Não grava nada sem confirmação: fora da tela interativa, `--apply` é obrigatório.

## Origem e licença

Fork de [osfv/BraveDebloater](https://github.com/osfv/BraveDebloater) (template de políticas `160.1.104.10`); o restante do repo é a ferramenta PowerShell original ([guia](docs/usage.md)). Sem afiliação com a Brave Software. Licença [MIT](LICENSE).
