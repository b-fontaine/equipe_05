// Issue d'une lune franche (règle 2) : le code est celui du domaine, le libellé est dans lexique.dart.
enum Issue {
  tenuePleineLune('tenue_pleine_lune'),
  rompueLuneNoire('rompue_lune_noire');

  const Issue(this.code);

  /// Code utilisé par le domaine.
  final String code;
}
