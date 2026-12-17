// Règle (story 1) : sans passeur choisi, on ne passe pas à l'interface suivante
// et aucune traversée ne peut être jugée.
import '../../../passeurs/domain/entities/voie.dart';

/// Erreur levée quand une action exige un passeur choisi et qu'aucun ne l'est.
class AucunPasseurChoisi implements Exception {
  const AucunPasseurChoisi();

  @override
  String toString() =>
      'Aucun passeur choisi : choisissez votre passeur avant de continuer.';
}

/// Renvoie le passeur choisi, ou lève [AucunPasseurChoisi] s'il n'y en a pas.
Voie exigerPasseurChoisi(Voie? choisi) {
  if (choisi == null) {
    throw const AucunPasseurChoisi();
  }
  return choisi;
}
