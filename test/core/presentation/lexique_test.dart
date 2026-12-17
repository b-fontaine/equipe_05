// Tests du lexique : fiches et histoire des passeurs, libellés du monde.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/presentation/lexique.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';

void main() {
  test('chaque passeur a des points forts et un point faible affichés', () {
    for (final voie in Voie.values) {
      expect(pointsForts(voie), isNotEmpty, reason: voie.code);
      expect(pointFaible(voie), isNotEmpty, reason: voie.code);
    }
  });

  test(
    'l’histoire de chaque passeur cite son nom et les Marches de Cendrelune',
    () {
      final textes = <String>{};
      for (final voie in Voie.values) {
        final histoire = histoireDuPasseur(voie);
        expect(histoire, contains(libelleVoie(voie)));
        expect(histoire, contains('Marches de Cendrelune'));
        textes.add(histoire);
      }
      expect(
        textes.length,
        Voie.values.length,
        reason: 'une histoire par passeur',
      );
    },
  );

  test('le prologue commun présente le comptoir et la lune', () {
    expect(prologueDuJeu, contains('comptoir'));
    expect(prologueDuJeu, contains('lune'));
  });

  test('chaque passeur a sa classe d’aventurier', () {
    expect(classeDuPasseur(Voie.marrelin), 'Guerrier');
    expect(classeDuPasseur(Voie.lysande), 'Archère');
    expect(classeDuPasseur(Voie.ondineTallis), 'Mage');
    expect(classeDuPasseur(Voie.corvin), 'Assassin');
  });

  test('l’histoire de chaque passeur évoque sa classe', () {
    expect(histoireDuPasseur(Voie.marrelin), contains('guerrier'));
    expect(histoireDuPasseur(Voie.lysande), contains('archère'));
    expect(histoireDuPasseur(Voie.ondineTallis), contains('mage'));
    expect(histoireDuPasseur(Voie.corvin), contains('assassin'));
  });
}
