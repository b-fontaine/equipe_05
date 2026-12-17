// États de l'écran « Juger une traversée » : ce qu'il doit afficher à chaque instant.
import 'package:equatable/equatable.dart';

import '../../passeurs/domain/entities/passeur.dart';
import '../domain/entities/verdict.dart';

sealed class TraverseeState extends Equatable {
  const TraverseeState();

  @override
  List<Object?> get props => [];
}

/// Le passeur en jeu est en cours de lecture.
final class TraverseeChargement extends TraverseeState {
  const TraverseeChargement();
}

/// L'écran est prêt : passeur en jeu (ou nul), dernier verdict ou dernier refus.
final class TraverseePrete extends TraverseeState {
  const TraverseePrete({this.passeur, this.verdict, this.refus});

  final Passeur? passeur;
  final Verdict? verdict;

  /// Message de la règle qui a refusé le jugement, ou nul.
  final String? refus;

  @override
  List<Object?> get props => [passeur, verdict, refus];
}

/// Une erreur inattendue empêche d'afficher l'écran.
final class TraverseeErreur extends TraverseeState {
  const TraverseeErreur(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
