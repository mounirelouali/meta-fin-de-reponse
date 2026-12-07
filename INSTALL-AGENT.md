# Consignes d'installation pour un agent de codage

Vous installez le bloc « Méta » de fin de réponse pour l'utilisateur de cette machine. Suivez ces étapes dans l'ordre.

1. **Prérequis.** Aucune méthode n'est requise (ni GSD, ni BMAD, ni Superpowers). Il faut seulement `bash` et `git`.
2. **Outil.** Demandez à l'utilisateur s'il veut l'installer pour Claude Code, Codex, ou les deux. Sans réponse, installez pour l'outil dans lequel vous tournez.
3. **Simulation.** Lancez `./install.sh --dry-run` (ajoutez `--codex` ou utilisez `--codex-only` selon le choix). Montrez la sortie à l'utilisateur, en particulier les fichiers qui seront modifiés et les liens symboliques signalés.
4. **Accord.** N'allez plus loin qu'avec l'accord explicite de l'utilisateur. Le script modifie son fichier de règles global.
5. **Installation.** Lancez la même commande sans `--dry-run`.
6. **Vérification.** Contrôlez qu'il y a exactement un marqueur `meta-fin-de-reponse:debut` dans chaque fichier modifié, et que le contenu qui s'y trouvait avant est toujours là. Indiquez le chemin de la sauvegarde créée.
7. **Fin.** Dites à l'utilisateur d'ouvrir une nouvelle session pour que la règle soit prise en compte.

À ne jamais faire :
- Copier un fichier par-dessus `CLAUDE.md` ou `AGENTS.md`, même s'il paraît vide. Seul `install.sh` modifie ces fichiers.
- Modifier le bloc à la main. Pour l'adapter, éditez `regle/BLOC-META.md` puis relancez `install.sh`.
