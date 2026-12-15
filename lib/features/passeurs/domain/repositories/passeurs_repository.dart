// Contrat d'accès aux passeurs : le domaine dit ce dont il a besoin, la couche data dit comment.
import '../entities/passeur.dart';

abstract interface class PasseursRepository {
  /// Enregistre un passeur et le renvoie avec son identifiant.
  Future<Passeur> enregistrer(Passeur passeur);

  /// Renvoie tous les passeurs enregistrés.
  Future<List<Passeur>> tous();
}
