#!/usr/bin/env bash
# BraveDebloater para Linux (versão nativa, sem PowerShell).
# Mesmo config/policies.json do projeto: políticas oficiais do Brave em
# /etc/brave/policies/managed/BraveDebloater.json, com backup e restauração.
set -uo pipefail

VERSION="1.0.0"
# Substituído na build: gzip+base64 de config/policies.json, usado quando o
# script é copiado sozinho, sem o repositório ao lado.
EMBEDDED_MANIFEST_B64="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"

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || pwd)"
TARGET_FILE="/etc/brave/policies/managed/BraveDebloater.json"
BACKUP_DIR=""
LOCK_SHIELDS=0
PROFILE_PREFS=0
PROFILE_ROOT=""
DNS_MODE=""          # vazio = não gerenciar; senão off|automatic|secure|unmanaged
DNS_TEMPLATES=""
APPLY=0
NO_BACKUP=0
EXPORT_PATH=""
PRESET=""
ONLY_CSV=""
EXCLUDE_CSV=""
RESTORE_ALL=0
LIST_ONLY=0
DOCTOR=0
LIST_BACKUPS=0
UNDO_BACKUP=""
MANIFEST_FILE=""

# Estado da UI interativa
declare -a FEAT_ID=() FEAT_LABEL=() FEAT_REASON=() FEAT_POLICIES=() FEAT_STATE=()
declare -a SELECTED=() VISIBLE=()
CURSOR=0 OFFSET=0 FILTER="" PAGE_ROWS=10 KEY_KIND="char" KEY_CHAR=""
SHIELDS_SEL=0 PREFS_SEL=0

die() { printf 'Erro: %s\n' "$*" >&2; exit 1; }
warn() { printf 'Aviso: %s\n' "$*" >&2; }

# ---------- caminho do usuário (inclusive sob sudo) ----------
real_home() {
  if [ "$(id -u)" -eq 0 ] && [ -n "${SUDO_USER:-}" ] && [ "$SUDO_USER" != "root" ]; then
    getent passwd "$SUDO_USER" 2>/dev/null | cut -d: -f6
  else
    printf '%s' "${HOME:-}"
  fi
}

