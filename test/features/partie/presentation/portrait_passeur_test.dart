// Tests des portraits : une image du paquet de portraits par passeur, recadrée sur le buste.
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projet_fil_rouge/features/partie/presentation/portrait_passeur.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/entities/voie.dart';

void main() {
  test('chaque passeur a son propre fichier d’image', () {
    final chemins = {for (final voie in Voie.values) cheminDuPortrait(voie)};
    expect(chemins.length, Voie.values.length);
    for (final chemin in chemins) {
      expect(chemin, startsWith('assets/portraits/'));
      expect(chemin, endsWith('.png'));
    }
  });

  testWidgets('chaque fichier d’image est déclaré et c’est bien un PNG', (
    tester,
  ) async {
    for (final voie in Voie.values) {
      final octets = await rootBundle.load(cheminDuPortrait(voie));
      // Signature d'un PNG : 0x89 puis les lettres « PNG ».
      expect(octets.getUint8(0), 0x89, reason: voie.code);
      expect(octets.getUint8(1), 0x50, reason: voie.code);
      expect(octets.getUint8(2), 0x4E, reason: voie.code);
      expect(octets.getUint8(3), 0x47, reason: voie.code);
    }
  });

  testWidgets('le portrait affiche l’image du passeur, avec une description', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Center(child: PortraitPasseur(voie: Voie.lysande, taille: 120)),
      ),
    );

    final image = tester.widget<Image>(find.byType(Image));
    expect(image.image, isA<AssetImage>());
    expect(
      (image.image as AssetImage).assetName,
      cheminDuPortrait(Voie.lysande),
    );
    expect(find.bySemanticsLabel('Portrait de Lysande'), findsOneWidget);
  });

  testWidgets('le portrait garde la taille demandée', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Center(child: PortraitPasseur(voie: Voie.corvin, taille: 90)),
      ),
    );

    expect(tester.getSize(find.byType(PortraitPasseur)), const Size(90, 90));
  });
}
