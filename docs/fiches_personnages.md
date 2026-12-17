# Fiches personnages : les quatre passeurs de départ

Données fictives. Les noms sont des libellés : ils se rangent dans `lib/core/presentation/lexique.dart`, le domaine ne manipule que les codes.

## Règles

- **Départ** : rang 0. **Rang maximum** : 10.
- **Niveau** : de 1 à 5 au départ. Chaque passeur a **12 points** au total, répartis dans les quatre compétences.
- **Souffle** : **20 points** au départ, identiques pour tous les passeurs.
- **Progression** : chaque gain de rang ajoute +1 à chaque compétence et +2 au souffle. Au rang 10 : +10 dans chaque compétence et souffle 40.
- **Expérience (renom)** : seuils du tableau « Rangs et expérience » de [PROJET.md](../PROJET.md). Chaque seuil vaut 1,5 fois le précédent.
- **Règle 3** : le total d'une traversée = éclat + niveau dans la compétence bonus de la route − niveau dans sa compétence malus.

## Routes : bonus et malus (validés)

Chaque compétence est bonus une fois et malus une fois, et la paire d'une route n'a jamais la même compétence deux fois.

| Route | Bonus | Malus |
|---|---|---|
| Jungle profonde | Agilité | Intelligence |
| Faune sauvage | Force | Discrétion |
| Chasseurs de trésor | Intelligence | Force |
| Temple piégé | Discrétion | Agilité |

## Tableau récapitulatif (rang 0)

| Passeur (voie) | Classe | Agilité | Force | Intelligence | Discrétion | Total compétences | Souffle |
|---|---|---|---|---|---|---|---|
| Dr Marrelin | Guerrier | 3 | **5** | 2 | 2 | 12 | 20 |
| Corvin | Assassin | 3 | 2 | 2 | **5** | 12 | 20 |
| Lysande | Archère | **4** | 3 | 2 | 3 | 12 | 20 |
| Ondine Tallis | Mage | 2 | 2 | **5** | 3 | 12 | 20 |

---

## Fiche : Dr Marrelin

- **Classe** : Guerrier (libellé affiché, rangé dans `lexique.dart`)
- **Voie** : `marrelin`
- **Rang** : 0 · **Renom** : 0 · **Souffle** : 20
- **Compétence la plus haute** : force (5)
- **Points forts** : force et escalade.
- **Points faibles** : intelligence basse (2).

| Compétence | Niveau |
|---|---|
| Agilité | 3 |
| Force | 5 |
| Intelligence | 2 |
| Discrétion | 2 |

## Fiche : Corvin

- **Classe** : Assassin (libellé affiché, rangé dans `lexique.dart`)
- **Voie** : `corvin`
- **Rang** : 0 · **Renom** : 0 · **Souffle** : 20
- **Compétence la plus haute** : discrétion (5)
- **Points forts** : discrétion et coups précis.
- **Points faibles** : intelligence basse (2).

| Compétence | Niveau |
|---|---|
| Agilité | 3 |
| Force | 2 |
| Intelligence | 2 |
| Discrétion | 5 |

## Fiche : Lysande

- **Classe** : Archère (libellé affiché, rangé dans `lexique.dart`)
- **Voie** : `lysande`
- **Rang** : 0 · **Renom** : 0 · **Souffle** : 20
- **Compétence la plus haute** : agilité (4)
- **Points forts** : combat, souplesse et déplacement sans bruit.
- **Points faibles** : intelligence basse (2).

| Compétence | Niveau |
|---|---|
| Agilité | 4 |
| Force | 3 |
| Intelligence | 2 |
| Discrétion | 3 |

## Fiche : Ondine Tallis

- **Classe** : Mage (libellé affiché, rangé dans `lexique.dart`)
- **Voie** : `ondine_tallis`
- **Rang** : 0 · **Renom** : 0 · **Souffle** : 20
- **Compétence la plus haute** : intelligence (5)
- **Points forts** : cartographie et archéologie.
- **Points faibles** : peu d'endurance, peu fort (2).

| Compétence | Niveau |
|---|---|
| Agilité | 2 |
| Force | 2 |
| Intelligence | 5 |
| Discrétion | 3 |

---

## Points à trancher

- Aucun point en suspens : les routes et leurs paires bonus/malus ont été validées avec le professeur.
