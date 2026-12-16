// Écran des jets : lancer un dé, voir réussite ou échec, consulter et vider l'historique.
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/injection.dart';
import '../../../core/presentation/selecteur_de_role.dart';
import '../../partie/domain/regles/exiger_passeur_choisi.dart';
import '../../partie/presentation/choix_du_passeur_section.dart';
import '../../partie/presentation/partie_cubit.dart';
import '../../partie/presentation/partie_state.dart';
import '../../passeurs/presentation/registre_page.dart';
import '../../traversees/presentation/traversee_cubit.dart';
import '../../traversees/presentation/traversee_page.dart';
import '../domain/entities/jet.dart';
import 'jets_cubit.dart';
import 'jets_state.dart';

/// Ouvre le registre du comptoir (story 2), par la barre ou après le choix du passeur.
/// Sans passeur choisi, la règle [exigerPasseurChoisi] refuse : on reste sur cet écran.
void _ouvrirLeRegistre(BuildContext context) {
  final etat = context.read<PartieCubit>().state;
  try {
    exigerPasseurChoisi(etat is PartiePrete ? etat.choisi : null);
  } on AucunPasseurChoisi catch (refus) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(refus.toString())));
    return;
  }
  Navigator.of(context)
      .push(MaterialPageRoute<void>(builder: (_) => const RegistrePage()));
}

/// Ouvre l'écran de jugement des traversées, interface qui suit le choix du passeur.
/// Sans passeur choisi, la règle [exigerPasseurChoisi] refuse : on reste sur cet écran.
void _ouvrirLeJugement(BuildContext context) {
  final etat = context.read<PartieCubit>().state;
  try {
    exigerPasseurChoisi(etat is PartiePrete ? etat.choisi : null);
  } on AucunPasseurChoisi catch (refus) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(refus.toString())));
    return;
  }
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      // Cubit créé à l'ouverture : il relit le passeur en jeu à chaque visite.
      builder: (_) => BlocProvider(
        create: (_) => sl<TraverseeCubit>()..charger(),
        child: const TraversePage(),
      ),
    ),
  );
}

/// Vrai quand le joueur a choisi son passeur : seul cas où l'on passe à l'interface suivante.
bool _passeurEstChoisi(PartieState state) =>
    state is PartiePrete && state.choisi != null;

class JetsPage extends StatelessWidget {
  const JetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jets de dé'),
        actions: [
          BlocBuilder<PartieCubit, PartieState>(
            builder: (context, state) => TextButton(
              onPressed: _passeurEstChoisi(state)
                  ? () => _ouvrirLeRegistre(context)
                  : null,
              child: const Text('Registre'),
            ),
          ),
          const Padding(
            padding: .symmetric(horizontal: 8),
            child: SelecteurDeRole(),
          ),
        ],
      ),
      body: BlocConsumer<JetsCubit, JetsState>(
        // Effet ponctuel : listenWhen choisit les états à écouter (ceux qui portent une
        // alerte) ; le motif du listener refait le test pour lire le message sans « ! ».
        listenWhen: (avant, apres) => apres is JetsPret && apres.alerte != null,
        listener: (context, state) {
          if (state case JetsPret(alerte: final message?)) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(message)));
          }
        },
        builder: (context, state) => switch (state) {
          JetsChargement() => const Center(child: CircularProgressIndicator()),
          JetsErreur(:final message) => Center(child: Text(message)),
          JetsPret() => _Contenu(state),
        },
      ),
    );
  }
}

class _Contenu extends StatelessWidget {
  const _Contenu(this.state);

  final JetsPret state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<JetsCubit>();
    final dernier = state.dernierJet;
    return Padding(
      padding: const .all(16),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          // Première étape : choisir son passeur (story 1), puis passer au jugement des traversées.
          const ChoixDuPasseurSection(),
          const SizedBox(height: 8),
          const _ContinuerVersLeJugement(),
          const Divider(height: 32),
          const Text('Degré de difficulté : ${JetsCubit.ddDemonstration}'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              FilledButton(
                onPressed: cubit.lancer,
                child: const Text('Lancer le dé'),
              ),
              OutlinedButton(
                onPressed: cubit.vider,
                child: const Text('Vider l’historique'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (dernier != null)
            Text(
              'Dernier jet : ${dernier.valeur} · ${_verdict(dernier)}',
              key: const Key('dernier_jet'),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          const SizedBox(height: 16),
          Text('Historique', style: Theme.of(context).textTheme.titleMedium),
          Expanded(
            child: state.historique.isEmpty
                ? const Text('Aucun jet enregistré.')
                : ListView(
                    children: [
                      for (final jet in state.historique)
                        ListTile(
                          title: Text('${jet.valeur} contre ${jet.dd}'),
                          trailing: Text(_verdict(jet)),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  String _verdict(Jet jet) => jet.reussi ? 'Réussite' : 'Échec';
}

/// Bouton qui mène au jugement des traversées : il n'est actif qu'une fois le passeur choisi.
class _ContinuerVersLeJugement extends StatelessWidget {
  const _ContinuerVersLeJugement();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PartieCubit, PartieState>(
      builder: (context, state) => FilledButton(
        onPressed: _passeurEstChoisi(state)
            ? () => _ouvrirLeJugement(context)
            : null,
        child: const Text('Continuer vers le jugement'),
      ),
    );
  }
}
