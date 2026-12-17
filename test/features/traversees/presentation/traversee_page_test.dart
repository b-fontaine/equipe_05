// Tests de l'écran « Juger une traversée » : règle 1 (passeur épuisé) et règle 2 (lunes franches).
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projet_fil_rouge/core/di/injection.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/passeur.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/repositories/passeurs_repository.dart';

import '../../../helpers/ouvrir_application.dart';

/// Choisit Lysande sur la première interface : le jugement est l'interface suivante.
Future<void> choisirLysande(WidgetTester tester) async {
  await tester.tap(find.text('Lysande'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Continuer vers le jugement'));
  await tester.pumpAndSettle();
  // Le prologue de l'histoire précède l'écran de jugement.
  await tester.tap(find.text('Entrer dans les Marches'));
  await tester.pumpAndSettle();
}

Future<void> juger(WidgetTester tester, String eclat) async {
  await tester.enterText(find.byKey(const Key('eclat')), eclat);
  await tester.tap(find.text('Juger la traversée'));
  await tester.pumpAndSettle();
}

Future<void> inscrireMonPasseur(WidgetTester tester) async {
  await tester.tap(find.text('Inscrire mon passeur'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('sans passeur inscrit, l’écran invite à l’inscrire', (
    tester,
  ) async {
    await ouvrirApplication(tester);
    await choisirLysande(tester);

    expect(find.text('Inscrire mon passeur'), findsOneWidget);
    expect(find.textContaining('Aucun passeur inscrit'), findsOneWidget);
    await juger(tester, '20');
    expect(find.byKey(const Key('resultat')), findsNothing);
    expect(find.textContaining('inscrivez'), findsWidgets);
  });

  testWidgets(
    '« Inscrire mon passeur » inscrit le passeur choisi et rend le jugement possible',
    (tester) async {
      await ouvrirApplication(tester);
      await choisirLysande(tester);
      await inscrireMonPasseur(tester);

      expect(find.text('Lysande · Rang 0 · Souffle 20'), findsOneWidget);
      expect(find.text('Inscrire mon passeur'), findsNothing);
    },
  );

  testWidgets('règle 2 : un éclat de 20 donne un passage tenu', (tester) async {
    await ouvrirApplication(tester);
    await choisirLysande(tester);
    await inscrireMonPasseur(tester);

    expect(find.textContaining('Souffle 20'), findsOneWidget);
    await juger(tester, '20');

    expect(
      find.text('Pleine cendrelune : passage tenu (tenue_pleine_lune)'),
      findsOneWidget,
    );
  });

  testWidgets('règle 2 : un éclat de 1 donne un passage rompu', (tester) async {
    await ouvrirApplication(tester);
    await choisirLysande(tester);
    await inscrireMonPasseur(tester);

    await juger(tester, '1');

    expect(
      find.text('Lune noire : passage rompu (rompue_lune_noire)'),
      findsOneWidget,
    );
  });

  testWidgets('un éclat de 2 à 19 renvoie à la règle 3', (tester) async {
    await ouvrirApplication(tester);
    await choisirLysande(tester);
    await inscrireMonPasseur(tester);

    await juger(tester, '11');

    expect(find.textContaining('l’issue dépend du total'), findsOneWidget);
  });

  testWidgets('un éclat hors de 1 à 20 est refusé', (tester) async {
    await ouvrirApplication(tester);
    await choisirLysande(tester);
    await inscrireMonPasseur(tester);

    await juger(tester, '21');

    expect(find.textContaining('entier de 1 à 20'), findsOneWidget);
    expect(find.textContaining('passage tenu'), findsNothing);
  });

  testWidgets('règle 1 : un passeur épuisé n’est pas jugé, même sur un 20', (
    tester,
  ) async {
    await ouvrirApplication(tester);
    await tester.runAsync(
      () => sl<PasseursRepository>().enregistrer(
        Passeur(
          voie: Voie.lysande,
          rang: 0,
          renom: 0,
          souffle: 0,
          competences: Passeur.inscrire(Voie.lysande).competences,
        ),
      ),
    );

    await choisirLysande(tester);

    expect(find.textContaining('Souffle 0'), findsOneWidget);
    expect(find.text('Inscrire mon passeur'), findsNothing);
    await juger(tester, '20');

    expect(find.textContaining('épuisé'), findsOneWidget);
    expect(find.textContaining('passage tenu'), findsNothing);
  });

  testWidgets('l’écran respecte les règles d’accessibilité', (tester) async {
    await ouvrirApplication(tester);
    await choisirLysande(tester);
    await inscrireMonPasseur(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });
}
