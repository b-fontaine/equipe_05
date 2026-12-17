// Règle 2 : un éclat de 20 donne toujours un passage tenu, un éclat de 1 toujours rompu.
import '../entities/issue.dart';

/// Erreur levée quand l'éclat n'est pas un entier de 1 à 20.
class EclatInvalide implements Exception {
  const EclatInvalide();

  @override
  String toString() => 'Éclat invalide : saisissez un entier de 1 à 20.';
}

/// Issue imposée par l'éclat [eclat] : lune franche (20 ou 1), sinon nul (règle 3).
/// Lève [EclatInvalide] si [eclat] n'est pas compris entre 1 et 20.
Issue? issueLuneFranche(int eclat) {
  if (eclat < 1 || eclat > 20) {
    throw const EclatInvalide();
  }
  return switch (eclat) {
    20 => Issue.tenuePleineLune,
    1 => Issue.rompueLuneNoire,
    _ => null,
  };
}
