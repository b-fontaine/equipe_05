// Règle (story 1) : sans passeur choisi, aucune traversée ne peut être jugée.
import '../../../passeurs/domain/entities/voie.dart';

/// Erreur levée quand une action exige un passeur choisi et qu'aucun ne l'est.
class AucunPasseurChoisi implements Exception {
  const AucunPasseurChoisi();

  @override
  String toString() =>
      'Aucun passeur choisi : la traversée ne peut pas être jugée.';
}

/// Renvoie le passeur choisi, ou lève [AucunPasseurChoisi] s'il n'y en a pas.
Voie exigerPasseurChoisi(Voie? choisi) {
  if (choisi == null) {
    throw const AucunPasseurChoisi();
  }
  return choisi;
}
