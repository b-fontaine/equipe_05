# Projet de l'équipe n° X : Le registre du Comptoir de Jumanji (thème A)

Nom de notre comptoir : Le Comptoir de la Jungle de Jumanji

## Vision

- Pour qui : Le greffe du comptoir des Passeurs de Jumanji, à la demande de l'intendante des Marches (personnage fictif).
- Quel problème : Le registre est tenu à la plume, les soldes de vies/souffle sont contestées et personne ne sait expliquer le rang d'un avatar passeur.
- Quel outil : Un registre qui permet à chaque passeur de choisir son avatar, juge chaque traversée selon la même règle (aptitudes de l'avatar contre la nature de l'obstacle, même éclat de dé, même jugement) et conserve l'historique de chaque passeur.
- Pour combien de temps : Le temps d'une saison des brumes, puis export CSV et archivage du dépôt.
- Ce que l'outil ne fera pas : Profiler les utilisateurs, ni tirer lui-même l'éclat du dé/lune dans la règle de jugement. Toutes les données sont fictives.

## User stories proposées

### Stories du socle (obligatoires)

Ces stories ne se choisissent pas : elles font partie du socle commun. L'équipe les planifie, elle ne les écarte pas.

- S1. En tant que greffier, je veux créer, consulter, modifier et supprimer les passeurs (CRUD, écrans Flutter dans Chrome), afin de tenir le registre du comptoir. À la création, le passeur choisit obligatoirement son avatar parmi les 4 personnages disponibles.
- S2. En tant que greffier ou passeur, je veux que mes droits dépendent de mon rôle : le `greffier` ouvre les routes, juge, corrige et accorde un repos ; le `passeur` lit tout et ne modifie que la fiche dont il est `proprietaire`. La garde `RequireRole` (couche domain) est testée par un test de refus.
- S3. En tant que greffier, je veux que le jugement d'une traversée applique les six règles du clou niveau 1 en croisant la nature de la route avec le point fort (+4) ou la faiblesse (-4) de l'avatar choisi, afin que les soldes ne soient plus contestées.
- S4. En tant qu'équipe, nous voulons un jeu de démonstration (4 avatars/voies, 60 passeurs, 3 saisons, 30 routes, environ 600 traversées) généré avec une graine fixe, afin de montrer l'outil sans aucune donnée réelle.
- S5. En tant que greffier, je veux importer des passeurs depuis un fichier CSV (un seul fichier, pendant le sprint) et lire le rapport des lignes rejetées avec leur motif, afin de remplir le registre sans tout ressaisir.

Les libellés affichés du monde (noms des avatars, aptitudes, lieux, textes) se rangent dans un seul fichier, `lib/core/presentation/lexique.dart`. Le domaine ne connaît que les codes.

### À choisir pour commencer

