// Tests du cas d'usage InscrirePasseur : le passeur est enregistré avec le profil de sa voie.
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/competences.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/usecases/inscrire_passeur.dart';

import '../../../../helpers/fausses_pieces.dart';

void main() {
  late MockPasseursRepository repository;

  const sauvegarde = Passeur(
    id: 1,
    voie: Voie.lysande,
    rang: 0,
    renom: 0,
    souffle: 20,
    competences: Competences(
      agilite: 4,
      force: 3,
      intelligence: 2,
      discretion: 3,
    ),
  );

  setUpAll(() => registerFallbackValue(Passeur.inscrire(Voie.lysande)));

  setUp(() {
    repository = MockPasseursRepository();
    when(() => repository.enregistrer(any()))
        .thenAnswer((_) async => sauvegarde);
  });

  test(
    'inscrire enregistre le passeur de la voie donnée et le renvoie',
    () async {
      final inscrire = InscrirePasseur(repository);

      final passeur = await inscrire(voie: Voie.lysande);

      expect(passeur, sauvegarde);
      verify(() => repository.enregistrer(Passeur.inscrire(Voie.lysande)))
          .called(1);
    },
  );
}
