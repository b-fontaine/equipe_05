// Cas d'usage (story 2) : inscrire un passeur d'une voie donnée, au souffle de départ.
import '../entities/passeur.dart';
import '../entities/voie.dart';
import '../repositories/passeurs_repository.dart';

class InscrirePasseur {
  InscrirePasseur(this._repository);

  final PasseursRepository _repository;

  /// Crée le passeur de [voie] au rang 0 et l'enregistre.
  Future<Passeur> call({required Voie voie}) =>
      _repository.enregistrer(Passeur.inscrire(voie));
}
