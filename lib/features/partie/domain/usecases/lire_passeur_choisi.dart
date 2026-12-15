// Cas d'usage : lire le passeur choisi pour la partie en cours, ou nul s'il n'y en a pas.
import '../../../passeurs/domain/entities/voie.dart';
import '../repositories/partie_repository.dart';

class LirePasseurChoisi {
  LirePasseurChoisi(this._partie);

  final PartieRepository _partie;

  Future<Voie?> call() => _partie.passeurChoisi();
}
