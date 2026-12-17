// Page d'accueil du jeu : fiches des passeurs à choisir (story 1), puis le prologue lance l'histoire.
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/presentation/selecteur_de_role.dart';
import '../../jets/presentation/jets_page.dart';
import '../../passeurs/domain/entities/voie.dart';
import '../../passeurs/presentation/registre_page.dart';
import '../domain/regles/exiger_passeur_choisi.dart';
import 'choix_du_passeur_section.dart';
import 'partie_cubit.dart';
import 'partie_state.dart';
import 'prologue_page.dart';

/// Vrai quand le joueur a choisi son passeur : seul cas où l'on passe à l'interface suivante.
bool _passeurEstChoisi(PartieState state) =>
    state is PartiePrete && state.choisi != null;

/// Applique la règle [exigerPasseurChoisi], puis ouvre la page produite par [page].
/// Sans passeur choisi, la règle refuse : un message s'affiche et l'on reste sur l'accueil.
void _ouvrirSiPasseurChoisi(BuildContext context, Widget Function(Voie) page) {
  final etat = context.read<PartieCubit>().state;
  final Voie voie;
  try {
    voie = exigerPasseurChoisi(etat is PartiePrete ? etat.choisi : null);
  } on AucunPasseurChoisi catch (refus) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(refus.toString())));
    return;
  }
  Navigator.of(context)
      .push(MaterialPageRoute<void>(builder: (_) => page(voie)));
}

class ChoixDuPasseurPage extends StatelessWidget {
  const ChoixDuPasseurPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.explore),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                'Comptoir des Passeurs',
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          BlocBuilder<PartieCubit, PartieState>(
            builder: (context, state) => TextButton(
              onPressed: _passeurEstChoisi(state)
                  ? () => _ouvrirSiPasseurChoisi(
                      context,
                      (_) => const RegistrePage(),
                    )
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
      // Le bouton reste visible en bas, même quand les fiches obligent à défiler.
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const .all(16),
          child: Align(
            alignment: Alignment.centerLeft,
            heightFactor: 1,
            child: BlocBuilder<PartieCubit, PartieState>(
              builder: (context, state) => FilledButton(
                onPressed: _passeurEstChoisi(state)
                    ? () => _ouvrirSiPasseurChoisi(
                        context,
                        (voie) => ProloguePage(voie: voie),
                      )
                    : null,
                child: const Text('Continuer vers le jugement'),
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const .all(16),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            const ChoixDuPasseurSection(),
            const Divider(height: 32),
            TextButton(
              onPressed: () => Navigator.of(
                context,
              ).push(MaterialPageRoute<void>(builder: (_) => const JetsPage())),
              child: const Text('Jets de dé (démonstration)'),
            ),
          ],
        ),
      ),
    );
  }
}
