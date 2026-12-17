# Journal de l'équipe

Ce fichier garde la mémoire du projet : où l'on en est, ce que l'on a décidé et ce que l'on a appris. Il est écrit pour quelqu'un qui aurait tout oublié : vous dans quelques semaines, ou un coéquipier absent. Le gardien du harnais le tient à jour. Aucun nom complet, aucune adresse, aucune donnée réelle : le dépôt est public.

## État courant (16/12/2026, séance : règles du jeu et stories 1 et 2)
- Où on en est : équipe n°5, thème A (jeux de rôles). Les règles du jeu sont écrites dans `PROJET.md` et `docs/fiches_personnages.md`. Les stories 1 (choisir son passeur) et 2 (inscrire un passeur) sont codées et testées ; la base est en version 2 (table `passeurs`). PR #3 en attente de relecture ; la PR #2 est recouverte par la #3.
- Prochaine étape : story 4 (juger une traversée avec la règle 3 : éclat + bonus − malus), puis l'ouverture des routes (story 3).
- Commandes clés : flutter pub get · dart run build_runner build --delete-conflicting-outputs · flutter test · flutter run -d chrome.
- Décisions : voir ci-dessous et « Décisions de l'équipe » dans `PROJET.md` ; tout est validé avec le professeur.
- Reste à faire : faire fusionner la PR #3 et fermer la PR #2 ; préciser le rôle des voies pour les 60 passeurs de démonstration ; décider si l'inscription est réservée à un rôle (greffier).

## Décisions et apprentissages

Une entrée par décision ou par apprentissage : date, ce qui a été décidé ou appris, pourquoi.

- 16/12/2026 : univers original, quatre passeurs aux noms inventés (Dr Marrelin, Corvin, Lysande, Ondine Tallis), quatre compétences, rangs de 0 à 10. Pourquoi : le monde ne doit rien reprendre d'une œuvre existante et le dépôt est public.
- 16/12/2026 : règle 3 = éclat + niveau de la compétence bonus de la route − niveau de la compétence malus. Seuils d'expérience : le renom total pour un rang vaut 1,5 fois celui du rang précédent (100 pour le rang 1, 3 844 pour le rang 10).
- 16/12/2026 : le choix du passeur devient la story 1, l'inscription la story 2. Pourquoi : le joueur choisit son personnage avant tout le reste.
- 16/12/2026 : la règle « aucune donnée réelle, aucun secret, aucun nom de personne » est rétablie dans `AGENTS.md`. Pourquoi : les noms sont de nouveau inventés.
- 16/12/2026 : sous Windows, activer `git config --global core.longpaths true`, sinon le clone échoue sur les fichiers aux chemins trop longs.
