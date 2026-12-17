// Tests de la page d'accueil : en démarrant le jeu, on arrive sur le choix du passeur.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/jets/presentation/jets_page.dart';
import 'package:projet_fil_rouge/features/partie/presentation/choix_du_passeur_page.dart';

import '../../../helpers/ouvrir_application.dart';

void main() {
  testWidgets('au démarrage, on arrive sur le choix du passeur', (
    tester,
  ) async {
    await ouvrirApplication(tester);

    expect(find.byType(ChoixDuPasseurPage), findsOneWidget);
    expect(find.text('Choisir mon passeur'), findsOneWidget);
    for (final nom in ['Dr Marrelin', 'Corvin', 'Lysande', 'Ondine Tallis']) {
      expect(find.text(nom), findsOneWidget);
    }
    expect(find.text('Aucun passeur choisi.'), findsOneWidget);
  });

  testWidgets('la page d’accueil ne montre pas le dé de démonstration', (
    tester,
  ) async {
    await ouvrirApplication(tester);

    expect(find.byType(JetsPage), findsNothing);
    expect(find.text('Lancer le dé'), findsNothing);
  });

  testWidgets('le dé de démonstration reste accessible depuis l’accueil', (
    tester,
  ) async {
    await ouvrirApplication(tester);
    await ouvrirLesJets(tester);

    expect(find.byType(JetsPage), findsOneWidget);
    expect(find.text('Lancer le dé'), findsOneWidget);
  });

  testWidgets('la page d’accueil respecte les règles d’accessibilité', (
    tester,
  ) async {
    await ouvrirApplication(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });

  testWidgets('chaque passeur a une fiche avec son portrait', (tester) async {
    await ouvrirApplication(tester);

    for (final nom in ['Dr Marrelin', 'Corvin', 'Lysande', 'Ondine Tallis']) {
      expect(find.bySemanticsLabel('Portrait de $nom'), findsOneWidget);
    }
  });

  testWidgets(
    'la fiche montre le souffle, les compétences et les points forts',
    (tester) async {
      await ouvrirApplication(tester);

      expect(find.text('Souffle 20'), findsNWidgets(4));
      // La compétence la plus haute de chaque passeur est unique : une fiche par valeur.
      expect(find.text('Agilité 4'), findsOneWidget);
      expect(find.text('Force 5'), findsOneWidget);
      expect(find.text('Intelligence 5'), findsOneWidget);
      expect(find.text('Discrétion 5'), findsOneWidget);
      expect(find.textContaining('souplesse'), findsOneWidget);
    },
  );

  testWidgets('toucher la fiche d’un passeur le choisit', (tester) async {
    await ouvrirApplication(tester);

    await tester.tap(find.text('Corvin'));
    await tester.pumpAndSettle();

    expect(find.text('Passeur choisi : Corvin'), findsOneWidget);
  });

  testWidgets('chaque fiche annonce la classe du passeur', (tester) async {
    await ouvrirApplication(tester);

    for (final classe in ['Guerrier', 'Assassin', 'Archère', 'Mage']) {
      expect(find.text(classe), findsOneWidget);
    }
  });
}
