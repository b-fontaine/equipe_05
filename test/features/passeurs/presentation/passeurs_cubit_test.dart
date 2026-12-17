// Tests du PasseursCubit (story 2) : charger le registre, puis inscrire un passeur d'une voie.
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/competences.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/usecases/inscrire_passeur.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/usecases/lire_passeurs.dart';
import 'package:projet_fil_rouge/features/passeurs/presentation/passeurs_cubit.dart';
import 'package:projet_fil_rouge/features/passeurs/presentation/passeurs_state.dart';

import '../../../helpers/fausses_pieces.dart';

void main() {
  const lysande = Passeur(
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
  late MockPasseursRepository repository;

  setUpAll(() => registerFallbackValue(Passeur.inscrire(Voie.lysande)));

  setUp(() {
    repository = MockPasseursRepository();
    when(() => repository.tous()).thenAnswer((_) async => []);
    when(() => repository.enregistrer(any())).thenAnswer((_) async => lysande);
  });

  PasseursCubit construire() => PasseursCubit(
    inscrirePasseur: InscrirePasseur(repository),
    lirePasseurs: LirePasseurs(repository),
  );

  blocTest<PasseursCubit, PasseursState>(
    'charger affiche le chargement, puis le registre vide',
    build: construire,
    act: (cubit) => cubit.charger(),
    expect: () => [
      const PasseursChargement(),
      const PasseursPret(passeurs: []),
    ],
  );

  blocTest<PasseursCubit, PasseursState>(
    'inscrire ajoute le passeur de la voie au registre affiché',
    setUp: () =>
        when(() => repository.tous()).thenAnswer((_) async => [lysande]),
    build: construire,
    act: (cubit) => cubit.inscrire(Voie.lysande),
    expect: () => [
      const PasseursPret(passeurs: [lysande]),
    ],
    verify: (_) => verify(() => repository.enregistrer(any())).called(1),
  );

  blocTest<PasseursCubit, PasseursState>(
    'une erreur de la base affiche un message d’erreur',
    setUp: () =>
        when(() => repository.tous()).thenThrow(Exception('base indisponible')),
    build: construire,
    act: (cubit) => cubit.charger(),
    expect: () => [const PasseursChargement(), isA<PasseursErreur>()],
  );
}
