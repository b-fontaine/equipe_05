// Contrat de la partie en cours : le passeur choisi par le joueur au début de la partie.
import '../../../passeurs/domain/entities/voie.dart';

abstract interface class PartieRepository {
  /// Remplace le passeur choisi par [voie] : un seul passeur à la fois.
  Future<void> choisirPasseur(Voie voie);

  /// Renvoie le passeur choisi, ou nul si le joueur n'en a pas encore choisi.
  Future<Voie?> passeurChoisi();
}
