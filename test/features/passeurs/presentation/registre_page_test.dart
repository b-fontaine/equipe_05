// Tests de l'écran du registre (stories 1 et 9) : inscription, choix du passeur, refus, accessibilité.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/ouvrir_application.dart';

Future<void> ouvrirLeRegistre(WidgetTester tester) async {
  await tester.tap(find.text('Registre'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('inscrire un passeur l’ajoute au registre', (tester) async {
    await ouvrirApplication(tester);
    await ouvrirLeRegistre(tester);

    await tester.tap(find.text('Inscrire Ruby'));
    await tester.pumpAndSettle();

    // « Ruby » figure aussi comme choix de la partie : on cherche la ligne du registre.
    expect(find.widgetWithText(ListTile, 'Ruby'), findsOneWidget);
    expect(find.textContaining('Rang 0 · Souffle 20'), findsOneWidget);
  });

  testWidgets('le joueur choisit son passeur pour la partie', (tester) async {
    await ouvrirApplication(tester);
    await ouvrirLeRegistre(tester);

    await tester.tap(find.text('Finbar'));
    await tester.pumpAndSettle();

    expect(find.text('Passeur choisi : Finbar'), findsOneWidget);
  });

  testWidgets('le meneur voit le refus pour choisir un passeur', (
    tester,
  ) async {
    await ouvrirApplication(tester);
    await ouvrirLeRegistre(tester);

    // Deux barres de rôle sont à l'écran (jets et registre) : on prend celle du registre.
    await tester.tap(find.text('Meneur').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Finbar'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Accès refusé'), findsOneWidget);
    expect(find.text('Passeur choisi : Finbar'), findsNothing);
  });

  testWidgets('le registre respecte les règles d’accessibilité', (
    tester,
  ) async {
    await ouvrirApplication(tester);
    await ouvrirLeRegistre(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });
}
