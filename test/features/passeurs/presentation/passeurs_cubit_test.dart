// Tests du PasseursCubit (story 1) : charger le registre, puis inscrire un passeur d'une voie.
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
  const ruby = Passeur(
    id: 1,
    voie: Voie.ruby,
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

  setUpAll(() => registerFallbackValue(Passeur.inscrire(Voie.ruby)));

  setUp(() {
    repository = MockPasseursRepository();
    when(() => repository.tous()).thenAnswer((_) async => []);
    when(() => repository.enregistrer(any())).thenAnswer((_) async => ruby);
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
    setUp: () => when(() => repository.tous()).thenAnswer((_) async => [ruby]),
    build: construire,
    act: (cubit) => cubit.inscrire(Voie.ruby),
    expect: () => [
      const PasseursPret(passeurs: [ruby]),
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
