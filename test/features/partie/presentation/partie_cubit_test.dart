// Tests du PartieCubit (story 9) : le joueur choisit son passeur ; le meneur voit le refus.
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';
import 'package:projet_fil_rouge/features/partie/data/partie_en_memoire.dart';
import 'package:projet_fil_rouge/features/partie/domain/usecases/choisir_passeur_de_la_partie.dart';
import 'package:projet_fil_rouge/features/partie/domain/usecases/lire_passeur_choisi.dart';
import 'package:projet_fil_rouge/features/partie/presentation/partie_cubit.dart';
import 'package:projet_fil_rouge/features/partie/presentation/partie_state.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';

void main() {
  late PartieEnMemoire partie;

  setUp(() => partie = PartieEnMemoire());

  PartieCubit construire(Role role) => PartieCubit(
    choisirPasseurDeLaPartie: ChoisirPasseurDeLaPartie(
      partie,
      UtilisateurCourantSimule(role: role),
    ),
    lirePasseurChoisi: LirePasseurChoisi(partie),
  );

  blocTest<PartieCubit, PartieState>(
    'charger affiche le chargement, puis aucun passeur choisi',
    build: () => construire(Role.joueur),
    act: (cubit) => cubit.charger(),
    expect: () => [const PartieChargement(), const PartiePrete()],
  );

  blocTest<PartieCubit, PartieState>(
    'le joueur choisit un passeur, affiché comme choisi',
    build: () => construire(Role.joueur),
    act: (cubit) => cubit.choisir(Voie.finbar),
    expect: () => [const PartiePrete(choisi: Voie.finbar)],
  );

  blocTest<PartieCubit, PartieState>(
    'le meneur voit le refus, et aucun passeur n’est choisi',
    build: () => construire(Role.meneur),
    seed: () => const PartiePrete(),
    act: (cubit) => cubit.choisir(Voie.finbar),
    expect: () => [
      isA<PartiePrete>()
          .having((s) => s.choisi, 'choisi', isNull)
          .having((s) => s.alerte, 'alerte', contains('Accès refusé')),
    ],
  );

  blocTest<PartieCubit, PartieState>(
    'un second refus identique affiche de nouveau l’alerte',
    build: () => construire(Role.meneur),
    seed: () => const PartiePrete(),
    act: (cubit) async {
      await cubit.choisir(Voie.finbar);
      await cubit.choisir(Voie.finbar);
    },
    expect: () => [
      isA<PartiePrete>().having((s) => s.alerte, 'alerte', isNotNull),
      const PartiePrete(),
      isA<PartiePrete>().having((s) => s.alerte, 'alerte', isNotNull),
    ],
  );
}
