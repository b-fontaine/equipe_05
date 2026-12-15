// Libellés affichés du monde (noms des voies, etc.) : une seule fois, ici. Le domaine ne connaît que les codes.
import '../../features/passeurs/domain/entities/voie.dart';

/// Nom affiché d'une voie (passeur de départ).
String libelleVoie(Voie voie) => switch (voie) {
  Voie.bravestone => 'Dr Bravestone',
  Voie.finbar => 'Finbar',
  Voie.ruby => 'Ruby',
  Voie.shellyOberon => 'Shelly Oberon',
};