1. En tant que greffier, je veux inscrire un passeur en lui attribuant un avatar parmi 4 personnages (`smolder_bravestone`, `mouse_finbar`, `ruby_roundhouse`, `shelly_oberon`), avec le souffle initial du rang 1, afin que son registre existe dès son arrivée au comptoir.
2. En tant que greffier, je veux ouvrir une route (nature du péril liée à l'une des 4 aptitudes : `force`, `agilite`, `intelligence`, `constructeur`, péril, usure, renom promis), afin que les traversées puissent être jugées contre une route connue.
3. En tant que greffier, je veux saisir l'éclat de la lune (dé) pour un passeur et une route et obtenir le total (incluant le bonus de +4 pour le point fort ou le malus de -4 pour la faiblesse) et le passage tenu ou rompu, afin que chaque traversée soit jugée de la même façon (règle 3).
4. En tant que greffier, je veux que l'éclat soit un entier de 1 à 20, qu'un éclat de 20 (pleine cendrelune) donne toujours un passage tenu (`tenue_pleine_lune`) et un éclat de 1 (lune noire) toujours un passage rompu (`rompue_lune_noire`), quel que soit le total, afin que les dénouements francs décident de l'issue (règle 2).
5. En tant que greffier, je veux qu'un passeur épuisé (souffle à 0) ne puisse pas être jugé et que l'usure du souffle soit appliquée avec un plancher à 0, afin que les soldes ne soient plus contestées (règles 1 et 4). Je veux aussi pouvoir accorder un repos à un passeur épuisé.
6. En tant que greffier, je veux que le renom soit cumulé et que le rang change aux seuils prévus, afin que l'on puisse expliquer pourquoi un passeur est à tel rang (règles 5 et 6).
7. En tant que passeur, je veux consulter ma fiche avec l'historique de mes traversées, mon avatar et mes aptitudes, afin de suivre mon souffle et mon rang. En tant que greffier, je veux voir quels passeurs sont épuisés et lesquels vont changer de rang.

## Roster des Personnages Jumanji & Détail des Aptitudes

Chaque avatar dispose d'un **Point Fort** (`+4` au total du jet sur les routes de même nature), d'une **Faiblesse** (`-4` au total du jet) et de 2 **Aptitudes Neutres** (`0`).

| Code Avatar | Personnage | Point Fort (+4) | Faiblesse (-4) | Aptitudes Neutres (0) | Description du profil |
|---|---|---|---|---|---|
| `smolder_bravestone` | **Dr. Smolder Bravestone** | `force` | `intelligence` | `agilite`, `constructeur` | Surpasse les obstacles physiques et les combats directs, mais éprouve des difficultés face aux énigmes complexes. |
| `mouse_finbar` | **Franklin "Mouse" Finbar** | `intelligence` | `force` | `agilite`, `constructeur` | Analyse la faune, la flore et les stratégies, mais manque de puissance physique brute. |
| `ruby_roundhouse` | **Ruby Roundhouse** | `agilite` | `constructeur` | `force`, `intelligence` | Excelle dans le franchissement d'obstacles, le sprint et l'esquive, mais est démunie face aux mécanismes à fabriquer. |
| `shelly_oberon` | **Prof. Shelly Oberon** | `constructeur` | `agilite` | `force`, `intelligence` | Décode les cartes, assemble les artefacts et structures, mais manque de souplesse et de vitesse sur le terrain. |

## Première user story conseillée

Story 3 de la liste « À choisir pour commencer », limitée au total et au passage (règle 3 de l'énoncé) avec la grille complète des aptitudes d'avatars Jumanji.

### Critères d'acceptation par personnage :

#### 1. Dr. Smolder Bravestone (Point fort: `force` / Faiblesse: `intelligence`)
- **Route de nature `force`** (péril 16, éclat 11, bonus rang 1 (+1)) : Total = 11 + 1 + 4 = 16 ≥ 16 $\rightarrow$ Passage tenu (`tenue`).
- **Route de nature `intelligence`** (péril 15, éclat 15, bonus rang 1 (+1)) : Total = 15 + 1 - 4 = 12 < 15 $\rightarrow$ Passage rompu (`rompue`).
- **Route de nature `agilite`** (péril 12, éclat 11, bonus rang 1 (+1)) : Total = 11 + 1 + 0 = 12 ≥ 12 $\rightarrow$ Passage tenu (`tenue`).

#### 2. Franklin "Mouse" Finbar (Point fort: `intelligence` / Faiblesse: `force`)
- **Route de nature `intelligence`** (péril 15, éclat 10, bonus rang 1 (+1)) : Total = 10 + 1 + 4 = 15 ≥ 15 $\rightarrow$ Passage tenu (`tenue`).
- **Route de nature `force`** (péril 14, éclat 16, bonus rang 1 (+1)) : Total = 16 + 1 - 4 = 13 < 14 $\rightarrow$ Passage rompu (`rompue`).
- **Route de nature `constructeur`** (péril 11, éclat 10, bonus rang 1 (+1)) : Total = 10 + 1 + 0 = 11 ≥ 11 $\rightarrow$ Passage tenu (`tenue`).

#### 3. Ruby Roundhouse (Point fort: `agilite` / Faiblesse: `constructeur`)
- **Route de nature `agilite`** (péril 17, éclat 12, bonus rang 1 (+1)) : Total = 12 + 1 + 4 = 17 ≥ 17 $\rightarrow$ Passage tenu (`tenue`).
- **Route de nature `constructeur`** (péril 13, éclat 15, bonus rang 1 (+1)) : Total = 15 + 1 - 4 = 12 < 13 $\rightarrow$ Passage rompu (`rompue`).
- **Route de nature `intelligence`** (péril 10, éclat 9, bonus rang 1 (+1)) : Total = 9 + 1 + 0 = 10 ≥ 10 $\rightarrow$ Passage tenu (`tenue`).

#### 4. Prof. Sheldon "Shelly" Oberon (Point fort: `constructeur` / Faiblesse: `agilite`)
- **Route de nature `constructeur`** (péril 18, éclat 13, bonus rang 1 (+1)) : Total = 13 + 1 + 4 = 18 ≥ 18 $\rightarrow$ Passage tenu (`tenue`).
- **Route de nature `agilite`** (péril 16, éclat 18, bonus rang 1 (+1)) : Total = 18 + 1 - 4 = 15 < 16 $\rightarrow$ Passage rompu (`rompue`).
- **Route de nature `force`** (péril 14, éclat 13, bonus rang 1 (+1)) : Total = 13 + 1 + 0 = 14 ≥ 14 $\rightarrow$ Passage tenu (`tenue`).

## Rôles dans l'équipe

| Rôle | Ce qu'il tient | Identifiant GitHub |
|---|---|---|
| Gardien produit et conformité | Ce fichier, `docs/monde.md`, les cas d'acceptation, la fiche de conformité | à compléter |
| Gardien des données | Modèle, migrations, seed, import CSV | à compléter |
| Gardien du harnais et de la CI | `AGENTS.md`, garde-fous de l'agent (permissions et hooks : `.claude/settings.json`, `.agents/hooks.json`), GitHub Actions, test d'architecture sur l'aléa | à compléter |
| Gardien conformité (équipe de 4 ou 5) | Fiche, pseudonymisation, originalité du monde, contact avec le RSSI | à compléter |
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
- Le monde est original : aucun nom, lieu ou créature repris d'une œuvre existante commercialisée sous marque déposée (seules les règles mécaniques sont adaptées).
- Aucune donnée réelle : le dépôt et le build web sont publics. Les pseudonymes d'utilisateurs sont supprimés ou anonymisés à la clôture de la saison.
- Une mise en usage réelle demanderait une nouvelle fiche de conformité et une nouvelle validation du RSSI.

## Décisions de l'équipe

- 04/12/2026 : Intégration globale du thème Jumanji avec système de choix de personnage à l'inscription (4 avatars) et formalisation de la grille d'aptitudes (Force, Agilité, Intelligence, Constructeur) attribuant le point fort (+4), la faiblesse (-4) et les aptitudes neutres (0) pour chaque membre du roster, accompagnée des cas d'acceptation unitaires pour chaque avatar.
