// Implémentation du contrat PasseursRepository avec la base drift.
import 'package:drift/drift.dart';

import '../../../core/data/base_de_donnees.dart';
import '../domain/entities/competences.dart';
import '../domain/entities/passeur.dart';
import '../domain/entities/voie.dart';
import '../domain/repositories/passeurs_repository.dart';

class PasseursRepositoryDrift implements PasseursRepository {
  PasseursRepositoryDrift(this._base);

  final BaseDeDonnees _base;

  @override
  Future<Passeur> enregistrer(Passeur passeur) async {
    final ligne = await _base
        .into(_base.passeurs)
        .insertReturning(
          PasseursCompanion.insert(
            voie: passeur.voie.code,
            rang: Value(passeur.rang),
            renom: Value(passeur.renom),
            souffle: passeur.souffle,
            agilite: passeur.competences.agilite,
            force: passeur.competences.force,
            intelligence: passeur.competences.intelligence,
            discretion: passeur.competences.discretion,
          ),
        );
    return _versEntite(ligne);
  }

  @override
  Future<List<Passeur>> tous() async {
    final requete = _base.select(_base.passeurs)
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
    final lignes = await requete.get();
    return lignes.map(_versEntite).toList();
  }

  Passeur _versEntite(PasseurLigne ligne) => Passeur(
    id: ligne.id,
    voie: Voie.values.firstWhere((v) => v.code == ligne.voie),
    rang: ligne.rang,
    renom: ligne.renom,
    souffle: ligne.souffle,
    competences: Competences(
      agilite: ligne.agilite,
      force: ligne.force,
      intelligence: ligne.intelligence,
      discretion: ligne.discretion,
    ),
  );
}
