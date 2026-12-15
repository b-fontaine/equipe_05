// Cubit du registre : reçoit les actions de l'utilisateur, ne voit que des cas d'usage.
import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/entities/voie.dart';
import '../domain/usecases/inscrire_passeur.dart';
import '../domain/usecases/lire_passeurs.dart';
import 'passeurs_state.dart';

class PasseursCubit extends Cubit<PasseursState> {
  PasseursCubit({required this._inscrirePasseur, required this._lirePasseurs})
    : super(const PasseursChargement());

  final InscrirePasseur _inscrirePasseur;
  final LirePasseurs _lirePasseurs;

  Future<void> charger() async {
    emit(const PasseursChargement());
    try {
      emit(PasseursPret(passeurs: await _lirePasseurs()));
    } on Exception catch (e) {
      emit(PasseursErreur('Lecture du registre impossible : $e'));
    }
  }

  /// Inscrit un passeur de [voie] au rang 0, puis affiche le registre à jour.
  Future<void> inscrire(Voie voie) async {
    try {
      await _inscrirePasseur(voie: voie);
      emit(PasseursPret(passeurs: await _lirePasseurs()));
    } on Exception catch (e) {
      emit(PasseursErreur('Inscription impossible : $e'));
    }
  }
}
