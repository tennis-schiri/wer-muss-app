import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:punktlandung/language.dart';
import 'package:punktlandung/main.dart';

void main() {
  testWidgets('welcome matches sibling layout and fits compact phones', (tester) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    appLanguage.value = 'de';

    for (final size in [const Size(390, 844), const Size(320, 568)]) {
      await tester.binding.setSurfaceSize(size);
      await tester.pumpWidget(const PunktlandungApp());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final title = find.byKey(const Key('home-title'));
      expect(tester.widget<Text>(title).data, 'PUNKTLANDUNG!');
      expect(tester.widget<Text>(title).maxLines, 1);
      expect(find.text('JUXILO'), findsNothing);
      final play = find.byKey(const Key('play'));
      await tester.ensureVisible(play);
      await tester.pumpAndSettle();
      expect(tester.getRect(play).bottom, lessThanOrEqualTo(size.height));
      expect(tester.takeException(), isNull);
    }

    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpAndSettle();
    final info = find.byKey(const Key('home-info'));
    await tester.ensureVisible(info);
    await tester.tap(info);
    await tester.pumpAndSettle();
    expect(find.text('Anleitung & Infos'), findsOneWidget);
    await tester.tap(find.byKey(const Key('info-back')));
    await tester.pumpAndSettle();
    appLanguage.value = 'en';
    await tester.pumpAndSettle();
    expect(find.text('LET’S GO!'), findsOneWidget);
    expect(tester.takeException(), isNull);
    appLanguage.value = 'de';
  });

  testWidgets('native press/release, random next-round lock and language', (tester) async {
    appLanguage.value = 'de';
    await tester.pumpWidget(const PunktlandungApp());
    await tester.ensureVisible(find.byKey(const Key('play')));
    await tester.tap(find.byKey(const Key('play')));
    await tester.pumpAndSettle();
    expect(find.text('10,0 s'), findsOneWidget);
    final hold = find.byKey(const Key('hold'));
    await tester.ensureVisible(hold);
    final gesture = await tester.startGesture(tester.getCenter(hold));
    await tester.pump();
    expect(find.text('GEDRÜCKT HALTEN …'), findsOneWidget);
    await gesture.up();
    await tester.pumpAndSettle();
    expect(find.text('VERLOREN'), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('random')));
    await tester.tap(find.byKey(const Key('random')));
    await tester.pumpAndSettle();
    final display = find.byKey(const Key('target-display'));
    final targetBefore = tester.widget<Text>(display).data;
    await tester.ensureVisible(hold);
    final randomGesture = await tester.startGesture(tester.getCenter(hold));
    await tester.pump();
    await randomGesture.cancel();
    await tester.pumpAndSettle();
    expect(find.text('RUNDE BEENDET'), findsOneWidget);
    expect(tester.widget<Text>(display).data, targetBefore);
    final next = find.byKey(const Key('next-random'));
    await tester.ensureVisible(next);
    await tester.tap(next);
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(display).data, isNot(targetBefore));

    appLanguage.value = 'en';
    await tester.pumpAndSettle();
    expect(find.text('Your target'), findsOneWidget);
  });
}
