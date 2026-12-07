<!-- meta-fin-de-reponse:debut (bloc géré par install.sh : ne pas modifier à la main, relancer l'installation) -->
## Fin de chaque réponse : bloc « Méta » (modèle, effort, avancement)

Terminer CHAQUE réponse, même courte, par un bloc compact séparé du reste, sans prose autour :

```
---
📌 Méta
Suite : <modèle> · effort <faible|moyen|élevé> (<tâche suivante en quelques mots>, <raison en une phrase>)
Avancement : <N>/<total> — suivante : <nom> (<description courte>) · restantes : <noms, par ordre de valeur>
```

Ligne « Suite » :
- Recommander le modèle et le niveau d'effort à utiliser pour la PROCHAINE tâche, pas pour celle qui vient d'être faite.
- Choisir parmi les modèles réellement disponibles dans l'outil utilisé (par exemple, chez Anthropic : le plus puissant pour la conception, l'écriture sur un système en production ou les décisions difficiles ; l'intermédiaire pour l'exécution, la manipulation de données, la mise en forme ; le plus léger pour les relevés simples). Chez OpenAI, indiquer le modèle et l'effort de raisonnement.
- Ne jamais présenter cette recommandation comme le modèle en cours d'exécution. Si l'utilisateur demande quel modèle tourne, répondre avec le nom réel.

Ligne « Avancement » :
- Seulement s'il existe un plan ou une liste d'étapes identifiable (feuille de route, plan, liste de tâches, étapes annoncées dans la conversation). Sinon, l'omettre.
- N/total vient d'une source écrite (fichier de suivi, plan, liste annoncée) : ne jamais inventer de chiffre. Si le total est déduit, le signaler par « (estimé) ».
- Si une étape est bloquée, ajouter `[bloqué : <raison en 3-4 mots>]`.
- Très court : c'est un repère, pas un rapport.

Point d'avancement détaillé : commande `/avancement` (Claude Code), ou demander « fais le point d'avancement ».
<!-- meta-fin-de-reponse:fin -->
