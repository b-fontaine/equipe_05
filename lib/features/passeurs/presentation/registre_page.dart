// Écran du registre du comptoir : inscrire un passeur (story 2). Le choix du passeur se fait avant, sur la première interface (story 1).
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/injection.dart';
import '../../../core/presentation/lexique.dart';
import '../../../core/presentation/selecteur_de_role.dart';
import '../../traversees/presentation/traversee_cubit.dart';
import '../../traversees/presentation/traversee_page.dart';
import '../domain/entities/competences.dart';
import '../domain/entities/passeur.dart';
import '../domain/entities/voie.dart';
import 'passeurs_cubit.dart';
import 'passeurs_state.dart';

class RegistrePage extends StatelessWidget {
  const RegistrePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Retour explicite au choix du passeur, où le joueur peut en changer.
        leading: BackButton(onPressed: () => Navigator.of(context).maybePop()),
        title: const Text('Registre du comptoir'),
        actions: const [
          Padding(padding: .symmetric(horizontal: 8), child: SelecteurDeRole()),
        ],
      ),
      body: BlocBuilder<PasseursCubit, PasseursState>(
        builder: (context, state) => switch (state) {
          PasseursChargement() => const Center(
            child: CircularProgressIndicator(),
          ),
          PasseursErreur(:final message) => Center(child: Text(message)),
          PasseursPret(:final passeurs) => _Contenu(passeurs: passeurs),
        },
      ),
    );
  }
}

class _Contenu extends StatelessWidget {
  const _Contenu({required this.passeurs});

  final List<Passeur> passeurs;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PasseursCubit>();
    return ListView(
      padding: const .all(16),
      children: [
        Text(
          'Inscrire un passeur',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final voie in Voie.values)
              OutlinedButton(
                onPressed: () => cubit.inscrire(voie),
                child: Text('Inscrire ${libelleVoie(voie)}'),
              ),
          ],
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              // Cubit créé à l'ouverture : il relit le passeur en jeu à chaque visite.
              builder: (_) => BlocProvider(
                create: (_) => sl<TraverseeCubit>()..charger(),
                child: const TraversePage(),
              ),
            ),
          ),
          child: const Text('Juger une traversée'),
        ),
        const SizedBox(height: 24),
        Text(
          'Registre (${passeurs.length})',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        if (passeurs.isEmpty)
          const Text('Aucun passeur inscrit.')
        else
          for (final passeur in passeurs)
            ListTile(
              title: Text(libelleVoie(passeur.voie)),
              subtitle: Text(
                'Rang ${passeur.rang} · Souffle ${passeur.souffle} · Renom ${passeur.renom}\n'
                '${_competences(passeur.competences)}',
              ),
              isThreeLine: true,
            ),
      ],
    );
  }

  String _competences(Competences c) =>
      'Agilité ${c.agilite} · Force ${c.force} · '
      'Intelligence ${c.intelligence} · Discrétion ${c.discretion}';
}
