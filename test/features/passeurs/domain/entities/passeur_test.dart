// Tests de l'entité Passeur : inscription au rang 0, souffle de départ commun, profil de la voie.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/competences.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';

void main() {
  test(
    'inscrire un passeur le place au rang 0, renom 0, souffle de départ',
    () {
      final passeur = Passeur.inscrire(Voie.bravestone);

      expect(passeur.voie, Voie.bravestone);
      expect(passeur.rang, 0);
      expect(passeur.renom, 0);
      expect(passeur.souffle, 20);
      expect(Passeur.souffleDeDepart, 20);
    },
  );

  test('le passeur inscrit reçoit le profil de départ de sa voie', () {
    expect(
      Passeur.inscrire(Voie.bravestone).competences,
      const Competences(agilite: 3, force: 5, intelligence: 2, discretion: 2),
    );
  });

  test('les quatre voies portent les codes du domaine', () {
    expect(Voie.values.map((v) => v.code), [
      'bravestone',
      'finbar',
      'ruby',
      'shelly_oberon',
    ]);
  });
}
