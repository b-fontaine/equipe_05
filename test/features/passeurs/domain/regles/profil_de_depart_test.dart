// Tests du profil de départ : chaque passeur a 12 points de compétence, répartis comme dans la fiche.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/competences.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/regles/profil_de_depart.dart';

void main() {
  final attendus = <Voie, Competences>{
    Voie.marrelin: const Competences(
      agilite: 3,
      force: 5,
      intelligence: 2,
      discretion: 2,
    ),
    Voie.corvin: const Competences(
      agilite: 3,
      force: 2,
      intelligence: 2,
      discretion: 5,
    ),
    Voie.lysande: const Competences(
      agilite: 4,
      force: 3,
      intelligence: 2,
      discretion: 3,
    ),
    Voie.ondineTallis: const Competences(
      agilite: 2,
      force: 2,
      intelligence: 5,
      discretion: 3,
    ),
  };

  for (final entree in attendus.entries) {
    test('profil de départ de ${entree.key.code} conforme à la fiche', () {
      expect(profilDeDepart(entree.key), entree.value);
    });
  }

  test('chaque passeur de départ a 12 points de compétence', () {
    for (final voie in Voie.values) {
      expect(profilDeDepart(voie).total, 12, reason: voie.code);
    }
  });
}
