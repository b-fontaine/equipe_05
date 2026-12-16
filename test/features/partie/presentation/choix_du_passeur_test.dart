// Tests du choix du passeur sur la première interface (story 1) : choisir, refus, puis passer à l'inscription (story 2).
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projet_fil_rouge/features/passeurs/presentation/registre_page.dart';

import '../../../helpers/ouvrir_application.dart';

void main() {
  testWidgets('le joueur choisit son passeur pour la partie', (tester) async {
    await ouvrirApplication(tester);

    await tester.tap(find.text('Corvin'));
    await tester.pumpAndSettle();

    expect(find.text('Passeur choisi : Corvin'), findsOneWidget);
  });

  testWidgets('le meneur voit le refus pour choisir un passeur', (
    tester,
  ) async {
    await ouvrirApplication(tester);

    await tester.tap(find.text('Meneur'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Corvin'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Accès refusé'), findsOneWidget);
    expect(find.text('Passeur choisi : Corvin'), findsNothing);
  });

  testWidgets('on ne passe à l’inscription qu’après avoir choisi son passeur', (
    tester,
  ) async {
    await ouvrirApplication(tester);

    final continuer = find.widgetWithText(
      FilledButton,
      'Continuer vers l’inscription',
    );
    expect(tester.widget<FilledButton>(continuer).onPressed, isNull);

    await tester.tap(find.text('Lysande'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continuer vers l’inscription'));
    await tester.pumpAndSettle();

    expect(find.byType(RegistrePage), findsOneWidget);
    expect(find.text('Inscrire Lysande'), findsOneWidget);
  });

  testWidgets('le bouton Registre de la barre reste inactif sans passeur', (
    tester,
  ) async {
    await ouvrirApplication(tester);

    final registre = find.widgetWithText(TextButton, 'Registre');
    expect(tester.widget<TextButton>(registre).onPressed, isNull);

    await tester.tap(find.text('Registre'), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(RegistrePage), findsNothing);

    await tester.tap(find.text('Lysande'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextButton>(registre).onPressed, isNotNull);

    await tester.tap(find.text('Registre'));
    await tester.pumpAndSettle();
    expect(find.byType(RegistrePage), findsOneWidget);
  });

  testWidgets(
    'depuis l’inscription, le joueur revient au choix de son passeur',
    (tester) async {
      await ouvrirApplication(tester);
      await tester.tap(find.text('Lysande'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continuer vers l’inscription'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Retour'));
      await tester.pumpAndSettle();

      expect(find.byType(RegistrePage), findsNothing);
      expect(find.text('Passeur choisi : Lysande'), findsOneWidget);
    },
  );
}
