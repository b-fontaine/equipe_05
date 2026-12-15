// États du choix du passeur : ce que la section doit afficher à chaque instant.
import 'package:equatable/equatable.dart';

import '../../passeurs/domain/entities/voie.dart';

sealed class PartieState extends Equatable {
  const PartieState();

  @override
  List<Object?> get props => [];
}

/// Le passeur choisi est en cours de lecture.
final class PartieChargement extends PartieState {
  const PartieChargement();
}

/// La section est prête : passeur choisi (ou nul) et éventuel message d'alerte.
final class PartiePrete extends PartieState {
  const PartiePrete({this.choisi, this.alerte});

  final Voie? choisi;
  final String? alerte;

  @override
  List<Object?> get props => [choisi, alerte];
}

/// Une erreur inattendue empêche d'afficher le choix.
final class PartieErreur extends PartieState {
  const PartieErreur(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
