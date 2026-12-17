// Règle 1 : un passeur épuisé (souffle à 0) ne peut pas être jugé.
import '../../../passeurs/domain/entities/passeur.dart';

/// Erreur levée quand on veut juger un passeur dont le souffle est à 0.
class PasseurEpuise implements Exception {
  const PasseurEpuise();

  @override
  String toString() =>
      'Passeur épuisé : il ne peut pas être jugé tant qu’il n’a pas repris son souffle.';
}

/// Renvoie [passeur], ou lève [PasseurEpuise] si son souffle est à 0.
Passeur exigerPasseurEnForme(Passeur passeur) {
  if (passeur.souffle <= 0) {
    throw const PasseurEpuise();
  }
  return passeur;
}
