#!/usr/bin/env bash
# Installe (ou met à jour) le bloc « Méta » de fin de réponse et la commande /avancement.
# Sûr à relancer : le bloc est remplacé entre ses marqueurs, jamais dupliqué.
# Ne remplace jamais un fichier existant : il est sauvegardé puis modifié sur place (un lien symbolique reste un lien).
#
#   ./install.sh               Claude Code (règle globale + commande /avancement)
#   ./install.sh --codex       ajoute aussi la règle à Codex (~/.codex/AGENTS.md)
#   ./install.sh --codex-only  Codex uniquement
#   ./install.sh --dry-run     montre ce qui serait fait, ne touche à rien
#   ./install.sh --uninstall   retire le bloc et la commande (si elle n'a pas été modifiée)
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BLOC="$DIR/regle/BLOC-META.md"
CMD_SRC="$DIR/claude/commands/avancement.md"
DEBUT="<!-- meta-fin-de-reponse:debut"
FIN="<!-- meta-fin-de-reponse:fin -->"
STAMP="$(date +%Y%m%d%H%M%S)"

CLAUDE=1; CODEX=0; DRY=0; UNINSTALL=0
for a in "$@"; do
  case "$a" in
    --codex) CODEX=1 ;;
    --codex-only) CODEX=1; CLAUDE=0 ;;
    --dry-run) DRY=1 ;;
    --uninstall) UNINSTALL=1 ;;
    -h|--help) sed -n 2,11p "$0"; exit 0 ;;
    *) echo "Option inconnue : $a" >&2; exit 2 ;;
  esac
done

CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
CODEX_DIR="${CODEX_HOME:-$HOME/.codex}"

dire() { echo "• $*"; }
faire() { if [ "$DRY" = 1 ]; then echo "  [à blanc] $*"; else eval "$@"; fi; }

# Chemin réel du fichier (suit un lien symbolique, pour modifier la cible sans casser le lien).
reel() { if [ -L "$1" ]; then readlink -f "$1"; else echo "$1"; fi; }

sauvegarder() {  # $1 = fichier réel
  if [ -s "$1" ]; then faire "cp -p \"$1\" \"$1.bak-meta-$STAMP\""; dire "sauvegarde : $1.bak-meta-$STAMP"; fi
}

retirer_bloc() {  # écrit sur stdout le fichier sans le bloc géré
  awk -v d="$DEBUT" -v f="$FIN" '
    index($0, d) == 1 { dans = 1; next }
    dans && index($0, f) == 1 { dans = 0; next }
    !dans { print }' "$1"
}

poser_bloc() {  # $1 = fichier de règles (CLAUDE.md ou AGENTS.md)
  local cible; cible="$(reel "$1")"
  faire "mkdir -p \"$(dirname "$cible")\""
  [ -e "$cible" ] || faire ": > \"$cible\""
  if [ -e "$cible" ] && grep -qF "$DEBUT" "$cible"; then dire "mise à jour du bloc dans $1"; else dire "ajout du bloc dans $1"; fi
  [ -L "$1" ] && dire "$1 est un lien symbolique : la cible $cible est modifiée sur place"
  sauvegarder "$cible"
  if [ "$DRY" = 0 ]; then
    local tmp; tmp="$(mktemp)"
    if [ -e "$cible" ]; then retirer_bloc "$cible" > "$tmp"; fi
    # une ligne vide avant le bloc si le fichier n'est pas vide
    if [ -s "$tmp" ] && [ -n "$(tail -c1 "$tmp")" ]; then echo >> "$tmp"; fi
    if [ -s "$tmp" ]; then echo >> "$tmp"; fi
    cat "$BLOC" >> "$tmp"
    cat "$tmp" > "$cible"   # réécrit le contenu, garde le fichier (droits, lien) en place
    rm -f "$tmp"
    local n; n="$(grep -cF "$DEBUT" "$cible")"
    [ "$n" = 1 ] || { echo "ERREUR : $n blocs trouvés dans $cible" >&2; exit 1; }
  fi
}

enlever_bloc() {
  local cible; cible="$(reel "$1")"
  if [ -e "$cible" ] && grep -qF "$DEBUT" "$cible"; then
    dire "retrait du bloc de $1"; sauvegarder "$cible"
    if [ "$DRY" = 0 ]; then local tmp; tmp="$(mktemp)"; retirer_bloc "$cible" > "$tmp"; cat "$tmp" > "$cible"; rm -f "$tmp"; fi
  else dire "aucun bloc dans $1"; fi
}

poser_commande() {
  local dst="$CLAUDE_DIR/commands/avancement.md"
  faire "mkdir -p \"$CLAUDE_DIR/commands\""
  if [ -e "$dst" ] && cmp -s "$CMD_SRC" "$dst"; then dire "commande /avancement déjà à jour"; return; fi
  if [ -e "$dst" ]; then sauvegarder "$(reel "$dst")"; dire "mise à jour de la commande /avancement"; else dire "ajout de la commande /avancement"; fi
  faire "cat \"$CMD_SRC\" > \"$(reel "$dst")\""
}

enlever_commande() {
  local dst="$CLAUDE_DIR/commands/avancement.md"
  if [ -e "$dst" ] && cmp -s "$CMD_SRC" "$dst"; then dire "retrait de la commande /avancement"; faire "rm -f \"$dst\""
  elif [ -e "$dst" ]; then dire "commande /avancement modifiée localement : laissée en place"
  else dire "aucune commande /avancement"; fi
}

if [ "$UNINSTALL" = 1 ]; then
  [ "$CLAUDE" = 1 ] && { enlever_bloc "$CLAUDE_DIR/CLAUDE.md"; enlever_commande; }
  [ "$CODEX" = 1 ] && enlever_bloc "$CODEX_DIR/AGENTS.md"
else
  [ "$CLAUDE" = 1 ] && { poser_bloc "$CLAUDE_DIR/CLAUDE.md"; poser_commande; }
  [ "$CODEX" = 1 ] && poser_bloc "$CODEX_DIR/AGENTS.md"
fi
[ "$DRY" = 1 ] && echo "Rien n'a été modifié (--dry-run)." || echo "Terminé. Ouvrez une nouvelle session pour que la règle soit lue."
