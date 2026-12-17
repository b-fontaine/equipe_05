// Tests du cas d'usage : inscrire le passeur choisi (la voie de la partie) au registre.
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:projet_fil_rouge/features/partie/domain/regles/exiger_passeur_choisi.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';
import 'package:projet_fil_rouge/features/traversees/domain/usecases/inscrire_passeur_choisi.dart';

import '../../../../helpers/fausses_pieces.dart';

void main() {
  late MockPartieRepository partie;
  late MockPasseursRepository passeurs;

  setUpAll(() => registerFallbackValue(Passeur.inscrire(Voie.lysande)));

  setUp(() {
    partie = MockPartieRepository();
    passeurs = MockPasseursRepository();
    when(() => passeurs.enregistrer(any())).thenAnswer(
      (invocation) async => invocation.positionalArguments.first as Passeur,
    );
  });

  test('inscrit un passeur de la voie choisie, au souffle de départ', () async {
    when(() => partie.passeurChoisi()).thenAnswer((_) async => Voie.corvin);

    final passeur = await InscrirePasseurChoisi(partie, passeurs)();

    expect(passeur.voie, Voie.corvin);
    expect(passeur.souffle, Passeur.souffleDeDepart);
    verify(() => passeurs.enregistrer(any())).called(1);
  });

  test('sans passeur choisi, AucunPasseurChoisi et rien n’est enregistré', () {
    when(() => partie.passeurChoisi()).thenAnswer((_) async => null);

    expect(
      () => InscrirePasseurChoisi(partie, passeurs)(),
      throwsA(isA<AucunPasseurChoisi>()),
    );
    verifyNever(() => passeurs.enregistrer(any()));
  });
}
