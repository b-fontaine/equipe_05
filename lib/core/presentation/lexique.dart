// Libellés affichés du monde (noms des voies, etc.) : une seule fois, ici. Le domaine ne connaît que les codes.
import '../../features/passeurs/domain/entities/voie.dart';
import '../../features/traversees/domain/entities/issue.dart';
import '../../features/traversees/domain/entities/verdict.dart';

/// Nom affiché d'une voie (passeur de départ).
String libelleVoie(Voie voie) => switch (voie) {
  Voie.marrelin => 'Dr Marrelin',
  Voie.corvin => 'Corvin',
  Voie.lysande => 'Lysande',
  Voie.ondineTallis => 'Ondine Tallis',
};

/// Texte affiché pour le verdict d'une lune : lune franche (règle 2) ou renvoi à la règle 3.
String libelleVerdict(Verdict verdict) => switch (verdict.issue) {
  Issue.tenuePleineLune =>
    'Pleine cendrelune : passage tenu (${Issue.tenuePleineLune.code})',
  Issue.rompueLuneNoire =>
    'Lune noire : passage rompu (${Issue.rompueLuneNoire.code})',
  null =>
    'Éclat ${verdict.eclat} : l’issue dépend du total (règle 3, pas encore disponible).',
};

/// Points forts d'un passeur, tels qu'ils figurent sur sa fiche (docs/fiches_personnages.md).
String pointsForts(Voie voie) => switch (voie) {
  Voie.marrelin => 'force et escalade',
  Voie.corvin => 'discrétion et coups précis',
  Voie.lysande => 'combat, souplesse et déplacement sans bruit',
  Voie.ondineTallis => 'cartographie et archéologie',
};

/// Point faible d'un passeur, tel qu'il figure sur sa fiche.
String pointFaible(Voie voie) => switch (voie) {
  Voie.marrelin => 'intelligence basse (2)',
  Voie.corvin => 'intelligence basse (2)',
  Voie.lysande => 'intelligence basse (2)',
  Voie.ondineTallis => 'peu d’endurance, peu fort (2)',
};

/// Prologue commun à toutes les parties : le lieu, le comptoir et la règle de la lune.
const prologueDuJeu =
    'La brume avale les routes une nuit sur deux. Au comptoir des Passeurs, '
    'on tient le registre de chaque traversée : à chaque départ, on tire '
    'l’éclat de la lune, et la lune seule dit si le passage tient ou se rompt. '
    'Pleine cendrelune, rien ne peut vous arrêter ; lune noire, rien ne peut '
    'vous sauver. L’intendante des Marches vous confie aujourd’hui votre '
    'premier convoi.';

/// Classe d'aventurier d'un passeur, affichée sur sa fiche et dans le prologue.
String classeDuPasseur(Voie voie) => switch (voie) {
  Voie.marrelin => 'Guerrier',
  Voie.corvin => 'Assassin',
  Voie.lysande => 'Archère',
  Voie.ondineTallis => 'Mage',
};

/// Histoire de départ d'un passeur, lue après son choix.
String histoireDuPasseur(Voie voie) => switch (voie) {
  Voie.marrelin =>
    'Le Dr Marrelin est un guerrier des Marches de Cendrelune : vingt saisons '
        'à tenir la tête des convois, l’épée au côté et le bouclier au bras. Sa '
        'force n’a d’égale que sa franchise : il avance toujours en tête, et '
        'réfléchit ensuite. Ce matin, il fourbit sa lame et signe le registre '
        'du comptoir.',
  Voie.corvin =>
    'Corvin est un assassin des Marches de Cendrelune : on ne l’entend jamais '
        'arriver, et c’est pour cela que les convois l’engagent. Il connaît '
        'chaque bête par son cri, et son corbeau lui sert d’éclaireur. Ce '
        'matin, il signe le registre du comptoir sans un mot, ses dagues '
        'cachées sous sa cape.',
  Voie.lysande =>
    'Lysande est une archère qui a grandi sur les toits et les passerelles des '
        'Marches de Cendrelune, où l’on apprend à tirer sans faire de bruit. '
        'Rien ne l’impressionne sauf les calculs, qu’elle laisse volontiers aux '
        'autres. Ce matin, elle bande son arc et signe le registre du comptoir.',
  Voie.ondineTallis =>
    'Ondine Tallis est une mage qui dresse les cartes des Marches de '
        'Cendrelune et réveille ce que les brumes ont enseveli. Elle sait tout '
        'des ruines et des sortilèges, mais peu de chose du poids d’un sac. Ce '
        'matin, elle prend son bâton et signe le registre du comptoir.',
};
