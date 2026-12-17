// Cubit du choix du passeur (story 1) : ne reçoit que des cas d'usage, jamais un repository.
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/domain/roles/require_role.dart';
import '../../passeurs/domain/entities/voie.dart';
import '../domain/usecases/choisir_passeur_de_la_partie.dart';
import '../domain/usecases/lire_passeur_choisi.dart';
import 'partie_state.dart';

class PartieCubit extends Cubit<PartieState> {
  PartieCubit({
    required this._choisirPasseurDeLaPartie,
    required this._lirePasseurChoisi,
  }) : super(const PartieChargement());

  final ChoisirPasseurDeLaPartie _choisirPasseurDeLaPartie;
  final LirePasseurChoisi _lirePasseurChoisi;

  Future<void> charger() async {
    emit(const PartieChargement());
    try {
      emit(PartiePrete(choisi: await _lirePasseurChoisi()));
    } on Exception catch (e) {
      emit(PartieErreur('Lecture du choix impossible : $e'));
    }
  }

  Future<void> choisir(Voie voie) async {
    try {
      await _choisirPasseurDeLaPartie(voie);
      emit(PartiePrete(choisi: voie));
    } on AccesRefuse catch (refus) {
      final actuel = state;
      final choisi = actuel is PartiePrete ? actuel.choisi : null;
      // Un état égal au précédent est ignoré : on efface d'abord l'alerte
      // pour qu'un second refus identique l'affiche de nouveau.
      emit(PartiePrete(choisi: choisi));
      emit(PartiePrete(choisi: choisi, alerte: refus.toString()));
    } on Exception catch (e) {
      emit(PartieErreur('Choix impossible : $e'));
    }
  }
}
