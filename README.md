# meta-fin-de-reponse

À la fin de chaque réponse, votre agent de codage ajoute un petit bloc :

```
---
📌 Méta
Suite : Opus · effort élevé (conception de l'écran Statistiques, décision d'architecture)
Avancement : 4/7 — suivante : STATISTIQUES (indicateurs du cockpit) · restantes : LOG, transitions, test
```

- **Suite** : le modèle et l'effort à choisir pour la tâche suivante, avec la raison.
- **Avancement** : où vous en êtes dans le plan en cours, ce qui vient, ce qui reste.

La commande `/avancement` (Claude Code) donne en plus un point d'avancement par chantier.

## Dépendances : à lire avant d'installer

**Aucune méthode n'est requise.** GSD (Get Shit Done), BMAD, Superpowers ou autre : rien de tout cela n'est nécessaire.

- La ligne **Suite** fonctionne partout, sans prérequis.
- La ligne **Avancement** a besoin d'un plan écrit quelque part. Ce peut être une liste d'étapes annoncée dans la conversation, un `ROADMAP.md`, un `PLAN.md` ou un `HANDOVER.md`. Sans plan, la ligne est simplement omise : l'agent n'invente jamais de chiffre.
- Si une méthode comme **GSD** (`.planning/`) ou **Superpowers** (`.superpowers/sdd/`) est présente, `/avancement` lit aussi ses fichiers. C'est un bonus, pas une obligation.

Outils pris en charge :

| Outil | Bloc Méta | Commande `/avancement` |
|---|---|---|
| Claude Code (terminal, VS Code, bureau) | oui | oui |
| Codex (OpenAI) | oui, via `~/.codex/AGENTS.md` | non : demandez « fais le point d'avancement » |

## Installation par un agent de codage

Dites à votre agent (Claude Code ou Codex), sur n'importe quelle machine :

> Installe le dépôt GitHub `<votre-compte>/meta-fin-de-reponse` : clone-le, lis INSTALL-AGENT.md et suis-le.

## Installation à la main

```bash
git clone https://github.com/<votre-compte>/meta-fin-de-reponse.git
cd meta-fin-de-reponse
./install.sh --dry-run   # montre ce qui sera fait, sans rien toucher
./install.sh             # Claude Code
./install.sh --codex     # Claude Code + Codex
```

Ouvrez ensuite une nouvelle session : la règle est lue au démarrage.

## Ce que fait l'installation

- Ajoute le bloc de `regle/BLOC-META.md` à la fin de `~/.claude/CLAUDE.md` (et de `~/.codex/AGENTS.md` avec `--codex`), entre deux marqueurs.
- Copie `claude/commands/avancement.md` dans `~/.claude/commands/`.
- **Ne remplace jamais un fichier existant.** Il est sauvegardé (`.bak-meta-<date>`), puis modifié sur place. Un lien symbolique reste un lien.
- Peut être relancée sans risque : le bloc est remplacé, jamais dupliqué.

## Mise à jour et désinstallation

```bash
git pull && ./install.sh            # mise à jour
./install.sh --uninstall            # retrait (ajouter --codex pour Codex)
```

La désinstallation retire le bloc. Elle laisse la commande `/avancement` en place si vous l'avez modifiée.

## Tests

```bash
tests/test_install.sh
```

Le test s'exécute dans un dossier personnel jetable. Il vérifie que l'installation ne duplique rien, préserve votre contenu et les liens symboliques, crée une sauvegarde, et se désinstalle proprement.
