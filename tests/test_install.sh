#!/usr/bin/env bash
# Teste install.sh dans un HOME jetable : ajout, idempotence, lien symbolique conservé, contenu existant préservé, désinstallation.
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
export HOME="$T/home"; unset CLAUDE_CONFIG_DIR CODEX_HOME
mkdir -p "$HOME/.claude" "$T/vault"
printf '# Mes règles\n\nNe jamais supprimer ceci.\n' > "$T/vault/CLAUDE.md"
ln -s "$T/vault/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
ok() { echo "OK  $*"; }; ko() { echo "ÉCHEC $*"; exit 1; }

"$DIR/install.sh" --dry-run >/dev/null
grep -q meta-fin-de-reponse "$T/vault/CLAUDE.md" && ko "dry-run a modifié le fichier" || ok "dry-run ne modifie rien"

"$DIR/install.sh" --codex >/dev/null
"$DIR/install.sh" --codex >/dev/null
[ "$(grep -c 'meta-fin-de-reponse:debut' "$T/vault/CLAUDE.md")" = 1 ] && ok "un seul bloc après 2 installations" || ko "bloc dupliqué"
[ -L "$HOME/.claude/CLAUDE.md" ] && ok "le lien symbolique est conservé" || ko "lien symbolique remplacé"
grep -q "Ne jamais supprimer ceci." "$T/vault/CLAUDE.md" && ok "contenu existant préservé" || ko "contenu existant perdu"
ls "$T/vault/"CLAUDE.md.bak-meta-* >/dev/null 2>&1 && ok "sauvegarde créée" || ko "pas de sauvegarde"
cmp -s "$DIR/claude/commands/avancement.md" "$HOME/.claude/commands/avancement.md" && ok "commande /avancement installée" || ko "commande absente"
[ "$(grep -c 'meta-fin-de-reponse:debut' "$HOME/.codex/AGENTS.md")" = 1 ] && ok "bloc Codex installé" || ko "bloc Codex absent"

"$DIR/install.sh" --codex --uninstall >/dev/null
grep -q meta-fin-de-reponse "$T/vault/CLAUDE.md" && ko "bloc non retiré" || ok "désinstallation : bloc retiré"
grep -q "Ne jamais supprimer ceci." "$T/vault/CLAUDE.md" && ok "désinstallation : contenu existant intact" || ko "contenu perdu"
[ -e "$HOME/.claude/commands/avancement.md" ] && ko "commande non retirée" || ok "désinstallation : commande retirée"
echo "Tous les tests passent."
