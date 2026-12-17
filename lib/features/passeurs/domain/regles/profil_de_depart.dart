// Règle : profil de départ de chaque voie, tiré de la fiche des quatre passeurs (docs/fiches_personnages.md).
import '../entities/competences.dart';
import '../entities/voie.dart';

Competences profilDeDepart(Voie voie) => switch (voie) {
  Voie.marrelin => const Competences(
    agilite: 3,
    force: 5,
    intelligence: 2,
    discretion: 2,
  ),
  Voie.corvin => const Competences(
    agilite: 3,
    force: 2,
    intelligence: 2,
    discretion: 5,
  ),
  Voie.lysande => const Competences(
    agilite: 4,
    force: 3,
    intelligence: 2,
    discretion: 3,
  ),
  Voie.ondineTallis => const Competences(
    agilite: 2,
    force: 2,
    intelligence: 5,
    discretion: 3,
  ),
};
