// Le passeur en jeu : le dernier inscrit de la voie choisie par le joueur.
import '../../../passeurs/domain/entities/passeur.dart';
import '../../../passeurs/domain/entities/voie.dart';

/// Renvoie le passeur inscrit le plus récent de la voie [choisie], ou nul s'il n'y en a pas.
Passeur? passeurEnJeu(Voie? choisie, List<Passeur> inscrits) {
  if (choisie == null) {
    return null;
  }
  for (final passeur in inscrits.reversed) {
    if (passeur.voie == choisie) {
      return passeur;
    }
  }
  return null;
}
