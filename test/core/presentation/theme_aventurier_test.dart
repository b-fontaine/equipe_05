// Tests du thème aventurier : parchemin, bois et vert forêt, avec des contrastes lisibles.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projet_fil_rouge/core/presentation/theme_aventurier.dart';

import '../../helpers/ouvrir_application.dart';

/// Rapport de contraste WCAG entre deux couleurs.
double contraste(Color a, Color b) {
  final haut = a.computeLuminance() > b.computeLuminance() ? a : b;
  final bas = identical(haut, a) ? b : a;
  return (haut.computeLuminance() + 0.05) / (bas.computeLuminance() + 0.05);
}

void main() {
  final theme = themeAventurier();

  test(
    'le fond est un parchemin clair, pas le blanc ni le violet par défaut',
    () {
      expect(theme.scaffoldBackgroundColor, isNot(Colors.white));
      expect(
        theme.scaffoldBackgroundColor.computeLuminance(),
        greaterThan(0.6),
      );
      expect(
        theme.scaffoldBackgroundColor.r,
        greaterThan(theme.scaffoldBackgroundColor.b),
      );
    },
  );

  test('les couleurs principales sont celles du vert forêt', () {
    final c = theme.colorScheme.primary;
    expect(c.g, greaterThan(c.r));
    expect(c.g, greaterThan(c.b));
  });

  test('texte et boutons restent lisibles (contraste d’au moins 4,5)', () {
    final c = theme.colorScheme;
    expect(
      contraste(c.onSurface, theme.scaffoldBackgroundColor),
      greaterThanOrEqualTo(4.5),
    );
    expect(contraste(c.onPrimary, c.primary), greaterThanOrEqualTo(4.5));
    expect(
      contraste(c.primary, theme.scaffoldBackgroundColor),
      greaterThanOrEqualTo(4.5),
    );
    expect(
      contraste(
        theme.appBarTheme.foregroundColor!,
        theme.appBarTheme.backgroundColor!,
      ),
      greaterThanOrEqualTo(4.5),
    );
    expect(
      contraste(c.primary, theme.appBarTheme.backgroundColor!),
      greaterThanOrEqualTo(4.5),
      reason:
          'le bouton « Registre » est écrit en couleur primaire dans la barre',
    );
  });

  testWidgets('l’application utilise le thème aventurier', (tester) async {
    await ouvrirApplication(tester);

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.theme?.scaffoldBackgroundColor, theme.scaffoldBackgroundColor);
    expect(app.theme?.colorScheme.primary, theme.colorScheme.primary);
  });
}
