// Cubit de l'écran « Juger une traversée » : ne reçoit que des cas d'usage, jamais un repository.
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../partie/domain/regles/exiger_passeur_choisi.dart';
import '../domain/regles/exiger_passeur_en_forme.dart';
import '../domain/regles/issue_lune_franche.dart';
import '../domain/usecases/inscrire_passeur_choisi.dart';
import '../domain/usecases/juger_la_lune.dart';
import '../domain/usecases/lire_passeur_en_jeu.dart';
import 'traversee_state.dart';

class TraverseeCubit extends Cubit<TraverseeState> {
  TraverseeCubit({
    required this._lirePasseurEnJeu,
    required this._jugerLaLune,
    required this._inscrirePasseurChoisi,
  }) : super(const TraverseeChargement());

  final LirePasseurEnJeu _lirePasseurEnJeu;
  final JugerLaLune _jugerLaLune;
  final InscrirePasseurChoisi _inscrirePasseurChoisi;

  Future<void> charger() async {
    emit(const TraverseeChargement());
    try {
      emit(TraverseePrete(passeur: await _lirePasseurEnJeu()));
    } on Exception catch (e) {
      emit(TraverseeErreur('Lecture du passeur impossible : $e'));
    }
  }

  /// Inscrit le passeur choisi au registre, puis l'affiche comme passeur en jeu.
  Future<void> inscrire() async {
    try {
      await _inscrirePasseurChoisi();
      emit(TraverseePrete(passeur: await _lirePasseurEnJeu()));
    } on AucunPasseurChoisi catch (refus) {
      emit(TraverseePrete(refus: refus.toString()));
    } on Exception catch (e) {
      emit(TraverseeErreur('Inscription impossible : $e'));
    }
  }

  /// Juge la saisie [saisie] (l'éclat de la lune) pour le passeur en jeu.
  Future<void> juger(String saisie) async {
    try {
      final passeur = await _lirePasseurEnJeu();
      final eclat = int.tryParse(saisie.trim());
      if (eclat == null) {
        emit(
          TraverseePrete(
            passeur: passeur,
            refus: const EclatInvalide().toString(),
          ),
        );
        return;
      }
      final verdict = await _jugerLaLune(eclat);
      emit(TraverseePrete(passeur: passeur, verdict: verdict));
    } on PasseurEpuise catch (refus) {
      emit(
        TraverseePrete(
          passeur: await _lirePasseurEnJeu(),
          refus: refus.toString(),
        ),
      );
    } on EclatInvalide catch (refus) {
      emit(
        TraverseePrete(
          passeur: await _lirePasseurEnJeu(),
          refus: refus.toString(),
        ),
      );
    } on AucunPasseurChoisi catch (refus) {
      emit(TraverseePrete(refus: refus.toString()));
    } on AucunPasseurInscrit catch (refus) {
      emit(TraverseePrete(refus: refus.toString()));
    } on Exception catch (e) {
      emit(TraverseeErreur('Jugement impossible : $e'));
    }
  }
}
