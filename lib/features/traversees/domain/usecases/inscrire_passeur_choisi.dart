// Cas d'usage : inscrire au registre le passeur choisi par le joueur, au souffle de départ.
import '../../../partie/domain/regles/exiger_passeur_choisi.dart';
import '../../../partie/domain/repositories/partie_repository.dart';
import '../../../passeurs/domain/entities/passeur.dart';
import '../../../passeurs/domain/repositories/passeurs_repository.dart';

class InscrirePasseurChoisi {
  InscrirePasseurChoisi(this._partie, this._passeurs);

  final PartieRepository _partie;
  final PasseursRepository _passeurs;

  /// Inscrit un passeur de la voie choisie, ou lève [AucunPasseurChoisi].
  Future<Passeur> call() async {
    final voie = exigerPasseurChoisi(await _partie.passeurChoisi());
    return _passeurs.enregistrer(Passeur.inscrire(voie));
  }
}
