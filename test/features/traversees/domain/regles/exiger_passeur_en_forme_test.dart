// Tests de la règle 1 : un passeur épuisé (souffle à 0) ne peut pas être jugé.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/exiger_passeur_en_forme.dart';

void main() {
  final enForme = Passeur.inscrire(Voie.lysande);

  test('un passeur au souffle de départ peut être jugé', () {
    expect(exigerPasseurEnForme(enForme), enForme);
  });

  test('un passeur à 1 de souffle peut encore être jugé', () {
    final presqueEpuise = Passeur(
      voie: Voie.lysande,
      rang: 0,
      renom: 0,
      souffle: 1,
      competences: enForme.competences,
    );
    expect(exigerPasseurEnForme(presqueEpuise), presqueEpuise);
  });

  test('un passeur à 0 de souffle est refusé : PasseurEpuise', () {
    final epuise = Passeur(
      voie: Voie.lysande,
      rang: 0,
      renom: 0,
      souffle: 0,
      competences: enForme.competences,
    );
    expect(() => exigerPasseurEnForme(epuise), throwsA(isA<PasseurEpuise>()));
  });

  test('le message dit que le passeur est épuisé', () {
    expect(const PasseurEpuise().toString(), contains('épuisé'));
  });
}