resolve_defaults() {
  if [ -z "$BACKUP_DIR" ]; then
    local h; h="$(real_home)"
    BACKUP_DIR="${h:-$SCRIPT_DIR}/.local/share/brave-debloater/backups"
    [ -n "${h:-}" ] || BACKUP_DIR="$SCRIPT_DIR/backups"
  fi
  if [ -z "$PROFILE_ROOT" ]; then
    local cfg="${XDG_CONFIG_HOME:-}"
    case "$cfg" in /*) ;; *) cfg="$(real_home)/.config";; esac
    PROFILE_ROOT="$cfg/BraveSoftware/Brave-Browser"
  fi
}

find_manifest() {
  local c
  for c in \
    "${BD_MANIFEST:-}" \
    "$SCRIPT_DIR/../config/policies.json" \
    "$SCRIPT_DIR/config/policies.json" \
    "$(pwd)/config/policies.json"; do
    [ -n "$c" ] && [ -f "$c" ] && { MANIFEST_FILE="$c"; return 0; }
  done
  MANIFEST_FILE=""
}

# ---------- helper Python (JSON + regras do manifesto) ----------
# Uso: pyhelper <modo> [args...]  (manifesto via $BD_MANIFEST ou embutido)
pyhelper() {
  BD_MANIFEST="$MANIFEST_FILE" python3 - "$EMBEDDED_MANIFEST_B64" "$@" <<'PYEOF'
import sys, os, re, json, gzip, base64
from urllib.parse import urlparse

def load_manifest():
    path = os.environ.get("BD_MANIFEST") or ""
    if path and os.path.isfile(path):
        with open(path, encoding="utf-8") as f:
            return json.load(f)
    blob = sys.argv[1]
    if blob and not blob.startswith("__"):
        data = gzip.decompress(base64.b64decode(blob))
        return json.loads(data.decode("utf-8"))
    sys.stderr.write("Manifesto não encontrado: rode dentro do repositório BraveDebloater ou copie o script completo.\n")
    sys.exit(2)

M = load_manifest()
FEATURES = M["features"]
POLICIES = M["policies"]
PRESETS = M["presets"]
FEAT_BY_ID = {f["id"]: f for f in FEATURES}

def expand_preset(name, seen=None):
    seen = set() if seen is None else seen
    if name in seen: return []
    seen.add(name)
    out = []
    for item in PRESETS.get(name, []):
        if item.startswith("@"):
            out += expand_preset(item[1:], seen)
        else:
            out.append(item)
    return out

def preset_feature_ids(name):
    pols = set(expand_preset(name))
    ids = []
    for f in FEATURES:
        fp = f.get("policies") or []
        if fp and all(p in pols for p in fp):
            ids.append(f["id"])
        elif not fp and name in (f.get("defaultPresets") or []):
            ids.append(f["id"])
    return ids

def managed_policies():
    names = set()
    for f in FEATURES: names.update(f.get("policies") or [])
    names.update(POLICIES.keys())  # inclui ShieldBaseline e DNS
    return names

def load_current(path):
    if not path or not os.path.isfile(path): return {}
    with open(path, encoding="utf-8") as fh:
        data = json.load(fh)
    if not isinstance(data, dict):
        sys.stderr.write(f"JSON inválido em {path}: raiz não é um objeto.\n"); sys.exit(2)
    return data

def check_safety(names):
    safety = M.get("safety", {})
    blocked = set(safety.get("blockedPolicyNames") or [])
    patterns = safety.get("blockedNamePatterns") or []
    for n in names:
        if n in blocked:
            sys.stderr.write(f"Política bloqueada por segurança: {n}\n"); sys.exit(3)
        for pat in patterns:
            if re.search(pat, n):
                sys.stderr.write(f"Política bloqueada por segurança (padrão {pat}): {n}\n"); sys.exit(3)

def desired_policies(selected_ids, lock_shields, dns_mode, dns_templates):
    desired = {}
    for fid in selected_ids:
        f = FEAT_BY_ID.get(fid)
        if not f: sys.stderr.write(f"Recurso desconhecido: {fid}\n"); sys.exit(3)
        for p in (f.get("policies") or []):
            if p not in POLICIES: sys.stderr.write(f"Política fora do manifesto: {p}\n"); sys.exit(3)
            desired[p] = POLICIES[p]["value"]
    if lock_shields:
        for p in expand_preset("ShieldBaseline"):
            desired[p] = POLICIES[p]["value"]
    remove = set()
    if dns_mode:
        ctl = M.get("dnsControl", {})
        mp, tp = ctl.get("modePolicy"), ctl.get("templatesPolicy")
        if dns_mode == "unmanaged":
            remove.update([mp, tp])
        else:
            modes = {str(k).lower(): v for k, v in (ctl.get("modes") or {}).items()}
            if dns_mode not in modes:
                sys.stderr.write(f"Modo DNS inválido: {dns_mode} (use off, automatic, secure ou unmanaged)\n"); sys.exit(3)
            templates = [t for t in re.split(r"\s+", dns_templates.strip()) if t] if dns_templates else []
            if dns_mode == "secure" and not templates:
                sys.stderr.write("DNS secure exige --dns-templates com ao menos uma URL https://\n"); sys.exit(3)
            for t in templates:
                u = urlparse(t)
                if u.scheme != "https" or not u.netloc:
                    sys.stderr.write(f"Template DNS inválido (esperado URL https:// com host): {t}\n"); sys.exit(3)
            desired[mp] = modes[dns_mode]
            if templates: desired[tp] = " ".join(templates)
            else: remove.add(tp)
    check_safety(list(desired.keys()))
    return desired, remove

def feature_state(f, current):
    pols = f.get("policies") or []
    if not pols: return "PREFS"
    present = [p for p in pols if p in current]
    if not present: return "AUSENTE"
    ok = all(current.get(p) == POLICIES[p]["value"] for p in pols)
    if ok and len(present) == len(pols): return "ATIVO"
    if all(current.get(p) == POLICIES[p]["value"] for p in present) and len(present) < len(pols): return "PARCIAL"
    return "DIVERGENTE"

def main():
    mode = sys.argv[2]
    if mode == "features":
        for f in FEATURES:
            print("\t".join([f["id"], f.get("label",""), f.get("reason",""), ",".join(f.get("policies") or [])]))
    elif mode == "version":
        print(M.get("policyTemplateVersion","?"))
    elif mode == "preset-ids":
        print(",".join(preset_feature_ids(sys.argv[3])))
    elif mode == "current-selected":
        cur = load_current(sys.argv[3])
        ids = [f["id"] for f in FEATURES if feature_state(f, cur) == "ATIVO"]
        print(",".join(ids))
    elif mode == "state":
        cur = load_current(sys.argv[3])
        for f in FEATURES: print(f"{f['id']}\t{feature_state(f, cur)}")
    elif mode == "shields-applied":
        cur = load_current(sys.argv[3])
        names = expand_preset("ShieldBaseline")
        print("1" if names and all(cur.get(p) == POLICIES[p]["value"] for p in names) else "0")
    elif mode == "doctor":
        cur = load_current(sys.argv[3])
        for f in FEATURES:
            pols = f.get("policies") or []
            vals = ",".join(f"{p}={json.dumps(current_v) if False else json.dumps(cur.get(p))}" for p in pols) if pols else "-"
            print(f"{feature_state(f, cur)}\t{f['id']}\t{f.get('label','')}\t{vals}")
    elif mode == "plan":
        # plan CURRENT OUTFILE SELECTED_CSV LOCK DNS_MODE DNS_TEMPLATES
        current_path, out_path = sys.argv[3], sys.argv[4]
        selected = [s for s in sys.argv[5].split(",") if s]
        lock = sys.argv[6] == "1"
        dns_mode, dns_templates = sys.argv[7], sys.argv[8]
        current = load_current(current_path)
        desired, dns_remove = desired_policies(selected, lock, dns_mode, dns_templates)
        managed = managed_policies()
        deprecated = set(M.get("deprecatedPolicies") or [])
        merged = {}
        for k, v in current.items():
            if k not in managed and k not in deprecated:
                merged[k] = v
        for k, v in desired.items(): merged[k] = v
        for p in sorted(desired):
            old = current.get(p, None)
            tag = "KEEP" if p in current and old == desired[p] else "SET"
            print(f"{tag}\t{p}\t{json.dumps(old) if p in current else '-'}\t{json.dumps(desired[p])}")
        for p in sorted((set(current) & (managed | deprecated | dns_remove)) - set(desired)):
            print(f"REMOVE\t{p}\t{json.dumps(current[p])}\t-")
        with open(out_path, "w", encoding="utf-8") as fh:
            json.dump(merged, fh, indent=2, sort_keys=True, ensure_ascii=False)
            fh.write("\n")
    elif mode == "export":
        # export OUTFILE SELECTED_CSV LOCK DNS_MODE DNS_TEMPLATES
        out_path = sys.argv[3]
        selected = [s for s in sys.argv[4].split(",") if s]
        desired, _ = desired_policies(selected, sys.argv[5]=="1", sys.argv[6], sys.argv[7])
        if not desired:
            sys.stderr.write("Nada selecionado para exportar.\n"); sys.exit(3)
        with open(out_path, "w", encoding="utf-8") as fh:
            json.dump(desired, fh, indent=2, sort_keys=True, ensure_ascii=False); fh.write("\n")
        for p in sorted(desired): print(f"SET\t{p}\t-\t{json.dumps(desired[p])}")
    elif mode == "list-prefs":
        root = sys.argv[3]
        import glob
        for p in sorted(glob.glob(os.path.join(root, "*", "Preferences"))):
            if os.path.isfile(p): print(p)
    elif mode == "patch-prefs":
        # patch-prefs ROOT SELECTED_CSV [dry]
        root, selected, dry = sys.argv[3], [s for s in sys.argv[4].split(",") if s], (len(sys.argv)>5 and sys.argv[5]=="dry")
        patches = [p for p in M.get("profilePreferencePatches") or [] if p["feature"] in selected]
        import glob
        for path in sorted(glob.glob(os.path.join(root, "*", "Preferences"))):
            if not os.path.isfile(path): continue
            with open(path, encoding="utf-8") as fh: data = json.load(fh)
            changed = False
            for patch in patches:
                keys = patch["path"].split(".")
                node, ok = data, True
                for k in keys[:-1]:
                    if not isinstance(node, dict): ok = False; break
                    if k not in node:
                        if patch.get("createMissing"): node[k] = {}
                        else: ok = False; break
                    node = node[k]
                if not ok or not isinstance(node, dict): continue
                last = keys[-1]
                if last in node or patch.get("createMissing"):
                    if node.get(last) != patch["value"]:
                        node[last] = patch["value"]; changed = True
            if changed:
                print(path)
                if not dry:
                    tmp = path + ".bd-tmp"
                    with open(tmp, "w", encoding="utf-8") as fh:
                        json.dump(data, fh, ensure_ascii=False); fh.write("\n")
                    os.replace(tmp, path)
    else:
        sys.stderr.write(f"Modo interno desconhecido: {mode}\n"); sys.exit(2)

main()
PYEOF
}

# ---------- seleção ----------
selected_csv_from_cli() {
  # usa preset/only/exclude do CLI; imprime CSV de ids (pode ser vazio)
  local ids=""
  if [ -n "$ONLY_CSV" ]; then
    ids="$ONLY_CSV"
  elif [ -n "$PRESET" ]; then
    ids="$(pyhelper preset-ids "$PRESET")" || die "preset inválido: $PRESET"
  elif [ "$RESTORE_ALL" -eq 1 ]; then
    ids=""
  else
    ids="$(pyhelper preset-ids Extreme)" || die "falha ao resolver preset padrão"
  fi
  if [ -n "$EXCLUDE_CSV" ] && [ -n "$ids" ]; then
    local out="" id ex keep
    local IFS=,
    for id in $ids; do
      keep=1
      for ex in $EXCLUDE_CSV; do [ "$id" = "$ex" ] && keep=0; done
      [ "$keep" -eq 1 ] && out="${out:+$out,}$id"
    done
    unset IFS; ids="$out"
  fi
  printf '%s' "$ids"
}

validate_feature_ids() {
  # $1 = csv ; falha se algum id não existe
  local csv="$1" id known
  [ -z "$csv" ] && return 0
  local known_ids=" $(printf '%s ' "${FEAT_ID[@]}")"
  local IFS=,
  for id in $csv; do
    case "$known_ids" in *" $id "*) ;; *) die "recurso desconhecido: $id (use --list-features)";; esac
  done
  unset IFS
}

load_features() {
  local line id label reason pols state cur_state=""
  local states_file; states_file="$(mktemp)"
  pyhelper state "$TARGET_FILE" > "$states_file" 2>/dev/null || : > "$states_file"
  while IFS=$'\t' read -r id label reason pols; do
    FEAT_ID+=("$id"); FEAT_LABEL+=("$label"); FEAT_REASON+=("$reason"); FEAT_POLICIES+=("$pols")
    cur_state="$(awk -F '\t' -v i="$id" '$1==i{print $2}' "$states_file")"
    FEAT_STATE+=("${cur_state:-AUSENTE}")
  done < <(pyhelper features) || die "falha ao ler o manifesto de políticas"
  rm -f "$states_file"
  [ "${#FEAT_ID[@]}" -gt 0 ] || die "nenhum recurso encontrado no manifesto"
}

# ---------- backup / escrita ----------
backup_stamp() { date +%Y%m%d-%H%M%S; }

sudo_maybe() { # explica e falha claro se precisar de sudo e não houver
  if [ "$(id -u)" -ne 0 ] && ! command -v sudo >/dev/null 2>&1; then
    die "preciso de root para escrever em $TARGET_FILE e sudo não está instalado. Rode como root."
  fi
}

write_target() { # $1 = arquivo novo JSON (ou vazio = remover destino)
  local src="$1" dir; dir="$(dirname -- "$TARGET_FILE")"
  if [ -n "$src" ] && [ ! -s "$src" ]; then die "arquivo temporário vazio ao escrever"; fi
  if [ "$(id -u)" -eq 0 ] || { [ -d "$dir" ] && [ -w "$dir" ]; } || [ -w "$TARGET_FILE" ]; then
    mkdir -p -- "$dir" 2>/dev/null || sudo install -d -m 0755 "$dir"
    if [ -z "$src" ]; then rm -f -- "$TARGET_FILE"; else install -m 0644 -- "$src" "$TARGET_FILE"; fi
  else
    sudo_maybe
    echo "   (sudo será pedido para escrever em $TARGET_FILE)"
    sudo install -d -m 0755 "$dir"
    if [ -z "$src" ]; then sudo rm -f -- "$TARGET_FILE"; else sudo install -m 0644 -- "$src" "$TARGET_FILE"; fi
  fi
}

make_backup() { # $1 = csv selecionado ; imprime dir do backup
  local sel="$1" bdir="$BACKUP_DIR/$(backup_stamp)"
  mkdir -p -- "$bdir/profiles" || die "não consegui criar backup em $bdir"
  if [ -f "$TARGET_FILE" ]; then
    cp -- "$TARGET_FILE" "$bdir/BraveDebloater.json" 2>/dev/null \
      || sudo cp -- "$TARGET_FILE" "$bdir/BraveDebloater.json" \
      || die "não consegui ler $TARGET_FILE para backup"
  else
    : > "$bdir/ABSENT"
  fi
  # prefs de perfil (cópias, para --undo-backup restaurar)
  if [ "$PROFILE_PREFS" -eq 1 ]; then
    local pf
    pyhelper list-prefs "$PROFILE_ROOT" | while IFS= read -r pf; do
      [ -n "$pf" ] && cp -- "$pf" "$bdir/profiles/$(basename -- "$(dirname -- "$pf")")-Preferences" 2>/dev/null
    done
    pyhelper list-prefs "$PROFILE_ROOT" | while IFS= read -r pf; do
      [ -n "$pf" ] && printf '%s\t%s\n' "$pf" "$bdir/profiles/$(basename -- "$(dirname -- "$pf")")-Preferences" >> "$bdir/profile-map.tsv"
    done
    [ -f "$bdir/profile-map.tsv" ] || : > "$bdir/profile-map.tsv"
  fi
  printf '{"target":"%s","selected":"%s","created":"%s","version":"%s"}\n' \
    "$TARGET_FILE" "$sel" "$(date -Iseconds 2>/dev/null || date)" "$VERSION" > "$bdir/meta.json"
  printf '%s' "$bdir"
}

brave_running() {
  # comm exato (não casa nossa própria linha de comando nem outros processos)
  local p comm
  for p in /proc/[0-9]*/comm; do
    comm="$(cat -- "$p" 2>/dev/null)" || continue
    case "$comm" in brave|brave-browser) return 0;; esac
  done
  return 1
}

