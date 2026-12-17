// Fiche d'un passeur : portrait, points forts, compétences et souffle. Toucher la fiche choisit le passeur.
import 'package:material_ui/material_ui.dart';

import '../../../core/presentation/lexique.dart';
import '../../passeurs/domain/entities/passeur.dart';
import '../../passeurs/domain/entities/voie.dart';
import '../../passeurs/domain/regles/profil_de_depart.dart';
import 'portrait_passeur.dart';

class FicheDePasseur extends StatelessWidget {
  const FicheDePasseur({
    super.key,
    required this.voie,
    required this.choisi,
    required this.onChoisir,
  });

  static const _niveauMax = 5;

  final Voie voie;
  final bool choisi;
  final VoidCallback onChoisir;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final competences = profilDeDepart(voie);
    return SizedBox(
      width: 220,
      child: Card(
        clipBehavior: .antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(16),
          side: BorderSide(
            color: choisi
                ? theme.colorScheme.primary
                : theme.colorScheme.outlineVariant,
            width: choisi ? 3 : 1,
          ),
        ),
        child: InkWell(
          onTap: onChoisir,
          child: Padding(
            padding: const .all(12),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Center(child: PortraitPasseur(voie: voie, taille: 120)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        libelleVoie(voie),
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    if (choisi)
                      Icon(
                        Icons.check_circle,
                        color: theme.colorScheme.primary,
                      ),
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      iconeDeClasse(voie),
                      size: 16,
                      color: theme.colorScheme.secondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      classeDuPasseur(voie),
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Points forts : ${pointsForts(voie)}',
                  style: theme.textTheme.bodySmall,
                ),
                Text(
                  'Point faible : ${pointFaible(voie)}',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                _Niveau('Agilité', competences.agilite),
                _Niveau('Force', competences.force),
                _Niveau('Intelligence', competences.intelligence),
                _Niveau('Discrétion', competences.discretion),
                const SizedBox(height: 8),
                Text(
                  'Souffle ${Passeur.souffleDeDepart}',
                  style: theme.textTheme.labelLarge,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Une compétence : son nom, son niveau et une jauge sur 5.
class _Niveau extends StatelessWidget {
  const _Niveau(this.nom, this.niveau);

  final String nom;
  final int niveau;

  @override
  Widget build(BuildContext context) {
    final couleur = Theme.of(context).colorScheme.primary;
    return Padding(
      padding: const .only(bottom: 4),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text('$nom $niveau', style: Theme.of(context).textTheme.bodySmall),
          ClipRRect(
            borderRadius: .circular(3),
            child: Stack(
              children: [
                Container(height: 6, color: couleur.withValues(alpha: 0.15)),
                FractionallySizedBox(
                  widthFactor: niveau / FicheDePasseur._niveauMax,
                  child: Container(height: 6, color: couleur),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Icône qui évoque la classe : bouclier, dague, arc ou étoiles de sortilège.
IconData iconeDeClasse(Voie voie) => switch (voie) {
  Voie.marrelin => Icons.shield,
  Voie.corvin => Icons.dark_mode,
  Voie.lysande => Icons.gps_fixed,
  Voie.ondineTallis => Icons.auto_awesome,
};
