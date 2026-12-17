// Tests de l'écran du registre (story 2) : inscription, accessibilité. Le choix du passeur est sur la première interface.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/ouvrir_application.dart';

Future<void> ouvrirLeRegistre(WidgetTester tester) async {
  // On ne passe à l'interface suivante qu'après avoir choisi son passeur.
  await tester.tap(find.text('Lysande'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Registre'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('inscrire un passeur l’ajoute au registre', (tester) async {
    await ouvrirApplication(tester);
    await ouvrirLeRegistre(tester);

    await tester.tap(find.text('Inscrire Lysande'));
    await tester.pumpAndSettle();

    // « Lysande » figure aussi comme choix de la partie : on cherche la ligne du registre.
    expect(find.widgetWithText(ListTile, 'Lysande'), findsOneWidget);
    expect(find.textContaining('Rang 0 · Souffle 20'), findsOneWidget);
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
