// Cas d'usage protégé (story 9) : seul le joueur choisit le passeur de la partie.
import '../../../../core/domain/roles/require_role.dart';
import '../../../../core/domain/roles/role.dart';
import '../../../../core/domain/roles/utilisateur_courant.dart';
import '../../../passeurs/domain/entities/voie.dart';
import '../repositories/partie_repository.dart';

class ChoisirPasseurDeLaPartie {
  ChoisirPasseurDeLaPartie(this._partie, this._utilisateur);

  static const garde = RequireRole({Role.joueur});

  final PartieRepository _partie;
  final UtilisateurCourant _utilisateur;

  /// Choisit le passeur [voie] pour la partie, ou lève [AccesRefuse] si le rôle n'est pas joueur.
  Future<void> call(Voie voie) async {
    garde.verifier(_utilisateur);
    await _partie.choisirPasseur(voie);
  }
}
