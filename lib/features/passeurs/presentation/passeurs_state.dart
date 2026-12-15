// États du registre des passeurs : ce que l'écran doit afficher à chaque instant.
import 'package:equatable/equatable.dart';

import '../domain/entities/passeur.dart';

sealed class PasseursState extends Equatable {
  const PasseursState();

  @override
  List<Object?> get props => [];
}

/// Le registre est en cours de lecture.
final class PasseursChargement extends PasseursState {
  const PasseursChargement();
}

/// Le registre est prêt : les passeurs inscrits, du plus ancien au plus récent.
final class PasseursPret extends PasseursState {
  const PasseursPret({required this.passeurs});

  final List<Passeur> passeurs;

  @override
  List<Object?> get props => [passeurs];
}

/// Une erreur inattendue empêche d'afficher le registre.
final class PasseursErreur extends PasseursState {
  const PasseursErreur(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
