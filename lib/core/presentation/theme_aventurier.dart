// Thème aventurier : parchemin pour le fond, bois et sable pour la barre, vert forêt et or pour les accents.
import 'package:material_ui/material_ui.dart';

const _parchemin = Color(0xFFF3E6C8);
const _papierClair = Color(0xFFFAF1DA);
const _sable = Color(0xFFE6D2A0);
const _or = Color(0xFFB8862B);
const _bois = Color(0xFF3B2A1A);
const _vertForet = Color(0xFF2F5D3A);
const _ocre = Color(0xFF7A4F10);
const _encre = Color(0xFF2E2118);
const _cuir = Color(0xFFC9AE7A);

/// Thème de toute l'application. Les contrastes texte/fond sont vérifiés par un test.
ThemeData themeAventurier() {
  final base = ColorScheme.fromSeed(seedColor: _vertForet);
  final couleurs = base.copyWith(
    primary: _vertForet,
    onPrimary: const Color(0xFFFFFBF0),
    secondary: _ocre,
    onSecondary: const Color(0xFFFFFBF0),
    surface: _papierClair,
    onSurface: _encre,
    outline: _bois,
    outlineVariant: _cuir,
    error: const Color(0xFF9B2C20),
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: couleurs,
    scaffoldBackgroundColor: _parchemin,
    appBarTheme: const AppBarTheme(
      backgroundColor: _sable,
      foregroundColor: _bois,
      elevation: 0,
      scrolledUnderElevation: 0,
      // Filet doré sous la barre, comme la tranche d'un vieux livre.
      shape: Border(bottom: BorderSide(color: _or, width: 3)),
      titleTextStyle: TextStyle(
        color: _bois,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.5,
      ),
    ),
    cardTheme: const CardThemeData(color: _papierClair, elevation: 1),
    dividerTheme: const DividerThemeData(color: _cuir),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: _bois,
      contentTextStyle: TextStyle(color: Color(0xFFFFFBF0)),
    ),
  );
}