apply_plan_file() { # $1 = novo json ; $2 = csv selecionado ; aplica de verdade
  local newjson="$1" sel="$2" bdir=""
  if [ "$PROFILE_PREFS" -eq 1 ] && brave_running; then
    die "Brave está aberto. Feche o Brave antes de mexer nas preferências de perfil (--profile-prefs). Nada foi alterado."
  fi
  if [ "$NO_BACKUP" -eq 0 ]; then
    bdir="$(make_backup "$sel")"
    echo "backup: $bdir"
  fi
  # resultado vazio ({}) = remover o arquivo de políticas
  if python3 -c 'import json,sys; d=json.load(open(sys.argv[1])); sys.exit(0 if not d else 1)' "$newjson" 2>/dev/null; then
    write_target ""
    echo "políticas: arquivo removido (nada selecionado) -> $TARGET_FILE"
  else
    write_target "$newjson"
    echo "políticas: gravado em $TARGET_FILE"
  fi
  if [ "$PROFILE_PREFS" -eq 1 ]; then
    local changed
    changed="$(pyhelper patch-prefs "$PROFILE_ROOT" "$sel")" || die "falha ao ajustar preferências de perfil"
    if [ -n "$changed" ]; then printf 'preferências ajustadas:\n%s\n' "$changed"; else echo "preferências de perfil: nada a mudar"; fi
  fi
  echo "reinicie o Brave e abra brave://policy para conferir."
  [ -n "$bdir" ] && echo "para desfazer: $0 --undo-backup latest --apply"
}

