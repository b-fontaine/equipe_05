// Partie en cours gardée en mémoire : le choix du passeur dure le temps de la session, pas au-delà.
import '../../passeurs/domain/entities/voie.dart';
import '../domain/repositories/partie_repository.dart';

class PartieEnMemoire implements PartieRepository {
  Voie? _choisi;

  @override
  Future<void> choisirPasseur(Voie voie) async {
    _choisi = voie;
  }

  @override
  Future<Voie?> passeurChoisi() async => _choisi;
}
