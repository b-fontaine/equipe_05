// Écran « Juger une traversée » : règle 1 (passeur épuisé) et règle 2 (lunes franches).
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/presentation/lexique.dart';
import '../../../core/presentation/selecteur_de_role.dart';
import '../../passeurs/domain/entities/passeur.dart';
import 'traversee_cubit.dart';
import 'traversee_state.dart';

class TraversePage extends StatelessWidget {
  const TraversePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => Navigator.of(context).maybePop()),
        title: const Text('Juger une traversée'),
        actions: const [
          Padding(padding: .symmetric(horizontal: 8), child: SelecteurDeRole()),
        ],
      ),
      body: BlocBuilder<TraverseeCubit, TraverseeState>(
        builder: (context, state) => switch (state) {
          TraverseeChargement() => const Center(
            child: CircularProgressIndicator(),
          ),
          TraverseeErreur(:final message) => Center(child: Text(message)),
          TraverseePrete() => _Contenu(state),
        },
      ),
    );
  }
}

class _Contenu extends StatefulWidget {
  const _Contenu(this.state);

  final TraverseePrete state;

  @override
  State<_Contenu> createState() => _ContenuState();
}

class _ContenuState extends State<_Contenu> {
  final _eclat = TextEditingController();

  @override
  void dispose() {
    _eclat.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final etat = widget.state;
    final passeur = etat.passeur;
    return ListView(
      padding: const .all(16),
      children: [
        Text('Passeur en jeu', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(
          passeur == null
              ? 'Aucun passeur inscrit pour la voie choisie.'
              : _resume(passeur),
          key: const Key('passeur_en_jeu'),
        ),
        if (passeur == null) ...[
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton(
              onPressed: context.read<TraverseeCubit>().inscrire,
              child: const Text('Inscrire mon passeur'),
            ),
          ),
        ],
        const Divider(height: 32),
        TextField(
          key: const Key('eclat'),
          controller: _eclat,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Éclat de la lune (1 à 20)',
            border: OutlineInputBorder(),
          ),
          onSubmitted: context.read<TraverseeCubit>().juger,
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerLeft,
          child: FilledButton(
            onPressed: () => context.read<TraverseeCubit>().juger(_eclat.text),
            child: const Text('Juger la traversée'),
          ),
        ),
        const SizedBox(height: 16),
        if (etat.refus case final refus?)
          Text(
            refus,
            key: const Key('refus'),
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        if (etat.verdict case final verdict?)
          Text(
            libelleVerdict(verdict),
            key: const Key('resultat'),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
      ],
    );
  }

  String _resume(Passeur p) =>
      '${libelleVoie(p.voie)} · Rang ${p.rang} · Souffle ${p.souffle}';
}
