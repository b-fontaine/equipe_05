// Cas d'usage : lire le registre des passeurs.
import '../entities/passeur.dart';
import '../repositories/passeurs_repository.dart';

class LirePasseurs {
  LirePasseurs(this._repository);

  final PasseursRepository _repository;

  Future<List<Passeur>> call() => _repository.tous();
}
