// Les quatre compétences d'un passeur, avec leur niveau. Entité pure, sans base ni écran.
import 'package:equatable/equatable.dart';

class Competences extends Equatable {
  const Competences({
    required this.agilite,
    required this.force,
    required this.intelligence,
    required this.discretion,
  });

  final int agilite;
  final int force;
  final int intelligence;
  final int discretion;

  /// Somme des quatre niveaux.
  int get total => agilite + force + intelligence + discretion;

  @override
  List<Object?> get props => [agilite, force, intelligence, discretion];
}