# ---------- plano (preview) ----------
# Gera $TMPPLAN (novo json) e imprime diff amigável. $1 = csv selecionado
TMPPLAN=""
show_plan() {
  local sel="$1" diff; diff="$(mktemp)"
  TMPPLAN="$(mktemp)"
  if ! pyhelper plan "$TARGET_FILE" "$TMPPLAN" "$sel" "$LOCK_SHIELDS" "$DNS_MODE" "$DNS_TEMPLATES" > "$diff" 2>/tmp/bd-plan-err.$$; then
    cat /tmp/bd-plan-err.$$ >&2; rm -f "$diff" "$TMPPLAN" /tmp/bd-plan-err.$$; return 1
  fi
  rm -f /tmp/bd-plan-err.$$
  local set_n=0 keep_n=0 rm_n=0 line tag name old new
  while IFS=$'\t' read -r tag name old new; do
    case "$tag" in
      SET) set_n=$((set_n+1)); printf '  [REMOVER]   %-42s = %s  (atual: %s)\n' "$name" "$new" "$old";;
      KEEP) keep_n=$((keep_n+1)); printf '  [já está]   %-42s = %s\n' "$name" "$new";;
      REMOVE) rm_n=$((rm_n+1)); printf '  [RESTAURAR] %-42s  (remove valor atual: %s)\n' "$name" "$old";;
    esac
  done < "$diff"
  rm -f "$diff"
  printf '\nResumo: %d para remover/ativar, %d já estavam, %d para restaurar.\n' "$set_n" "$keep_n" "$rm_n"
  [ "$LOCK_SHIELDS" -eq 1 ] && echo "Extras: travar Shields (baseline) = sim"
  [ -n "$DNS_MODE" ] && echo "Extras: DNS-over-HTTPS = $DNS_MODE ${DNS_TEMPLATES:+($DNS_TEMPLATES)}"
  [ "$PROFILE_PREFS" -eq 1 ] && echo "Extras: preferências de perfil em $PROFILE_ROOT (Brave precisa estar fechado)"
  return 0
}

# ---------- modos simples ----------
cmd_list_features() {
  load_features
  local i
  for i in "${!FEAT_ID[@]}"; do
    printf '%-24s %-28s [%s] %s\n' "${FEAT_ID[$i]}" "${FEAT_LABEL[$i]}" "${FEAT_STATE[$i]}" "${FEAT_REASON[$i]}"
  done
  echo "Extras: travar Shields = --lock-shields | preferências de perfil = --profile-prefs"
}

cmd_doctor() {
  echo "== BraveDebloater Linux $VERSION =="
  echo "alvo:      $TARGET_FILE $([ -f "$TARGET_FILE" ] && echo '(existe)' || echo '(ainda não existe)')"
  echo "backups:   $BACKUP_DIR"
  command -v brave brave-browser >/dev/null 2>&1 && echo "brave:     encontrado no PATH" || echo "brave:     não encontrado no PATH (ok se você usa Flatpak/outro caminho)"
  echo "manifesto: ${MANIFEST_FILE:-embutido no script} (template ${MODEL_VER:-$(pyhelper version)})"
  echo
  pyhelper doctor "$TARGET_FILE" | while IFS=$'\t' read -r st id label vals; do
    printf '[%-11s] %-24s %-30s %s\n' "$st" "$id" "$label" "$vals"
  done
  echo
  echo "Doctor é somente leitura: nada foi alterado."
}

cmd_list_backups() {
  [ -d "$BACKUP_DIR" ] || { echo "nenhum backup em $BACKUP_DIR"; return 0; }
  local d
  find "$BACKUP_DIR" -mindepth 1 -maxdepth 1 -type d | sort | while IFS= read -r d; do
    printf '%s  %s\n' "$(basename -- "$d")" "$(cat -- "$d/meta.json" 2>/dev/null)"
  done
}

