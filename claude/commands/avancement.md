---
description: Point d'avancement bref par rapport à la/aux feuille(s) de route active(s) du projet courant
argument-hint: [nom du chantier, optionnel]
---

Produis un point d'avancement — PAS un rapport, une balise courte pour savoir où on en est. Suis exactement cette méthode.

## 1. Repérer le(s) chantier(s) actif(s) de CE projet (répertoire de travail courant)

Cherche dans cet ordre, et arrête-toi dès que tu as assez pour répondre — ne lance PAS une exploration complète du code :

1. Mémoire du projet (type `project`) — chantiers en cours, décisions non périmées.
2. Fichiers de suivi à la racine ou proches : `ROADMAP.md`, `HANDOVER*.md`, `PROJECT.md`, `PRD*.md`.
3. Dossiers de planification structurée s'ils existent : `.planning/`, `.superpowers/sdd/` (ledger de tâches), tout fichier `PLAN.md`/`SPEC.md` récent.
4. En dernier recours seulement (aucun document ci-dessus trouvé) : `git log --oneline -15` et l'état du répertoire, pour déduire un avancement approximatif — le signaler comme une déduction, pas un fait documenté.

Si un nom de chantier est donné en argument (`$ARGUMENTS`), ne traiter que celui-là. Sinon, identifier TOUS les chantiers actifs distincts (ce projet peut en avoir plusieurs en parallèle).

## 2. Pour chaque chantier actif, déterminer

- Combien d'étapes/tâches sont faites sur le total prévu (N/total).
- La prochaine étape concrète, avec une estimation de durée réaliste (pas un chiffre inventé au hasard — base-toi sur la taille réelle de l'étape).
- Le livrable attendu : la chose tangible que l’utilisateur pourra voir/utiliser une fois cette étape faite.
- Si le chantier est bloqué (attente d'une décision, d'un accès, d'une validation externe), le dire en un mot-clé plutôt que de le passer sous silence.

## 3. Format de sortie — STRICT

Une ligne par chantier actif, dans ce gabarit exact, rien d'autre autour (pas de titre, pas de synthèse, pas de suggestions non demandées) :

```
Avancement : <N>/<total> fait (<nom court>) → prochaine étape : <nom> (~<durée estimée>) → livrable : <chose concrète attendue>
```

Si un chantier est bloqué, ajouter en fin de ligne : ` [bloqué : <raison en 3-4 mots>]`.

Si aucun chantier actif n'est identifiable avec les sources ci-dessus, dire en une phrase qu'aucune feuille de route active n'a été trouvée plutôt que d'inventer un avancement — ne jamais halluciner un N/total.

## Règles

- Concis avant tout : c'est une balise de repère, pas une synthèse de session. Pas de texte avant ou après les lignes de format, sauf le cas "aucun chantier trouvé".
- Ne jamais recalculer l'avancement à partir d'une exploration de code si un document de suivi donne déjà la réponse — ce serait plus lent et moins fiable que la source déjà écrite.
- Si plusieurs chantiers sont actifs, les trier par ordre d'urgence/priorité si elle est connue (mémoire, deadline mentionnée), sinon par ordre d'apparition dans les sources.
