// Prologue : l'histoire du jeu se lance après le choix du passeur, puis on entre dans les traversées.
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/injection.dart';
import '../../../core/presentation/lexique.dart';
import '../../../core/presentation/selecteur_de_role.dart';
import '../../passeurs/domain/entities/voie.dart';
import '../../traversees/presentation/traversee_cubit.dart';
import '../../traversees/presentation/traversee_page.dart';
import 'portrait_passeur.dart';

class ProloguePage extends StatelessWidget {
  const ProloguePage({super.key, required this.voie});

  /// Le passeur choisi, dont on raconte le début d'histoire.
  final Voie voie;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => Navigator.of(context).maybePop()),
        title: const Text('Prologue'),
        actions: const [
          Padding(padding: .symmetric(horizontal: 8), child: SelecteurDeRole()),
        ],
      ),
      // Le bouton reste visible en bas, même quand le texte oblige à défiler.
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const .all(16),
          child: Align(
            alignment: Alignment.centerLeft,
            heightFactor: 1,
            child: FilledButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  // Cubit créé à l'ouverture : il relit le passeur en jeu à chaque visite.
                  builder: (_) => BlocProvider(
                    create: (_) => sl<TraverseeCubit>()..charger(),
                    child: const TraversePage(),
                  ),
                ),
              ),
              child: const Text('Entrer dans les Marches'),
            ),
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const .all(24),
            children: [
              Center(child: PortraitPasseur(voie: voie, taille: 160)),
              const SizedBox(height: 16),
              Text(libelleVoie(voie), style: theme.textTheme.headlineMedium),
              Text(
                classeDuPasseur(voie),
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.secondary,
                ),
              ),
              const SizedBox(height: 12),
              Text(histoireDuPasseur(voie), style: theme.textTheme.bodyLarge),
              const SizedBox(height: 16),
              Text(prologueDuJeu, style: theme.textTheme.bodyLarge),
            ],
          ),
        ),
      ),
    );
  }
}
