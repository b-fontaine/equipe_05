// Tests du cas d'usage : règle 1 (passeur épuisé), puis règle 2 (lunes franches).
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:projet_fil_rouge/features/partie/domain/regles/exiger_passeur_choisi.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/issue.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/exiger_passeur_en_forme.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/issue_lune_franche.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/passeur_en_jeu.dart';
import 'package:projet_fil_rouge/features/traversees/domain/usecases/juger_la_lune.dart';

import '../../../../helpers/fausses_pieces.dart';

void main() {
  late MockPartieRepository partie;
  late MockPasseursRepository passeurs;

  Passeur avecSouffle(int souffle) => Passeur(
    id: 1,
    voie: Voie.lysande,
    rang: 0,
    renom: 0,
    souffle: souffle,
    competences: Passeur.inscrire(Voie.lysande).competences,
  );

  void donner({
    Voie? choisi = Voie.lysande,
    List<Passeur> inscrits = const [],
  }) {
    when(() => partie.passeurChoisi()).thenAnswer((_) async => choisi);
    when(() => passeurs.tous()).thenAnswer((_) async => inscrits);
  }

  setUp(() {
    partie = MockPartieRepository();
    passeurs = MockPasseursRepository();
  });

  JugerLaLune construire() => JugerLaLune(partie, passeurs);

  test('sans passeur choisi, AucunPasseurChoisi', () {
    donner(choisi: null);
    expect(() => construire()(20), throwsA(isA<AucunPasseurChoisi>()));
  });

  test('passeur choisi mais pas inscrit, AucunPasseurInscrit', () {
    donner();
    expect(() => construire()(20), throwsA(isA<AucunPasseurInscrit>()));
  });

  test(
    'règle 1 : un passeur épuisé n’est pas jugé, même sur un éclat de 20',
    () {
      donner(inscrits: [avecSouffle(0)]);
      expect(() => construire()(20), throwsA(isA<PasseurEpuise>()));
    },
  );

  test('règle 2 : éclat 20, passage tenu_pleine_lune', () async {
    donner(inscrits: [avecSouffle(20)]);
    final verdict = await construire()(20);
    expect(verdict.eclat, 20);
    expect(verdict.issue, Issue.tenuePleineLune);
  });

  test('règle 2 : éclat 1, passage rompue_lune_noire', () async {
    donner(inscrits: [avecSouffle(20)]);
    expect((await construire()(1)).issue, Issue.rompueLuneNoire);
  });

  test('éclat de 2 à 19 : pas d’issue franche, la règle 3 décidera', () async {
    donner(inscrits: [avecSouffle(20)]);
    expect((await construire()(11)).issue, isNull);
  });

  test('éclat hors de 1 à 20 : EclatInvalide', () {
    donner(inscrits: [avecSouffle(20)]);
    expect(() => construire()(21), throwsA(isA<EclatInvalide>()));
  });

  test('le passeur en jeu lu est celui de la voie choisie', () async {
    donner(inscrits: [avecSouffle(7)]);
    final en = passeurEnJeu(Voie.lysande, await passeurs.tous());
    expect(en?.souffle, 7);
  });
}
