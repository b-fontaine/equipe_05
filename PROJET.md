# Projet de l'équipe n° X : le registre d'un comptoir de Passeurs (thème A)

Nom de notre comptoir : à compléter par l'équipe.

## Vision

- Pour qui : le greffe d'un comptoir de Passeurs des Marches de Cendrelune, à la demande de l'intendante des Marches (personnage fictif).
- Quel problème : le registre est tenu à la plume, les soldes sont contestées et personne ne sait expliquer le rang d'un passeur.
- Quel outil : un registre qui juge chaque traversée avec la même règle (même lune, même jugement) et garde l'historique de chaque passeur.
- Pour combien de temps : le temps d'une saison des brumes, puis export CSV et archivage du dépôt.
- Ce que l'outil ne fera pas : profiler les utilisateurs, ni tirer lui-même l'éclat de la lune dans la règle de jugement. Toutes les données sont fictives.

## User stories proposées

### Stories du socle (obligatoires)

Ces stories ne se choisissent pas : elles font partie du socle commun. L'équipe les planifie, elle ne les écarte pas.

- S1. En tant que greffier, je veux créer, consulter, modifier et supprimer les passeurs (CRUD, écrans Flutter dans Chrome), afin de tenir le registre du comptoir. Si l'équipe est en retard, le CRUD se limite à la création et à la lecture.
- S2. En tant que greffier ou passeur, je veux que mes droits dépendent de mon rôle : le `greffier` ouvre les routes, juge, corrige et accorde un repos ; le `passeur` lit tout et ne modifie que la fiche dont il est `proprietaire`. La garde `RequireRole` (couche domain) est testée par un test de refus.
- S3. En tant que greffier, je veux que le jugement d'une traversée applique les six règles du clou niveau 1 (voir les stories de règle ci-dessous), afin que les soldes ne soient plus contestées. Les cas d'acceptation sont écrits avant le code de l'agent.
- S4. En tant qu'équipe, nous voulons un jeu de démonstration (4 voies, 60 passeurs, 3 saisons, 30 routes, environ 600 traversées) généré avec une graine fixe, afin de montrer l'outil sans aucune donnée réelle.
- S5. En tant que greffier, je veux importer des passeurs depuis un fichier CSV (un seul fichier, pendant le sprint) et lire le rapport des lignes rejetées avec leur motif, afin de remplir le registre sans tout ressaisir.

### Les quatre passeurs de départ

L'univers est inspiré de *Jumanji* (décision de l'équipe, voir « Décisions de l'équipe »). Seuls les noms des personnages et leurs points forts et faibles sont repris : aucune image, aucun dialogue, aucune scène du film. Les noms restent des libellés : ils sont rangés dans `lexique.dart`, et le domaine ne manipule que des codes.

Chaque passeur a un niveau dans quatre compétences : **agilité**, **force**, **intelligence** et **discrétion**. Au rang 1, chaque compétence va de 1 à 5 :

| Passeur | Agilité | Force | Intelligence | Discrétion | Points forts et points faibles |
|---|---|---|---|---|---|
| Dr Bravestone | 4 | **5** | 3 | 3 | Force et escalade, aucun vrai point faible |
| Finbar | 1 | 1 | **4** | 3 | Expert en zoologie, peu rapide et peu fort |
| Ruby | **5** | 3 | 2 | 4 | Combat et souplesse, se déplace sans bruit |
| Shelly Oberon | 2 | 1 | **5** | 3 | Cartographie et archéologie, peu d'endurance |

Chaque gain de rang ajoute **+1 dans chacune des quatre compétences**. Exemple : Finbar au rang 3 a agilité 3, force 3, intelligence 6, discrétion 5.

Les libellés affichés du monde (noms des rangs, lieux, textes) se rangent dans un seul fichier, `lib/core/presentation/lexique.dart`. Le domaine ne connaît que les codes.

### À choisir pour commencer

> L'équipe en retient 3 à 5 pour les premières séances, ajuste le texte et décide. Les sous-règles du clou non retenues ici restent à livrer plus tard : le clou niveau 1 est obligatoire. Les stories écartées restent ici, barrées, avec la raison dans « Décisions de l'équipe ».

