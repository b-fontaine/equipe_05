// Les quatre voies (passeurs de départ) : le domaine ne manipule que ces codes, jamais les noms affichés.
enum Voie {
  marrelin('marrelin'),
  corvin('corvin'),
  lysande('lysande'),
  ondineTallis('ondine_tallis');

  const Voie(this.code);

  /// Code stocké en base et utilisé par le domaine.
  final String code;
}
