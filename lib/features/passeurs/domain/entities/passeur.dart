// Entité Passeur : un passeur du registre, indépendant de l'écran et de la base.
import 'package:equatable/equatable.dart';

import 'competences.dart';
import 'voie.dart';
import '../regles/profil_de_depart.dart';

class Passeur extends Equatable {
  const Passeur({
    this.id,
    required this.voie,
    required this.rang,
    required this.renom,
    required this.souffle,
    required this.competences,
  });

  /// Souffle au départ : la même valeur pour tous les passeurs.
  static const souffleDeDepart = 20;

  /// Identifiant attribué par la base ; nul tant que le passeur n'est pas enregistré.
  final int? id;

  /// Voie du passeur, qui fixe son profil de départ.
  final Voie voie;

  /// Rang courant, de 0 à 10.
  final int rang;

  /// Renom cumulé (expérience).
  final int renom;

  /// Points de souffle restants.
  final int souffle;

  /// Niveaux dans les quatre compétences.
  final Competences competences;

  /// Inscrit un passeur d'une voie donnée : rang 0, renom 0, souffle de départ, profil de sa voie.
  factory Passeur.inscrire(Voie voie) => Passeur(
    voie: voie,
    rang: 0,
    renom: 0,
    souffle: souffleDeDepart,
    competences: profilDeDepart(voie),
  );

  @override
  List<Object?> get props => [id, voie, rang, renom, souffle, competences];
}