1. En tant que greffier, je veux inscrire un passeur d'une voie donnée, avec le souffle du rang 1 de cette voie, afin que son registre existe dès son arrivée au comptoir.
2. En tant que greffier, je veux ouvrir une route (nature du péril, péril, usure, renom promis), afin que les traversées puissent être jugées contre une route connue.
3. En tant que greffier, je veux saisir l'éclat de la lune pour un passeur et une route et obtenir le total et le passage tenu ou rompu, afin que chaque traversée soit jugée de la même façon (règle 3).
4. En tant que greffier, je veux que l'éclat soit un entier de 1 à 20, qu'un éclat de 20 (pleine cendrelune) donne toujours un passage tenu (`tenue_pleine_lune`) et un éclat de 1 (lune noire) toujours un passage rompu (`rompue_lune_noire`), quel que soit le total, afin que les lunes franches décident de l'issue (règle 2).
5. En tant que greffier, je veux qu'un passeur épuisé (souffle à 0) ne puisse pas être jugé et que l'usure du souffle soit appliquée avec un plancher à 0, afin que les soldes ne soient plus contestées (règles 1 et 4). Je veux aussi pouvoir accorder un repos à un passeur épuisé.
6. En tant que greffier, je veux que le renom soit cumulé et que le rang change aux seuils prévus, afin que l'on puisse expliquer pourquoi un passeur est à tel rang (règles 5 et 6).
7. En tant que passeur, je veux consulter ma fiche avec l'historique de mes traversées, afin de suivre mon souffle et mon rang. En tant que greffier, je veux voir quels passeurs sont épuisés et lesquels vont changer de rang.
8. En tant que greffier, je veux que chaque passeur ait un niveau en agilité, force, intelligence et discrétion, et que chaque gain de rang ajoute 1 point à chacune de ces compétences, afin que la progression d'un passeur soit visible et explicable. Critères : Dr Bravestone au rang 1 a agilité 4, force 5, intelligence 3, discrétion 3 ; au rang 2, il a agilité 5, force 6, intelligence 4, discrétion 4. Les compétences entrent dans le calcul du total d'une traversée (règle 3 précisée ci-dessous).
9. En tant que joueur, je veux choisir au début de la partie un seul passeur parmi les quatre, afin de jouer avec lui ; les autres ne jouent pas pendant cette partie. Critère : sans passeur sélectionné, aucune traversée ne peut être jugée.

### Règle 3 précisée : le total d'une traversée

Le total d'une traversée est la somme de :
- l'éclat de la lune (1 à 20, paramètre) ;
- le niveau du passeur dans la compétence **bonus** de la route ;
- moins le niveau du passeur dans la compétence **malus** de la route.

Le total est donc : éclat + niveau (bonus) − niveau (malus). Le bonus de voie et le rang n'entrent pas dans le total.

Chaque route porte une compétence bonus et une compétence malus. Ces paires sont des codes dans le domaine ; les noms des routes sont des libellés dans `lexique.dart`.

| Route (code) | Nom affiché | Compétence bonus | Compétence malus |
|---|---|---|---|
| `jungle` | Jungle profonde | Agilité | Intelligence |
| `faune` | Faune sauvage | Force | Discrétion |
| `chasseurs` | Chasseurs de trésor | Intelligence | Force |
| `temple` | Temple piégé | Discrétion | Agilité |

Les paires sont une proposition de l'équipe, à valider avec le professeur.

### Les quatre voies

Chaque voie porte le nom d'un passeur de départ : un passeur appartient à la voie de son nom. La voie est liée à la compétence la plus haute de ce passeur.

| Voie (passeur) | Compétence associée | Code du domaine |
|---|---|---|
| Dr Bravestone | Force (5) | `bravestone` |
| Finbar | Intelligence (4) | `finbar` |
| Ruby | Agilité (5) | `ruby` |
| Shelly Oberon | Intelligence (5) | `shelly_oberon` |

Les noms des voies sont des libellés : ils se rangent dans `lexique.dart`, et le domaine ne manipule que les codes. Deux points restent à trancher : Finbar et Shelly Oberon partagent l'intelligence, et la discrétion n'est la compétence la plus haute d'aucun passeur.

## Première user story conseillée

