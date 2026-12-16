// Tests : le passeur en jeu est le dernier inscrit de la voie choisie.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/competences.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/passeur_en_jeu.dart';

void main() {
  Passeur inscrit(int id, Voie voie) => Passeur(
    id: id,
    voie: voie,
    rang: 0,
    renom: 0,
    souffle: 20,
    competences: const Competences(
      agilite: 1,
      force: 1,
      intelligence: 1,
      discretion: 1,
    ),
  );

  test('sans voie choisie, il n’y a pas de passeur en jeu', () {
    expect(passeurEnJeu(null, [inscrit(1, Voie.corvin)]), isNull);
  });

  test(
    'sans passeur inscrit de la voie choisie, il n’y a pas de passeur en jeu',
    () {
      expect(passeurEnJeu(Voie.lysande, [inscrit(1, Voie.corvin)]), isNull);
    },
  );

  test('plusieurs inscrits de la voie : le plus récent est en jeu', () {
    final liste = [
      inscrit(1, Voie.lysande),
      inscrit(2, Voie.corvin),
      inscrit(3, Voie.lysande),
    ];
    expect(passeurEnJeu(Voie.lysande, liste)?.id, 3);
  });
}
