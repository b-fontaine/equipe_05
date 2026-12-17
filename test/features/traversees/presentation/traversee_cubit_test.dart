// Tests du TraverseeCubit : charger le passeur en jeu, puis juger la lune (règles 1 et 2).
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/issue.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/verdict.dart';
import 'package:projet_fil_rouge/features/traversees/domain/usecases/inscrire_passeur_choisi.dart';
import 'package:projet_fil_rouge/features/traversees/domain/usecases/juger_la_lune.dart';
import 'package:projet_fil_rouge/features/traversees/domain/usecases/lire_passeur_en_jeu.dart';
import 'package:projet_fil_rouge/features/traversees/presentation/traversee_cubit.dart';
import 'package:projet_fil_rouge/features/traversees/presentation/traversee_state.dart';

import '../../../helpers/fausses_pieces.dart';

void main() {
  late MockPartieRepository partie;
  late MockPasseursRepository passeurs;

  final lysande = Passeur.inscrire(Voie.lysande);
  final epuise = Passeur(
    voie: Voie.lysande,
    rang: 0,
    renom: 0,
    souffle: 0,
    competences: lysande.competences,
  );

  void donner(List<Passeur> inscrits, {Voie? choisi = Voie.lysande}) {
    when(() => partie.passeurChoisi()).thenAnswer((_) async => choisi);
    when(() => passeurs.tous()).thenAnswer((_) async => inscrits);
  }

  setUp(() {
    partie = MockPartieRepository();
    passeurs = MockPasseursRepository();
  });

  TraverseeCubit construire() => TraverseeCubit(
    lirePasseurEnJeu: LirePasseurEnJeu(partie, passeurs),
    jugerLaLune: JugerLaLune(partie, passeurs),
    inscrirePasseurChoisi: InscrirePasseurChoisi(partie, passeurs),
  );

  blocTest<TraverseeCubit, TraverseeState>(
    'charger affiche le chargement, puis le passeur en jeu',
    setUp: () => donner([lysande]),
    build: construire,
    act: (cubit) => cubit.charger(),
    expect: () => [
      const TraverseeChargement(),
      TraverseePrete(passeur: lysande),
    ],
  );

  blocTest<TraverseeCubit, TraverseeState>(
    'charger sans passeur inscrit : prêt, sans passeur',
    setUp: () => donner([]),
    build: construire,
    act: (cubit) => cubit.charger(),
    expect: () => [const TraverseeChargement(), const TraverseePrete()],
  );

  blocTest<TraverseeCubit, TraverseeState>(
    'règle 2 : un éclat de 20 donne un verdict tenu_pleine_lune',
    setUp: () => donner([lysande]),
    build: construire,
    act: (cubit) => cubit.juger('20'),
    expect: () => [
      TraverseePrete(
        passeur: lysande,
        verdict: const Verdict(eclat: 20, issue: Issue.tenuePleineLune),
      ),
    ],
  );

  blocTest<TraverseeCubit, TraverseeState>(
    'règle 1 : un passeur épuisé est refusé, avec un message',
    setUp: () => donner([epuise]),
    build: construire,
    act: (cubit) => cubit.juger('20'),
    expect: () => [
      isA<TraverseePrete>()
          .having((e) => e.passeur, 'passeur', epuise)
          .having((e) => e.verdict, 'verdict', isNull)
          .having((e) => e.refus, 'refus', contains('épuisé')),
    ],
  );

  blocTest<TraverseeCubit, TraverseeState>(
    'une saisie qui n’est pas un nombre est refusée',
    setUp: () => donner([lysande]),
    build: construire,
    act: (cubit) => cubit.juger('abc'),
    expect: () => [
      isA<TraverseePrete>().having(
        (e) => e.refus,
        'refus',
        contains('entier de 1 à 20'),
      ),
    ],
  );

  blocTest<TraverseeCubit, TraverseeState>(
    'un éclat hors de 1 à 20 est refusé',
    setUp: () => donner([lysande]),
    build: construire,
    act: (cubit) => cubit.juger('21'),
    expect: () => [
      isA<TraverseePrete>().having(
        (e) => e.refus,
        'refus',
        contains('entier de 1 à 20'),
      ),
    ],
  );

  blocTest<TraverseeCubit, TraverseeState>(
    'sans passeur inscrit, le jugement est refusé',
    setUp: () => donner([]),
    build: construire,
    act: (cubit) => cubit.juger('20'),
    expect: () => [
      isA<TraverseePrete>().having((e) => e.refus, 'refus', contains('inscri')),
    ],
  );

  blocTest<TraverseeCubit, TraverseeState>(
    'inscrire enregistre le passeur choisi, puis l’affiche',
    setUp: () {
      registerFallbackValue(lysande);
      when(() => partie.passeurChoisi()).thenAnswer((_) async => Voie.lysande);
      when(() => passeurs.enregistrer(any())).thenAnswer((_) async => lysande);
      when(() => passeurs.tous()).thenAnswer((_) async => [lysande]);
    },
    build: construire,
    act: (cubit) => cubit.inscrire(),
    expect: () => [TraverseePrete(passeur: lysande)],
    verify: (_) => verify(() => passeurs.enregistrer(any())).called(1),
  );

  blocTest<TraverseeCubit, TraverseeState>(
    'inscrire sans passeur choisi affiche un refus',
    setUp: () => donner([], choisi: null),
    build: construire,
    act: (cubit) => cubit.inscrire(),
    expect: () => [
      isA<TraverseePrete>().having(
        (e) => e.refus,
        'refus',
        contains('Aucun passeur choisi'),
      ),
    ],
  );

  blocTest<TraverseeCubit, TraverseeState>(
    'une erreur de la base affiche un message d’erreur',
    setUp: () {
      when(() => partie.passeurChoisi()).thenThrow(Exception('indisponible'));
    },
    build: construire,
    act: (cubit) => cubit.charger(),
    expect: () => [const TraverseeChargement(), isA<TraverseeErreur>()],
  );
}