Story 3 de la liste « À choisir pour commencer », limitée au total et au passage (règle 3 de l'énoncé) : sans usure, sans renom, sans changement de rang. Elle sert de première story en séance 3, en TDD et en BDD.

Critères d'acceptation :

- Dr Bravestone (force 5, discrétion 3), une route `faune` de péril 17, un éclat de 15 : total 15 + 5 − 3 = 17 ≥ 17, passage tenu (`tenue`).
- Même passeur, même route, éclat 14 : total 14 + 5 − 3 = 16 < 17, passage rompu (`rompue`).
- Finbar (intelligence 4, force 1), une route `chasseurs` de péril 10, un éclat de 7 : total 7 + 4 − 1 = 10 ≥ 10, passage tenu (`tenue`).

## Rôles dans l'équipe

À compléter. Dans une équipe de 3, les rôles se cumulent ; dans une équipe de 5, le dernier rôle s'ajoute. Dans tous les cas, chacun relit au moins une PR d'un autre.

| Rôle | Ce qu'il tient | Identifiant GitHub |
|---|---|---|
| Gardien produit et conformité | ce fichier, `docs/monde.md`, les cas d'acceptation, la fiche de conformité | à compléter |
| Gardien des données | modèle, migrations, seed, import CSV | à compléter |
| Gardien du harnais et de la CI | `AGENTS.md`, garde-fous de l'agent (permissions et hooks : `.claude/settings.json`, `.agents/hooks.json`), GitHub Actions, test d'architecture sur l'aléa | à compléter |
| Gardien conformité (équipe de 4 ou 5) | fiche, pseudonymisation, originalité du monde, contact avec le RSSI | à compléter |
| Gardien de la démonstration (équipe de 5) | README testé à froid, lexique et jeu de données de soutenance, scénario de démonstration | à compléter |

## Mesures de conformité obligatoires

Elles sont comprises dans les 15 à 20 h de charge d'équipe.

- Mention d'information visible (art. 13 du RGPD).
- Cas d'usage de suppression documenté d'un utilisateur et de ses données (droit à l'effacement, art. 17).
- Pseudonymes uniquement ; journal technique sans nom d'utilisateur (identifiants numériques) ; un passeur ne modifie que sa fiche.

## Ce que l'outil ne fera pas / limites

- Il ne sert qu'une saison : à la fin, export CSV du registre, archivage du dépôt en lecture seule et arrêt du service.
- Il n'a pas d'authentification réelle : un utilisateur courant fictif porte l'un des deux rôles, `greffier` ou `passeur`.
- Il ne fait aucun profilage des utilisateurs et aucun classement public des « meilleurs passeurs » associé à des personnes sans leur accord.
- Le domaine ne tire jamais d'aléa et ne lit pas l'horloge : l'éclat de la lune arrive en paramètre.
- Le monde reprend les noms de quatre personnages de *Jumanji* (décision de l'équipe) : aucune image, aucun dialogue ni aucune scène du film, aucune personne réelle.
- Aucune donnée réelle : le dépôt et le build web sont publics. Les pseudonymes d'utilisateurs sont supprimés ou anonymisés à la clôture de la saison.
- Une mise en usage réelle demanderait une nouvelle fiche de conformité et une nouvelle validation du RSSI.

## Décisions de l'équipe

Une ligne par décision : date, ce qui est décidé, qui a décidé, pourquoi.

- 04/12/2026 : univers inspiré de *Jumanji* avec quatre passeurs (Dr Bravestone, Finbar, Ruby, Shelly Oberon) et quatre compétences (agilité, force, intelligence, discrétion), +1 dans chaque compétence à chaque gain de rang. Décidé par l'équipe avec le professeur. Référence de l'accord : à compléter.
- 04/12/2026 : la compétence liée à la nature de la route entre dans le total de la règle 3 ; au début de la partie, le joueur choisit un seul passeur. Décidé par l'équipe. Pourquoi : les compétences doivent peser sur les dés, et une partie se joue avec un seul personnage. Table nature → compétence et accord du professeur : à compléter.
- 04/12/2026 : règle 3 : le total = éclat + niveau de la compétence bonus de la route − niveau de sa compétence malus. Les routes prennent des noms de la jungle (`jungle`, `faune`, `chasseurs`, `temple`). Décidé par l'équipe. Pourquoi : chaque route doit avoir un effet bonus et un effet malus lisibles. Accord du professeur : à compléter.
- (Remplacée par la ligne ci-dessus) 04/12/2026 : dans la règle 3, le total ne contient plus le bonus de voie ni le rang, seulement l'éclat et la compétence liée à la nature de la route. Quatre voies retenues, nommées d'après les quatre passeurs de départ et liées à leur compétence la plus haute (Dr Bravestone : force ; Finbar et Shelly Oberon : intelligence ; Ruby : agilité). Décidé par l'équipe. Pourquoi : un total qui dépend des compétences est plus simple à expliquer. Accord du professeur : à compléter.
