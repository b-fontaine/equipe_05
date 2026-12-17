// Étape « l'écran des jets est ouvert » : affiche l'application, puis ouvre le dé de démonstration depuis l'accueil.
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/app.dart';

/// Usage: l'écran des jets est ouvert
Future<void> lecranDesJetsEstOuvert(WidgetTester tester) async {
  await tester.pumpWidget(const App());
  await tester.pumpAndSettle();
  await tester.ensureVisible(find.text('Jets de dé (démonstration)'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Jets de dé (démonstration)'));
  await tester.pumpAndSettle();
}
