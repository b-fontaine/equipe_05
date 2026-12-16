// Tests du repository drift des passeurs, sur une base SQLite en mémoire.
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/data/base_de_donnees.dart';
import 'package:projet_fil_rouge/features/passeurs/data/passeurs_repository_drift.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';

void main() {
  late BaseDeDonnees base;
  late PasseursRepositoryDrift repository;

  setUp(() {
    base = BaseDeDonnees(NativeDatabase.memory());
    repository = PasseursRepositoryDrift(base);
  });
  tearDown(() => base.close());

  test('enregistrer attribue un identifiant et conserve la fiche', () async {
    final sauve = await repository.enregistrer(Passeur.inscrire(Voie.corvin));

    expect(sauve.id, isNotNull);
    expect(sauve.voie, Voie.corvin);
    expect(sauve.souffle, 20);
    expect(sauve.rang, 0);
    expect(sauve.competences, Passeur.inscrire(Voie.corvin).competences);
  });

  test('tous renvoie les passeurs inscrits, relus depuis la base', () async {
    final premier = await repository.enregistrer(
      Passeur.inscrire(Voie.marrelin),
    );
    final second = await repository.enregistrer(Passeur.inscrire(Voie.lysande));

    final tous = await repository.tous();

    expect(tous, unorderedEquals([premier, second]));
  });
}
