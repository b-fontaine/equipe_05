// Définition drift de la table `passeurs` : noms de table et de colonnes en ASCII snake_case.
// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

/// Une ligne de la table `passeurs` (nom distinct de l'entité `Passeur` du domaine).
@DataClassName('PasseurLigne')
class Passeurs extends Table {
  @override
  String get tableName => 'passeurs';

  IntColumn get id => integer().autoIncrement()();

  /// Code de la voie, colonne `voie` (ex. : `lysande`).
  TextColumn get voie => text()();

  /// Rang courant, colonne `rang`, de 0 à 10.
  IntColumn get rang => integer()
      .withDefault(const Constant(0))
      .check(rang.isBiggerOrEqualValue(0))();

  /// Renom cumulé, colonne `renom`, au moins 0.
  IntColumn get renom => integer()
      .withDefault(const Constant(0))
      .check(renom.isBiggerOrEqualValue(0))();

  /// Points de souffle, colonne `souffle`, au moins 0.
  IntColumn get souffle => integer().check(souffle.isBiggerOrEqualValue(0))();

  /// Niveaux dans les quatre compétences, colonnes `agilite`, `force`, `intelligence`, `discretion`.
  IntColumn get agilite => integer().check(agilite.isBiggerOrEqualValue(0))();
  IntColumn get force => integer().check(force.isBiggerOrEqualValue(0))();
  IntColumn get intelligence =>
      integer().check(intelligence.isBiggerOrEqualValue(0))();
  IntColumn get discretion =>
      integer().check(discretion.isBiggerOrEqualValue(0))();
}
