// Tests de la story 1 : le joueur choisit un seul passeur ; le meneur est refusé et rien n'est choisi.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/roles/require_role.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';
import 'package:projet_fil_rouge/features/partie/data/partie_en_memoire.dart';
import 'package:projet_fil_rouge/features/partie/domain/usecases/choisir_passeur_de_la_partie.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';

void main() {
  late PartieEnMemoire partie;

  setUp(() => partie = PartieEnMemoire());

  test('au début, aucun passeur n’est choisi', () async {
    expect(await partie.passeurChoisi(), isNull);
  });

  test('le joueur choisit un passeur, gardé pour la partie', () async {
    final choisir = ChoisirPasseurDeLaPartie(
      partie,
      UtilisateurCourantSimule(role: Role.joueur),
    );

    await choisir(Voie.corvin);

    expect(await partie.passeurChoisi(), Voie.corvin);
  });

  test(
    'un second choix remplace le premier : un seul passeur à la fois',
    () async {
      final choisir = ChoisirPasseurDeLaPartie(
        partie,
        UtilisateurCourantSimule(role: Role.joueur),
      );

      await choisir(Voie.marrelin);
      await choisir(Voie.lysande);

      expect(await partie.passeurChoisi(), Voie.lysande);
    },
  );

  test('le meneur ne peut pas choisir : refus, et rien n’est choisi', () async {
    final choisir = ChoisirPasseurDeLaPartie(
      partie,
      UtilisateurCourantSimule(role: Role.meneur),
    );

    await expectLater(choisir(Voie.corvin), throwsA(isA<AccesRefuse>()));
    expect(await partie.passeurChoisi(), isNull);
  });
}
