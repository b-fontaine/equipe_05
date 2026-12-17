// Portrait d'un passeur : image du paquet de portraits (voir assets/portraits/CREDITS.md),
// recadrée sur le buste et posée sur un fond propre à sa classe.
import 'package:material_ui/material_ui.dart';

import '../../../core/presentation/lexique.dart';
import '../../passeurs/domain/entities/voie.dart';

/// Chemin de l'image d'un passeur dans les ressources du projet.
String cheminDuPortrait(Voie voie) => switch (voie) {
  Voie.marrelin => 'assets/portraits/guerrier.png',
  Voie.corvin => 'assets/portraits/assassin.png',
  Voie.lysande => 'assets/portraits/archer.png',
  Voie.ondineTallis => 'assets/portraits/mage.png',
};

/// Couleur de fond du portrait, une par classe, assortie au thème parchemin.
Color fondDuPortrait(Voie voie) => switch (voie) {
  Voie.marrelin => const Color(0xFFC9A66B),
  Voie.corvin => const Color(0xFF4A5868),
  Voie.lysande => const Color(0xFF7FAE8E),
  Voie.ondineTallis => const Color(0xFFB7A4D6),
};

class PortraitPasseur extends StatelessWidget {
  const PortraitPasseur({super.key, required this.voie, this.taille = 120});

  /// Part de l'image conservée, en largeur comme en hauteur : du sommet de la tête à la poitrine.
  static const _part = 0.46;

  /// Taille d'origine des images : le recadrage est ramené à [taille] par FittedBox.
  static const _tailleImage = 1280.0;

  final Voie voie;
  final double taille;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      image: true,
      label: 'Portrait de ${libelleVoie(voie)}',
      child: ExcludeSemantics(
        child: SizedBox(
          width: taille,
          height: taille,
          child: ClipRRect(
            borderRadius: .circular(taille * 0.13),
            child: ColoredBox(
              color: fondDuPortrait(voie),
              child: FittedBox(
                fit: BoxFit.cover,
                child: ClipRect(
                  child: Align(
                    alignment: Alignment.topCenter,
                    widthFactor: _part,
                    heightFactor: _part,
                    child: Image.asset(
                      cheminDuPortrait(voie),
                      width: _tailleImage,
                      height: _tailleImage,
                      filterQuality: FilterQuality.medium,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
