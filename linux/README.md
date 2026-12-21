# BraveDebloater para Linux (versão nativa)

Versão em Bash puro, **sem PowerShell**. Usa o mesmo `config/policies.json`
do projeto e escreve as políticas oficiais do Brave em
`/etc/brave/policies/managed/BraveDebloater.json` (vale para todos os
usuários da máquina; pede `sudo` só na hora de gravar esse arquivo).

## Uso rápido

```bash
# dentro do repositório clonado:
./linux/brave-debloater-linux.sh
```

Ou baixe só o script (o manifesto de políticas vai embutido nele):

```bash
curl -fsSL https://raw.githubusercontent.com/LucianoSKz/BraveDebloater/linux-native/linux/brave-debloater-linux.sh -o brave-debloater-linux.sh
chmod +x brave-debloater-linux.sh
./brave-debloater-linux.sh
```

Requisito: `bash` e `python3` (presente em praticamente toda distro).

## A lista interativa

Abre mostrando o estado atual: o que já está aplicado aparece como `ATIVO`.

| Tecla | Ação |
| --- | --- |
| `↑` `↓` ou `j`/`k` | navegar |
| `Espaço` | marcar (remover/desativar) ou desmarcar (restaurar) |
| `a` | marcar tudo para remover |
| `n` | desmarcar tudo (restaurar tudo) |
| `s` / `h` / `e` | presets Standard / High / Extreme |
| `/` | buscar por texto (ex.: `vpn`) |
| `Esc` | limpa a busca |
| `Enter` | revisa a lista de mudanças (nada foi gravado ainda) |
| `q` | sai sem alterar nada |

Na revisão: `Enter` aplica (com backup antes; pede `sudo` se o alvo for
`/etc/...`), `v` volta para a lista, qualquer outra tecla cancela.

No fim das linhas há dois extras: **travar Shields** (`--lock-shields`) e
**preferências de perfil** (`--profile-prefs`, exige o Brave fechado).

## Restaurar

- Desmarque o recurso na lista e confirme: a política sai do arquivo e o
  Brave volta ao padrão.
- Desmarque tudo (`n`) para restaurar todos os recursos de uma vez.
- Undo de uma aplicação inteira, a partir do backup:

```bash
./linux/brave-debloater-linux.sh --undo-backup latest          # prévia
./linux/brave-debloater-linux.sh --undo-backup latest --apply  # restaura
```

Os backups ficam em `~/.local/share/brave-debloater/backups/<data-hora>/`
com o JSON anterior (ou a marca `ABSENT` se o arquivo não existia), as
preferências de perfil e um `meta.json`. Veja com `--list-backups`.

## Sem abrir a tela (scripts/CLI)

Sem `--apply`, tudo é prévia (dry-run), igual à versão PowerShell:

```bash
./linux/brave-debloater-linux.sh --preset Standard              # prévia
./linux/brave-debloater-linux.sh --preset Standard --apply      # aplica
./linux/brave-debloater-linux.sh --only Rewards,Wallet,LeoAI --apply
./linux/brave-debloater-linux.sh --exclude News,LeoAI --preset High --apply
./linux/brave-debloater-linux.sh --restore-all --apply          # restaura tudo
./linux/brave-debloater-linux.sh --doctor                       # status atual
./linux/brave-debloater-linux.sh --list-features                # lista e estados
./linux/brave-debloater-linux.sh --export ./brave-policies.json --preset Standard
./linux/brave-debloater-linux.sh --dns secure --dns-templates https://dns.quad9.net/dns-query --apply
./linux/brave-debloater-linux.sh --lock-shields --profile-prefs --preset High --apply
```

Outras opções: `--policy-path`, `--backup-dir`, `--profile-root`,
`--no-backup`, `--help`.

## Notas

- Depois de aplicar, reinicie o Brave e confira em `brave://policy`.
- Chaves de política que você colocou manualmente no
  `BraveDebloater.json` e que não estão no manifesto são preservadas.
- Políticas que desligam atualizações do Brave ou enfraquecem o Shields
  são recusadas (mesma blocklist do `config/policies.json`).
- Se o terminal não for interativo (pipe/script), use os modos CLI acima;
  `--interactive` sem TTY abre um menu numerado simples.
