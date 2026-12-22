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

def managed_value(definition):
    # Espelha ConvertTo-ManagedPolicyValue do upstream: DWord 0/1 vira booleano no JSON
    # (o Brave rejeita 1/0 onde espera true/false); enum >=2 e String/Json ficam como estão.
    value = definition.get("value")
    if definition.get("type") == "DWord" and isinstance(value, int) and not isinstance(value, bool) and value in (0, 1):
        return bool(value)
    return value

def desired_policies(selected_ids, lock_shields, dns_mode, dns_templates):
    desired = {}
    for fid in selected_ids:
        f = FEAT_BY_ID.get(fid)
        if not f: sys.stderr.write(f"Recurso desconhecido: {fid}\n"); sys.exit(3)
        for p in (f.get("policies") or []):
            if p not in POLICIES: sys.stderr.write(f"Política fora do manifesto: {p}\n"); sys.exit(3)
            desired[p] = managed_value(POLICIES[p])
    if lock_shields:
        for p in expand_preset("ShieldBaseline"):
            desired[p] = managed_value(POLICIES[p])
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
