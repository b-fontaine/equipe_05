// Section « Choisir mon passeur » (story 1) : le joueur choisit un passeur parmi les quatre pour la partie.
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/presentation/lexique.dart';
import '../../passeurs/domain/entities/voie.dart';
import 'fiche_de_passeur.dart';
import 'partie_cubit.dart';
import 'partie_state.dart';

class ChoixDuPasseurSection extends StatelessWidget {
  const ChoixDuPasseurSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PartieCubit, PartieState>(
      // Effet ponctuel : listenWhen choisit les états qui portent une alerte ; le motif refait le test.
      listenWhen: (avant, apres) =>
          apres is PartiePrete && apres.alerte != null,
      listener: (context, state) {
        if (state case PartiePrete(alerte: final message?)) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(message)));
        }
      },
      builder: (context, state) => switch (state) {
        PartieChargement() => const Center(child: CircularProgressIndicator()),
        PartieErreur(:final message) => Text(message),
        PartiePrete(:final choisi) => _Choix(choisi: choisi),
      },
    );
  }
}

class _Choix extends StatelessWidget {
  const _Choix({required this.choisi});

  final Voie? choisi;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PartieCubit>();
    final voieChoisie = choisi;
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Choisir mon passeur',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final voie in Voie.values)
              FicheDePasseur(
                voie: voie,
                choisi: voie == voieChoisie,
                onChoisir: () => cubit.choisir(voie),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          voieChoisie == null
              ? 'Aucun passeur choisi.'
              : 'Passeur choisi : ${libelleVoie(voieChoisie)}',
          key: const Key('passeur_choisi'),
        ),
      ],
    );
  }
}