cmd_undo() { # $1 = latest|nome|dir
  local bdir=""
  case "$1" in
    latest) bdir="$(find "$BACKUP_DIR" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | sort | tail -n1)";;
    /*) bdir="$1";;
    *) bdir="$BACKUP_DIR/$1";;
  esac
  [ -n "$bdir" ] && [ -d "$bdir" ] || die "backup não encontrado: $1 (veja --list-backups)"
  echo "backup: $bdir ($(cat -- "$bdir/meta.json" 2>/dev/null))"
  if [ -f "$bdir/ABSENT" ]; then
    echo "[RESTAURAR] remover $TARGET_FILE (não existia antes do backup)"
  else
    echo "[RESTAURAR] restaurar $TARGET_FILE a partir de $bdir/BraveDebloater.json"
    [ -f "$bdir/BraveDebloater.json" ] || die "backup sem BraveDebloater.json nem ABSENT: $bdir"
  fi
  [ -s "$bdir/profile-map.tsv" ] && echo "restaura também as preferências de perfil copiadas no backup"
  if [ "$APPLY" -ne 1 ]; then echo "(dry-run) nada alterado. Para aplicar: --undo-backup $1 --apply"; return 0; fi
  if [ -f "$bdir/ABSENT" ]; then write_target ""; else
    local tmp; tmp="$(mktemp)"; cp -- "$bdir/BraveDebloater.json" "$tmp"; write_target "$tmp"; rm -f "$tmp"
  fi
  if [ -s "$bdir/profile-map.tsv" ]; then
    local dest src
    while IFS=$'\t' read -r dest src; do
      [ -f "$src" ] && { mkdir -p -- "$(dirname -- "$dest")"; cp -- "$src" "$dest"; echo "perfil restaurado: $dest"; }
    done < "$bdir/profile-map.tsv"
  fi
  echo "restauração concluída. Reinicie o Brave."
}

cmd_export() {
  local sel="$1"
  [ -n "$EXPORT_PATH" ] || die "--export precisa de um caminho"
  local canon_target canon_exp
  canon_target="$(python3 -c 'import os,sys; print(os.path.realpath(sys.argv[1]))' "$TARGET_FILE")"
  canon_exp="$(python3 -c 'import os,sys; print(os.path.realpath(sys.argv[1]))' "$EXPORT_PATH")"
  [ "$canon_target" = "$canon_exp" ] && die "não exporte para o próprio arquivo de políticas do Brave: $EXPORT_PATH"
  echo "== exportar para $EXPORT_PATH =="
  pyhelper export "$EXPORT_PATH" "$sel" "$LOCK_SHIELDS" "$DNS_MODE" "$DNS_TEMPLATES" \
    | while IFS=$'\t' read -r tag name old new; do printf '  %-42s = %s\n' "$name" "$new"; done
  echo "exportado. Aplique esse JSON com seu gerenciador de políticas."
}

# ---------- UI interativa ----------
use_color() { [ -t 1 ] && [ -z "${NO_COLOR:-}" ] && [ "${TERM:-dumb}" != "dumb" ]; }
C_RESET="" C_BOLD="" C_DIM="" C_ORANGE="" C_GREEN="" C_RED="" C_CYAN=""
setup_colors() {
  use_color || return 0
  C_RESET=$'\e[0m'; C_BOLD=$'\e[1m'; C_DIM=$'\e[2m'
  C_ORANGE=$'\e[38;5;208m'; C_GREEN=$'\e[32m'; C_RED=$'\e[31m'; C_CYAN=$'\e[36m'
}

# linhas extras depois dos recursos: __LOCK__ e __PREFS__
total_rows() { printf '%s' $(( ${#FEAT_ID[@]} + 2 )); }

row_selected() { # $1 índice (0..n-1 recursos, n=Lock, n+1=Prefs)
  local i="$1"
  if [ "$i" -lt "${#FEAT_ID[@]}" ]; then [ "${SELECTED[$i]:-0}" -eq 1 ];
  elif [ "$i" -eq "${#FEAT_ID[@]}" ]; then [ "$SHIELDS_SEL" -eq 1 ];
  else [ "$PREFS_SEL" -eq 1 ]; fi
}

row_toggle() {
  local i="$1"
  if [ "$i" -lt "${#FEAT_ID[@]}" ]; then
    SELECTED[$i]=$(( 1 - ${SELECTED[$i]:-0} ))
  elif [ "$i" -eq "${#FEAT_ID[@]}" ]; then SHIELDS_SEL=$((1-SHIELDS_SEL));
  else PREFS_SEL=$((1-PREFS_SEL)); fi
}

apply_preset_to_ui() { # $1 = nome do preset
  local ids id i
  ids="$(pyhelper preset-ids "$1")" || return 1
  for i in "${!FEAT_ID[@]}"; do SELECTED[$i]=0; done
  local IFS=,
  for id in $ids; do
    [ -z "$id" ] && continue
    for i in "${!FEAT_ID[@]}"; do [ "${FEAT_ID[$i]}" = "$id" ] && SELECTED[$i]=1; done
  done
  unset IFS
}

compute_visible() {
  VISIBLE=(); local i t="${#FEAT_ID[@]}" needle="" hay=""
  [ -n "$FILTER" ] && needle="$(printf '%s' "$FILTER" | tr '[:upper:]' '[:lower:]')"
  for i in $(seq 0 $((t+1))); do
    if [ -z "$FILTER" ]; then VISIBLE+=("$i"); else
      if [ "$i" -lt "$t" ]; then
        hay="$(printf '%s %s %s' "${FEAT_ID[$i]}" "${FEAT_LABEL[$i]}" "${FEAT_REASON[$i]}" | tr '[:upper:]' '[:lower:]')"
      elif [ "$i" -eq "$t" ]; then hay="shields travar lock-shields";
      else hay="perfil preferences perfil profile-prefs"; fi
      case "$hay" in *"$needle"*) VISIBLE+=("$i");; esac
    fi
  done
  [ "${#VISIBLE[@]}" -gt 0 ] || VISIBLE=(0)
  [ "$CURSOR" -ge "${#VISIBLE[@]}" ] && CURSOR=$(( ${#VISIBLE[@]} - 1 ))
  [ "$CURSOR" -lt 0 ] && CURSOR=0
}

selected_csv_ui() {
  local out="" i
  for i in "${!FEAT_ID[@]}"; do [ "${SELECTED[$i]:-0}" -eq 1 ] && out="${out:+$out,}${FEAT_ID[$i]}"; done
  printf '%s' "$out"
}

term_size() {
  COLS="$(tput cols 2>/dev/null || echo 100)"; LINES="$(tput lines 2>/dev/null || echo 24)"
  [ "$COLS" -lt 40 ] && COLS=40; [ "$LINES" -lt 12 ] && LINES=12
}

render_ui() {
  term_size; compute_visible
  # Lista em uma única coluna, limitada a 120 colunas e sempre curta da borda: evita autowrap.
  local W=$((COLS-1)); [ "$W" -gt 120 ] && W=120; [ "$W" -lt 39 ] && W=39
  # margem pra header (título/alvo/legenda/busca) + rodapé: nenhuma linha renderizada excede a tela
  local page=$(( LINES - 9 )); [ "$page" -lt 3 ] && page=3
  PAGE_ROWS=$page
  if [ "$CURSOR" -lt "$OFFSET" ]; then OFFSET="$CURSOR"; fi
  if [ "$CURSOR" -ge $(( OFFSET + page )) ]; then OFFSET=$(( CURSOR - page + 1 )); fi
  local applied=0 i
  for i in "${!FEAT_ID[@]}"; do [ "${FEAT_STATE[$i]}" = "ATIVO" ] && applied=$((applied+1)); done
  local seln=0; for i in "${!FEAT_ID[@]}"; do [ "${SELECTED[$i]:-0}" -eq 1 ] && seln=$((seln+1)); done
  printf '\033[H\033[2J'
  local title="BraveDebloater Linux $VERSION — marcar para remover, desmarcar para restaurar"
  printf '%s%s%s\r\n' "${C_ORANGE}${C_BOLD}" "${title:0:$W}" "$C_RESET"
  local bk="$BACKUP_DIR"
  if [ -n "${HOME:-}" ]; then case "$bk" in "$HOME"/*) bk="~${bk#$HOME}";; esac; fi
  local info="Alvo: $TARGET_FILE · ativas: $applied/${#FEAT_ID[@]} · backup: $bk"
  printf '%s%s%s\r\n' "$C_DIM" "${info:0:$W}" "$C_RESET"
  local legend="[ ] restaurar/reativar   [x] remover/desativar   ATIVO = já aplicado no Brave"
  printf '%s%s%s\r\n' "$C_DIM" "${legend:0:$W}" "$C_RESET"
  [ -n "$FILTER" ] && printf '%s/buscar: %s%s\r\n' "$C_CYAN" "${FILTER:0:$((W-10))}" "$C_RESET"
  local end=$(( OFFSET + page )); [ "$end" -gt "${#VISIBLE[@]}" ] && end="${#VISIBLE[@]}"
  local vi row cur mark state btxt bcolor label id reason avail labelw badge
  for ((vi=OFFSET; vi<end; vi++)); do
    row="${VISIBLE[$vi]}"; [ "$vi" -eq "$CURSOR" ] && cur=">" || cur=" "
    if row_selected "$row"; then mark="[x]"; else mark="[ ]"; fi
    if [ "$row" -lt "${#FEAT_ID[@]}" ]; then
      state="${FEAT_STATE[$row]}"; label="${FEAT_LABEL[$row]}"; id="${FEAT_ID[$row]}"; reason="${FEAT_REASON[$row]}"
    elif [ "$row" -eq "${#FEAT_ID[@]}" ]; then
      state="EXTRA"; label="Travar Shields (baseline)"; id="--lock-shields"; reason="Adblock, fingerprinting, HTTPS e referrers estritos por política"
    else
      state="EXTRA"; label="Preferências de perfil"; id="--profile-prefs"; reason="Fundos da nova aba e ícones (exige Brave fechado)"
    fi
    case "$state" in
      ATIVO) btxt="ATIVO"; bcolor="$C_GREEN";;
      PARCIAL) btxt="PARCIAL"; bcolor="$C_ORANGE";;
      DIVERGENTE) btxt="DIVERGENTE"; bcolor="$C_RED";;
      PREFS) btxt="PERFIL"; bcolor="$C_DIM";;
      EXTRA) btxt="EXTRA"; bcolor="$C_CYAN";;
      *) btxt="AUSENTE"; bcolor="$C_DIM";;
    esac
    printf -v badge '%s%-10s%s' "$bcolor" "$btxt" "$C_RESET"
    # largura visível fixa: cursor(1)+esp(1)+mark(3)+esp(1)+badge(10)+esp(1) = 17; label até 30; resto é a descrição
    if [ "$W" -ge 71 ]; then labelw=30; avail=$((W-50));
    elif [ "$W" -ge 47 ]; then labelw=$((W-17)); avail=0;
    else labelw=10; avail=0; fi
    [ "$avail" -lt 0 ] && avail=0
    [ "$avail" -gt 0 ] && reason="${reason:0:$avail}" || reason=""
    if [ "$vi" -eq "$CURSOR" ]; then printf '%s%s%s' "$C_BOLD" "$cur" "$C_RESET"; else printf '%s' "$cur"; fi
    printf ' %s %s %-*s' "$mark" "$badge" "$labelw" "${label:0:$labelw}"
    [ -n "$reason" ] && printf ' — %s%s%s' "$C_DIM" "$reason" "$C_RESET"
    printf '\r\n'
  done
  printf '\r\n'
  local foot="Marcados: $seln para remover · desmarcados serão restaurados (Enter revisa)"
  printf '%s%s%s\r\n' "$C_BOLD" "${foot:0:$W}" "$C_RESET"
  local help="Setas navegar · Espaco marcar · <-/-> +-10 · PgUp/PgDn · Enter revisar · q sair · a tudo/nada · s/h/e presets · / buscar"
  printf '%s%s%s\r\n' "$C_DIM" "${help:0:$W}" "$C_RESET"
}
# Lê uma tecla do fd 3 (aberto uma vez em interactive_ui, para nenhum byte
# de sequência de seta se perder entre leituras). Seta KEY_KIND
# (char|up|down|left|right|pageup|pagedown|home|end|esc) e KEY_CHAR.
# Suporta CSI (setas do Konsole/xterm) e SS3 (modo cursor de aplicação).
read_key() {
  KEY_KIND="char"; KEY_CHAR=""
  IFS= read -rsn1 -u 3 KEY_CHAR || { KEY_CHAR="q"; return; }
  [ "$KEY_CHAR" = $'\x1b' ] || return
  local c2="" c3="" c4=""
  IFS= read -rsn1 -t 0.05 -u 3 c2 || { KEY_KIND="esc"; return; }
  case "$c2" in
    '[')
      IFS= read -rsn1 -t 0.05 -u 3 c3 || { KEY_KIND="esc"; return; }
      case "$c3" in
        A) KEY_KIND="up";;
        B) KEY_KIND="down";;
        C) KEY_KIND="right";;
        D) KEY_KIND="left";;
        H) KEY_KIND="home";;
        F) KEY_KIND="end";;
        5|6|1|4)
          IFS= read -rsn1 -t 0.05 -u 3 c4 || { KEY_KIND="esc"; return; }
          if [ "$c4" = '~' ]; then
            case "$c3" in
              5) KEY_KIND="pageup";; 6) KEY_KIND="pagedown";;
              1) KEY_KIND="home";; 4) KEY_KIND="end";;
            esac
          else KEY_KIND="esc"; fi
          ;;
        *) KEY_KIND="esc";;
      esac
      ;;
    'O')
      IFS= read -rsn1 -t 0.05 -u 3 c3 || { KEY_KIND="esc"; return; }
      case "$c3" in
        A) KEY_KIND="up";; B) KEY_KIND="down";;
        C) KEY_KIND="right";; D) KEY_KIND="left";;
        H) KEY_KIND="home";; F) KEY_KIND="end";;
        *) KEY_KIND="esc";;
      esac
      ;;
    *) KEY_KIND="esc";;
  esac
}

nav_key() {
  compute_visible
  local last=$(( ${#VISIBLE[@]} - 1 ))
  case "$1" in
    up) CURSOR=$((CURSOR-1));;
    down) CURSOR=$((CURSOR+1));;
    left) CURSOR=$((CURSOR-10));;
    right) CURSOR=$((CURSOR+10));;
    pageup) CURSOR=$((CURSOR-${PAGE_ROWS:-10}));;
    pagedown) CURSOR=$((CURSOR+${PAGE_ROWS:-10}));;
    home) CURSOR=0; OFFSET=0;;
    end) CURSOR=$last;;
  esac
  [ "$CURSOR" -lt 0 ] && CURSOR=0
  [ "$CURSOR" -gt "$last" ] && CURSOR=$last
}

interactive_ui() {
  load_features
  command -v tput >/dev/null 2>&1 || die "tput não encontrado (ncurses). Instale ncurses ou use os modos --preset/--only."
  local saved_stty; saved_stty="$(stty -g </dev/tty 2>/dev/null || true)"
  # restaura o terminal ao sair, mesmo com Ctrl-C
  trap 'stty "$saved_stty" </dev/tty 2>/dev/null; printf "\033[?25h"; exit 130' INT
  trap 'stty "$saved_stty" </dev/tty 2>/dev/null; printf "\033[?25h"' EXIT
  # sem 'raw': raw desliga OPOST e o \n não volta à coluna 0 (linhas em escada no Konsole)
  stty -echo -icanon -isig </dev/tty 2>/dev/null || die "não consegui pôr o terminal em modo interativo via /dev/tty"
  exec 3</dev/tty
  printf '\033[?25l'
  # seleção inicial: preset/only do CLI, senão o estado atual (permite restaurar desfazendo)
  local i
  for i in "${!FEAT_ID[@]}"; do SELECTED[$i]=0; done
  if [ -n "$PRESET" ]; then apply_preset_to_ui "$PRESET";
  elif [ -n "$ONLY_CSV" ]; then
    local IFS=, id; for id in $ONLY_CSV; do
      for i in "${!FEAT_ID[@]}"; do [ "${FEAT_ID[$i]}" = "$id" ] && SELECTED[$i]=1; done
    done; unset IFS
  else
    local cur; cur="$(pyhelper current-selected "$TARGET_FILE" 2>/dev/null || true)"
    local IFS=, id; for id in $cur; do
      [ -z "$id" ] && continue
      for i in "${!FEAT_ID[@]}"; do [ "${FEAT_ID[$i]}" = "$id" ] && SELECTED[$i]=1; done
    done; unset IFS
  fi
  SHIELDS_SEL="$(pyhelper shields-applied "$TARGET_FILE" 2>/dev/null || echo 0)"; [ "$SHIELDS_SEL" = 1 ] || SHIELDS_SEL="$LOCK_SHIELDS"
  PREFS_SEL="$PROFILE_PREFS"
  local key esc="" n sel
  local searching=0
  while true; do
    render_ui
    read_key
    key="$KEY_CHAR"
    if [ "$searching" -eq 1 ]; then
      case "$KEY_KIND" in
        up|down|left|right|pageup|pagedown|home|end) nav_key "$KEY_KIND"; continue;;
        esc) searching=0; FILTER=""; CURSOR=0; OFFSET=0; compute_visible; continue;;
      esac
      # read -n1 devolve vazio para Enter (o bash remove o delimitador)
      case "$key" in
        ''|$'\r'|$'\n') searching=0;;
        $'\x7f'|$'\b') FILTER="${FILTER%?}"; CURSOR=0; OFFSET=0;;
        *) FILTER="${FILTER}${key}"; CURSOR=0; OFFSET=0;;
      esac
      continue
    fi
    case "$KEY_KIND" in
      up|down|left|right|pageup|pagedown|home|end) nav_key "$KEY_KIND"; continue;;
      esc) FILTER=""; CURSOR=0; OFFSET=0; compute_visible; continue;;
    esac
    case "$key" in
      'k') nav_key up;;
      'j') nav_key down;;
      ' ') compute_visible; row_toggle "${VISIBLE[$CURSOR]}";;
      'a') for ((n=0;n<${#FEAT_ID[@]};n++)); do SELECTED[$n]=1; done;;
      'n') for ((n=0;n<${#FEAT_ID[@]};n++)); do SELECTED[$n]=0; done;;
      's') apply_preset_to_ui Standard;;
      'h') apply_preset_to_ui High;;
      'e') apply_preset_to_ui Extreme;;
      '/') searching=1;;
      'q'|$'\x03') break;;
      ''|$'\r'|$'\n')
        sel="$(selected_csv_ui)"
        LOCK_SHIELDS="$SHIELDS_SEL"; PROFILE_PREFS="$PREFS_SEL"
        stty "$saved_stty" </dev/tty 2>/dev/null; printf '\033[?25h'
        echo; echo "== Revisão (antes de aplicar) =="
        if show_plan "$sel"; then
          printf '\nAplicar agora? [Enter] aplicar · [v] voltar à lista · [q] cancelar: '
          IFS= read -r ans </dev/tty || ans=q
          case "$ans" in
            ''|$'\r')
              apply_plan_file "$TMPPLAN" "$sel" || { echo "falhou — nada foi concluído (veja o backup)."; }
              [ -n "${TMPPLAN:-}" ] && rm -f "$TMPPLAN"
              trap - EXIT INT; exit 0;;
            v|V)
              stty -echo -icanon -isig </dev/tty 2>/dev/null; printf '\033[?25l'; continue;;
            *) [ -n "${TMPPLAN:-}" ] && rm -f "$TMPPLAN"; echo "cancelado, nada foi alterado."; trap - EXIT INT; exit 0;;
          esac
        else
          echo "plano inválido, nada foi alterado."
        fi
        trap - EXIT INT; exit 1;;
      *) ;;
    esac
  done
  exec 3<&-
  stty "$saved_stty" </dev/tty 2>/dev/null; printf '\033[?25h'
  trap - EXIT INT
  echo "saiu sem alterar nada."
}

# Fallback sem TTY: menu numerado em linha
interactive_fallback() {
  load_features
  local i
  for i in "${!FEAT_ID[@]}"; do SELECTED[$i]=0; done
  local cur; cur="$(pyhelper current-selected "$TARGET_FILE" 2>/dev/null || true)"
  local IFS=, id; for id in $cur; do
    [ -z "$id" ] && continue
    for i in "${!FEAT_ID[@]}"; do [ "${FEAT_ID[$i]}" = "$id" ] && SELECTED[$i]=1; done
  done; unset IFS
  local input sel
  while true; do
    echo "== BraveDebloater Linux =="
    for i in "${!FEAT_ID[@]}"; do
      if [ "${SELECTED[$i]:-0}" -eq 1 ]; then printf '[x] %2d %-24s %s\n' "$((i+1))" "${FEAT_ID[$i]}" "${FEAT_LABEL[$i]}";
      else printf '[ ] %2d %-24s %s\n' "$((i+1))" "${FEAT_ID[$i]}" "${FEAT_LABEL[$i]}"; fi
    done
    echo "número alterna · a=tudo · n=nada · s/h/e=presets · Enter=revisar · q=sair"
    printf '> '; IFS= read -r input || break
    case "$input" in
      '') break;;
      q|Q) echo "saiu sem alterar nada."; return 0;;
      a) for ((i=0;i<${#FEAT_ID[@]};i++)); do SELECTED[$i]=1; done;;
      n) for ((i=0;i<${#FEAT_ID[@]};i++)); do SELECTED[$i]=0; done;;
      s) apply_preset_to_ui Standard;;
      h) apply_preset_to_ui High;;
      e) apply_preset_to_ui Extreme;;
      *[!0-9]*|'') echo "entrada inválida";;
      *) local n=$((input-1)); [ "$n" -ge 0 ] && [ "$n" -lt "${#FEAT_ID[@]}" ] && SELECTED[$n]=$((1-${SELECTED[$n]:-0})) || echo "número fora da lista";;
    esac
  done
  sel="$(selected_csv_ui)"
  echo "== Revisão =="; show_plan "$sel" || exit 1
  printf 'Aplicar? [s/N] '; IFS= read -r ans || ans=N
  case "$ans" in s|S|y|Y) apply_plan_file "$TMPPLAN" "$sel"; [ -n "${TMPPLAN:-}" ] && rm -f "$TMPPLAN";;
    *) echo "cancelado, nada foi alterado."; [ -n "${TMPPLAN:-}" ] && rm -f "$TMPPLAN";; esac
}

usage() {
  cat <<EOF
BraveDebloater Linux $VERSION — versão nativa (sem PowerShell)

Uso: $0 [opções]

Sem opções, num terminal: abre a lista interativa.
  ↑↓ navegar · ←→ ±10 linhas · PgUp/PgDn página · Espaço marcar/desmarcar
  (j/k também navegam; a=tudo, n=nada, s/h/e=presets, / buscar)
  s/h/e presets Standard/High/Extreme · / buscar · Enter revisar · q sair
  Marcado = remover/desativar o recurso. Desmarcado = restaurar (volta ao
  padrão do Brave, removendo a política da nossa chave).

Modos:
  --preset Standard|High|Extreme   seleção por preset
  --only Rewards,Wallet,VPN        só estes recursos
  --exclude News,LeoAI             tira estes do preset
  --restore-all                    restaura tudo (remove nossas políticas)
  --apply                          aplica (sem isto é só prévia/dry-run)
  --doctor                         status atual, somente leitura
  --list-features                  lista recursos e estado atual
  --list-backups                   lista backups
  --undo-backup latest|<nome>      prévia/restaura backup (--apply)
  --export CAMINHO                 exporta JSON sem escrever no alvo
  --lock-shields                   trava Shields no baseline estrito
  --profile-prefs                  ajusta Preferences do perfil (Brave fechado)
  --dns off|automatic|secure|unmanaged [--dns-templates URL...]
  --policy-path CAMINHO            alvo (padrão: $TARGET_FILE)
  --backup-dir DIR                 padrão: ~/.local/share/brave-debloater/backups
  --profile-root DIR               padrão: ~/.config/BraveSoftware/Brave-Browser
  --no-backup                      não salva backup (só políticas)
  -h, --help · --version

Exemplos:
  $0                                     # interativo
  $0 --preset Standard                   # prévia do preset
  $0 --preset Standard --apply           # aplica com backup (pede sudo p/ /etc)
  $0 --only Rewards,Wallet,LeoAI --apply
  $0 --restore-all --apply               # restaura tudo
  $0 --undo-backup latest --apply        # desfaz a última aplicação
EOF
}

main() {
  command -v python3 >/dev/null 2>&1 || die "python3 é necessário (presente em praticamente toda distro). Instale python3 e tente de novo."
  find_manifest
  local want_interactive=0
  while [ $# -gt 0 ]; do
    case "$1" in
      -h|--help) usage; return 0;;
      --version) echo "BraveDebloater-linux $VERSION (template de políticas: $(pyhelper version 2>/dev/null || echo '?'))"; return 0;;
      --interactive) want_interactive=1;;
      --preset) shift; PRESET="${1:-}"; [ -n "$PRESET" ] || die "--preset precisa de Standard, High ou Extreme";;
      --preset=*) PRESET="${1#*=}";;
      --only) shift; ONLY_CSV="${1:-}";;
      --only=*) ONLY_CSV="${1#*=}";;
      --exclude) shift; EXCLUDE_CSV="${1:-}";;
      --exclude=*) EXCLUDE_CSV="${1#*=}";;
      --restore-all) RESTORE_ALL=1;;
      --apply) APPLY=1;;
      --lock-shields) LOCK_SHIELDS=1;;
      --profile-prefs) PROFILE_PREFS=1;;
      --doctor) DOCTOR=1;;
      --list-features|--list) LIST_ONLY=1;;
      --list-backups) LIST_BACKUPS=1;;
      --no-backup) NO_BACKUP=1;;
      --dns) shift; DNS_MODE="$(printf '%s' "${1:-}" | tr '[:upper:]' '[:lower:]')";;
      --dns=*) DNS_MODE="$(printf '%s' "${1#*=}" | tr '[:upper:]' '[:lower:]')";;
      --dns-templates) shift; DNS_TEMPLATES="${1:-}";;
      --dns-templates=*) DNS_TEMPLATES="${1#*=}";;
      --export) shift; EXPORT_PATH="${1:-}";;
      --export=*) EXPORT_PATH="${1#*=}";;
      --undo-backup) shift; UNDO_BACKUP="${1:-}";;
      --undo-backup=*) UNDO_BACKUP="${1#*=}";;
      --policy-path) shift; TARGET_FILE="${1:-}";;
      --policy-path=*) TARGET_FILE="${1#*=}";;
      --backup-dir) shift; BACKUP_DIR="${1:-}";;
      --backup-dir=*) BACKUP_DIR="${1#*=}";;
      --profile-root) shift; PROFILE_ROOT="${1:-}";;
      --profile-root=*) PROFILE_ROOT="${1#*=}";;
      *) die "opção desconhecida: $1 (use --help)";;
    esac
    shift
  done
  [ -n "$TARGET_FILE" ] || die "--policy-path não pode ser vazio"
  case "$PRESET" in ''|Standard|High|Extreme|Core|Privacy|Aggressive) ;; *) die "preset inválido: $PRESET (Standard, High, Extreme)";; esac
  resolve_defaults
  setup_colors

  [ "$LIST_ONLY" -eq 1 ] && { cmd_list_features; return 0; }
  [ "$LIST_BACKUPS" -eq 1 ] && { cmd_list_backups; return 0; }
  [ "$DOCTOR" -eq 1 ] && { MODEL_VER="$(pyhelper version 2>/dev/null)"; cmd_doctor; return 0; }
  [ -n "$UNDO_BACKUP" ] && { cmd_undo "$UNDO_BACKUP"; return 0; }

  local has_selection=0
  [ -n "$PRESET" ] && has_selection=1; [ -n "$ONLY_CSV" ] && has_selection=1
  [ "$RESTORE_ALL" -eq 1 ] && has_selection=1; [ -n "$EXCLUDE_CSV" ] && has_selection=1
  [ -n "$EXPORT_PATH" ] && has_selection=1

  if [ "$want_interactive" -eq 1 ] || { [ "$has_selection" -eq 0 ] && [ -t 0 ] && [ -t 1 ]; }; then
    if [ -t 0 ] && [ -t 1 ] && command -v tput >/dev/null 2>&1; then interactive_ui; else interactive_fallback; fi
    return $?
  fi

  load_features
  local sel; sel="$(selected_csv_from_cli)"
  validate_feature_ids "$sel"
  [ -n "$EXCLUDE_CSV" ] && validate_feature_ids "$EXCLUDE_CSV"
  [ -n "$ONLY_CSV" ] && validate_feature_ids "$ONLY_CSV"
  if [ -n "$EXPORT_PATH" ]; then cmd_export "$sel"; return 0; fi

  echo "== Pré-visualização =="
  echo "alvo: $TARGET_FILE · seleção: ${sel:-'(nada — restaurar tudo)'}"
  show_plan "$sel" || return 1
  if [ "$APPLY" -ne 1 ]; then
    echo "(dry-run) nada foi alterado. Para aplicar, rode de novo com --apply."
    [ -n "${TMPPLAN:-}" ] && rm -f "$TMPPLAN"
    return 0
  fi
  apply_plan_file "$TMPPLAN" "$sel" || return 1
  [ -n "${TMPPLAN:-}" ] && rm -f "$TMPPLAN"
}

main "$@"
