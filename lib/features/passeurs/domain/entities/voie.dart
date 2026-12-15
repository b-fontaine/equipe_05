// Les quatre voies (passeurs de départ) : le domaine ne manipule que ces codes, jamais les noms affichés.
enum Voie {
  bravestone('bravestone'),
  finbar('finbar'),
  ruby('ruby'),
  shellyOberon('shelly_oberon');

  const Voie(this.code);

  /// Code stocké en base et utilisé par le domaine.
  final String code;
}
