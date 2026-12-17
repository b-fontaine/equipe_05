// Verdict d'une lune : l'éclat tiré et l'issue franche, ou nulle quand la règle 3 doit décider.
import 'package:equatable/equatable.dart';

import 'issue.dart';

class Verdict extends Equatable {
  const Verdict({required this.eclat, this.issue});

  /// Éclat de la lune, de 1 à 20.
  final int eclat;

  /// Issue imposée par une lune franche (éclat 1 ou 20) ; nulle de 2 à 19.
  final Issue? issue;

  @override
  List<Object?> get props => [eclat, issue];
}
