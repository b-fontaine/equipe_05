// Tests du prologue : après le choix du passeur, l'histoire du jeu se lance avant le jugement.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/partie/presentation/choix_du_passeur_page.dart';
import 'package:projet_fil_rouge/features/partie/presentation/prologue_page.dart';
import 'package:projet_fil_rouge/features/traversees/presentation/traversee_page.dart';

import '../../../helpers/ouvrir_application.dart';

Future<void> choisirEtContinuer(WidgetTester tester, String nom) async {
  await tester.ensureVisible(find.text(nom));
  await tester.pumpAndSettle();
  await tester.tap(find.text(nom));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Continuer vers le jugement'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('après le choix, l’histoire du jeu se lance', (tester) async {
    await ouvrirApplication(tester);
    await choisirEtContinuer(tester, 'Lysande');

    expect(find.byType(ProloguePage), findsOneWidget);
    expect(find.byType(TraversePage), findsNothing);
    expect(find.textContaining('Marches de Cendrelune'), findsWidgets);
  });

  testWidgets('l’histoire est celle du passeur choisi', (tester) async {
    await ouvrirApplication(tester);
    await choisirEtContinuer(tester, 'Ondine Tallis');

    expect(find.bySemanticsLabel('Portrait de Ondine Tallis'), findsOneWidget);
    expect(find.textContaining('Ondine Tallis'), findsWidgets);
    expect(find.textContaining('Lysande'), findsNothing);
  });

  testWidgets('« Entrer dans les Marches » mène au jugement des traversées', (
    tester,
  ) async {
    await ouvrirApplication(tester);
    await choisirEtContinuer(tester, 'Lysande');

    await tester.tap(find.text('Entrer dans les Marches'));
    await tester.pumpAndSettle();

    expect(find.byType(TraversePage), findsOneWidget);
    expect(find.text('Juger la traversée'), findsOneWidget);
  });

  testWidgets('depuis le prologue, on revient au choix du passeur', (
    tester,
  ) async {
    await ouvrirApplication(tester);
    await choisirEtContinuer(tester, 'Lysande');

    await tester.tap(find.byTooltip('Retour'));
    await tester.pumpAndSettle();

    expect(find.byType(ChoixDuPasseurPage), findsOneWidget);
    expect(find.text('Passeur choisi : Lysande'), findsOneWidget);
  });

  testWidgets('le prologue respecte les règles d’accessibilité', (
    tester,
  ) async {
    await ouvrirApplication(tester);
    await choisirEtContinuer(tester, 'Lysande');

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });

  testWidgets('le prologue annonce la classe du passeur choisi', (
    tester,
  ) async {
    await ouvrirApplication(tester);
    await choisirEtContinuer(tester, 'Lysande');

    expect(find.text('Archère'), findsOneWidget);
    expect(find.text('Guerrier'), findsNothing);
  });
}
