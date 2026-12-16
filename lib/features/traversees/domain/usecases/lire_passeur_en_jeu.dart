// Cas d'usage : lire le passeur en jeu (dernier inscrit de la voie choisie), ou nul.
import '../../../partie/domain/repositories/partie_repository.dart';
import '../../../passeurs/domain/entities/passeur.dart';
import '../../../passeurs/domain/repositories/passeurs_repository.dart';
import '../regles/passeur_en_jeu.dart';

class LirePasseurEnJeu {
  LirePasseurEnJeu(this._partie, this._passeurs);

  final PartieRepository _partie;
  final PasseursRepository _passeurs;

  Future<Passeur?> call() async =>
      passeurEnJeu(await _partie.passeurChoisi(), await _passeurs.tous());
}
