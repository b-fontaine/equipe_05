// Tests de la règle de la story 1 : sans passeur choisi, aucune traversée ne peut être jugée.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/partie/domain/regles/exiger_passeur_choisi.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';

void main() {
  test('sans passeur choisi, la règle lève AucunPasseurChoisi', () {
    expect(() => exigerPasseurChoisi(null), throwsA(isA<AucunPasseurChoisi>()));
  });

  test('le message demande de choisir un passeur avant de continuer', () {
    expect(
      const AucunPasseurChoisi().toString(),
      contains('choisissez votre passeur avant de continuer'),
    );
  });

  test('avec un passeur choisi, la règle renvoie ce passeur', () {
    expect(exigerPasseurChoisi(Voie.lysande), Voie.lysande);
  });
}
