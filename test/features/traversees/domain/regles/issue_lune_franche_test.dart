// Tests de la règle 2 : l'éclat 20 donne toujours un passage tenu, l'éclat 1 toujours rompu.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/traversees/domain/entities/issue.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/issue_lune_franche.dart';

void main() {
  test('un éclat de 20 (pleine cendrelune) donne tenue_pleine_lune', () {
    expect(issueLuneFranche(20), Issue.tenuePleineLune);
    expect(Issue.tenuePleineLune.code, 'tenue_pleine_lune');
  });

  test('un éclat de 1 (lune noire) donne rompue_lune_noire', () {
    expect(issueLuneFranche(1), Issue.rompueLuneNoire);
    expect(Issue.rompueLuneNoire.code, 'rompue_lune_noire');
  });

  test(
    'de 2 à 19, la lune n’est pas franche : l’issue revient à la règle 3',
    () {
      for (var eclat = 2; eclat <= 19; eclat++) {
        expect(issueLuneFranche(eclat), isNull, reason: 'éclat $eclat');
      }
    },
  );

  test('un éclat hors de 1 à 20 est refusé : EclatInvalide', () {
    for (final eclat in [-3, 0, 21, 100]) {
      expect(
        () => issueLuneFranche(eclat),
        throwsA(isA<EclatInvalide>()),
        reason: 'éclat $eclat',
      );
    }
  });

  test('le message de EclatInvalide dit l’intervalle attendu', () {
    expect(const EclatInvalide().toString(), contains('entier de 1 à 20'));
  });
}
