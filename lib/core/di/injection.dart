// Annuaire get_it : seul endroit où l'on enregistre les pièces de l'application.
import 'package:get_it/get_it.dart';

import '../../features/jets/data/jets_repository_drift.dart';
import '../../features/jets/data/source_de_hasard_aleatoire.dart';
import '../../features/jets/domain/repositories/jets_repository.dart';
import '../../features/jets/domain/services/source_de_hasard.dart';
import '../../features/jets/domain/usecases/lancer_un_de.dart';
import '../../features/jets/domain/usecases/lire_historique.dart';
import '../../features/jets/domain/usecases/vider_historique.dart';
import '../../features/jets/presentation/jets_cubit.dart';
import '../../features/partie/data/partie_en_memoire.dart';
import '../../features/partie/domain/repositories/partie_repository.dart';
import '../../features/partie/domain/usecases/choisir_passeur_de_la_partie.dart';
import '../../features/partie/domain/usecases/lire_passeur_choisi.dart';
import '../../features/partie/presentation/partie_cubit.dart';
import '../../features/passeurs/data/passeurs_repository_drift.dart';
import '../../features/passeurs/domain/repositories/passeurs_repository.dart';
import '../../features/passeurs/domain/usecases/inscrire_passeur.dart';
import '../../features/passeurs/domain/usecases/lire_passeurs.dart';
import '../../features/passeurs/presentation/passeurs_cubit.dart';
import '../../features/traversees/domain/usecases/inscrire_passeur_choisi.dart';
import '../../features/traversees/domain/usecases/juger_la_lune.dart';
import '../../features/traversees/domain/usecases/lire_passeur_en_jeu.dart';
import '../../features/traversees/presentation/traversee_cubit.dart';
import '../data/base_de_donnees.dart';
import '../data/horloge_systeme.dart';
import '../domain/roles/utilisateur_courant.dart';
import '../domain/services/horloge.dart';
import '../presentation/role_cubit.dart';

final sl = GetIt.instance;

/// Enregistre toutes les pièces. Les tests peuvent fournir leur base et leur hasard.
void configurerDependances({BaseDeDonnees? base, SourceDeHasard? hasard}) {
  // Commun : base de données, horloge et utilisateur courant simulé.
  sl.registerLazySingleton<BaseDeDonnees>(
    () => base ?? BaseDeDonnees(),
    dispose: (b) => b.close(),
  );
  sl.registerLazySingleton<Horloge>(HorlogeSysteme.new);
  sl.registerLazySingleton<UtilisateurCourantSimule>(
    UtilisateurCourantSimule.new,
  );
  // Le même objet, vu sous son contrat : le domaine ne connaît que UtilisateurCourant.
  sl.registerLazySingleton<UtilisateurCourant>(
    sl.get<UtilisateurCourantSimule>,
  );
  sl.registerFactory<RoleCubit>(() => RoleCubit(sl()));

  // Feature jets : data, puis domain, puis presentation.
  sl.registerLazySingleton<SourceDeHasard>(
    () => hasard ?? SourceDeHasardAleatoire(),
  );
  sl.registerLazySingleton<JetsRepository>(() => JetsRepositoryDrift(sl()));
  sl.registerFactory<LancerUnDe>(() => LancerUnDe(sl(), sl(), sl()));
  sl.registerFactory<LireHistorique>(() => LireHistorique(sl()));
  sl.registerFactory<ViderHistorique>(() => ViderHistorique(sl(), sl()));
  sl.registerFactory<JetsCubit>(
    () => JetsCubit(
      lancerUnDe: sl(),
      lireHistorique: sl(),
      viderHistorique: sl(),
    ),
  );

  // Feature passeurs (story 2) : data, puis domain.
  sl.registerLazySingleton<PasseursRepository>(
    () => PasseursRepositoryDrift(sl()),
  );
  sl.registerFactory<InscrirePasseur>(() => InscrirePasseur(sl()));
  sl.registerFactory<LirePasseurs>(() => LirePasseurs(sl()));
  sl.registerFactory<PasseursCubit>(
    () => PasseursCubit(inscrirePasseur: sl(), lirePasseurs: sl()),
  );

  // Feature partie (story 1) : data, puis domain.
  sl.registerLazySingleton<PartieRepository>(PartieEnMemoire.new);
  sl.registerFactory<ChoisirPasseurDeLaPartie>(
    () => ChoisirPasseurDeLaPartie(sl(), sl()),
  );
  sl.registerFactory<LirePasseurChoisi>(() => LirePasseurChoisi(sl()));
  sl.registerFactory<PartieCubit>(
    () => PartieCubit(choisirPasseurDeLaPartie: sl(), lirePasseurChoisi: sl()),
  );

  // Feature traversees (règles 1 et 2) : domain, puis presentation.
  sl.registerFactory<LirePasseurEnJeu>(() => LirePasseurEnJeu(sl(), sl()));
  sl.registerFactory<JugerLaLune>(() => JugerLaLune(sl(), sl()));
  sl.registerFactory<InscrirePasseurChoisi>(
    () => InscrirePasseurChoisi(sl(), sl()),
  );
  sl.registerFactory<TraverseeCubit>(
    () => TraverseeCubit(
      lirePasseurEnJeu: sl(),
      jugerLaLune: sl(),
      inscrirePasseurChoisi: sl(),
    ),
  );
}
