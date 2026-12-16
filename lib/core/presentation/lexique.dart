// Libellés affichés du monde (noms des voies, etc.) : une seule fois, ici. Le domaine ne connaît que les codes.
import '../../features/passeurs/domain/entities/voie.dart';
import '../../features/traversees/domain/entities/issue.dart';
import '../../features/traversees/domain/entities/verdict.dart';

/// Nom affiché d'une voie (passeur de départ).
String libelleVoie(Voie voie) => switch (voie) {
  Voie.marrelin => 'Dr Marrelin',
  Voie.corvin => 'Corvin',
  Voie.lysande => 'Lysande',
  Voie.ondineTallis => 'Ondine Tallis',
};

/// Texte affiché pour le verdict d'une lune : lune franche (règle 2) ou renvoi à la règle 3.
String libelleVerdict(Verdict verdict) => switch (verdict.issue) {
  Issue.tenuePleineLune =>
    'Pleine cendrelune : passage tenu (${Issue.tenuePleineLune.code})',
  Issue.rompueLuneNoire =>
    'Lune noire : passage rompu (${Issue.rompueLuneNoire.code})',
  null =>
    'Éclat ${verdict.eclat} : l’issue dépend du total (règle 3, pas encore disponible).',
};
