// Cas d'usage : juger la lune d'un passeur. Règle 1 (passeur épuisé), puis règle 2 (lunes franches).
import '../../../partie/domain/regles/exiger_passeur_choisi.dart';
import '../../../partie/domain/repositories/partie_repository.dart';
import '../../../passeurs/domain/repositories/passeurs_repository.dart';
import '../entities/verdict.dart';
import '../regles/exiger_passeur_en_forme.dart';
import '../regles/issue_lune_franche.dart';
import '../regles/passeur_en_jeu.dart';

/// Erreur levée quand le passeur choisi n'est pas encore inscrit au registre.
class AucunPasseurInscrit implements Exception {
  const AucunPasseurInscrit();

  @override
  String toString() =>
      'Aucun passeur inscrit pour la voie choisie : inscrivez-le au registre avant de juger.';
}

class JugerLaLune {
  JugerLaLune(this._partie, this._passeurs);

  final PartieRepository _partie;
  final PasseursRepository _passeurs;

  /// Juge l'éclat [eclat] pour le passeur en jeu.
  /// Lève [AucunPasseurChoisi], [AucunPasseurInscrit], [PasseurEpuise] ou [EclatInvalide].
  Future<Verdict> call(int eclat) async {
    final voie = exigerPasseurChoisi(await _partie.passeurChoisi());
    final passeur = passeurEnJeu(voie, await _passeurs.tous());
    if (passeur == null) {
      throw const AucunPasseurInscrit();
    }
    exigerPasseurEnForme(passeur);
    return Verdict(eclat: eclat, issue: issueLuneFranche(eclat));
  }
}
