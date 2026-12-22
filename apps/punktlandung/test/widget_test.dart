import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:punktlandung/language.dart';
import 'package:punktlandung/main.dart';

// Center the control inside the scrollable viewport, never beneath the app bar.
Future<void> reveal(WidgetTester tester, Finder finder) async {
  await Scrollable.ensureVisible(tester.element(finder), alignment: 0.5);
  await tester.pumpAndSettle();
}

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
      final version = find.byKey(const Key('app-version-text'));
      for (final language in ['de', 'en']) {
        appLanguage.value = language;
        await tester.pumpAndSettle();
        expect(tester.getRect(version).bottom, lessThanOrEqualTo(size.height));
        expect(tester.getRect(version).top, greaterThanOrEqualTo(0));
      }
      appLanguage.value = 'de';
      await tester.pumpAndSettle();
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
    expect(find.text('Punktlandung! – Infos'), findsOneWidget);
    expect(find.byKey(const Key('info-instructions')), findsOneWidget);
    await tester.tap(find.byKey(const Key('info-back')));
    await tester.pumpAndSettle();
    appLanguage.value = 'en';
    await tester.pumpAndSettle();
    expect(find.text('LET’S GO!'), findsOneWidget);
    expect(tester.takeException(), isNull);
    appLanguage.value = 'de';
  });

  testWidgets('information has four sibling-style tabs and supports DE/EN', (tester) async {
    addTearDown(() {
      tester.binding.setSurfaceSize(null);
      appLanguage.value = 'de';
    });
    appLanguage.value = 'de';
    const channel = MethodChannel('de.juxilo.punktlandung/monetization');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel,
        (call) async => call.method == 'appVersion' ? {'version': '1.0.0', 'build': '42'} : null);
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null));
    await tester.binding.setSurfaceSize(const Size(320, 568));
    await tester.pumpWidget(const PunktlandungApp());
    await tester.pumpAndSettle();
    expect(find.text('Version: 1.0.0 · Build 42'), findsOneWidget);
    await tester.tap(find.byKey(const Key('home-info')));
    await tester.pumpAndSettle();
    expect(find.text('So funktioniert’s'), findsOneWidget);
    expect(find.textContaining('0,1–999,9 Sekunden'), findsOneWidget);

    Future<void> openTab(String name) async {
      final tab = find.byKey(Key('info-$name'));
      await tester.ensureVisible(tab);
      await tester.pumpAndSettle();
      await tester.tap(tab);
      await tester.pumpAndSettle();
    }

    await openTab('legal');
    expect(find.textContaining('Angebot: Punktlandung!'), findsOneWidget);
    await openTab('privacy');
    expect(find.text('Datenschutzhinweise'), findsOneWidget);
    expect(find.textContaining('Bestwerte (Abweichungen'), findsOneWidget);
    await openTab('about');
    expect(find.text('Über Punktlandung!'), findsOneWidget);
    expect(find.text('Version: 1.0.0 · Build 42'), findsOneWidget);

    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();
    expect(find.text('About Punktlandung!'), findsOneWidget);
    expect(find.text('How to play'), findsOneWidget);
    expect(find.text('Legal notice'), findsOneWidget);
    expect(find.text('Privacy'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    await openTab('instructions');
    expect(find.text('How it works'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const Key('info-back')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('play')));
    await tester.tap(find.byKey(const Key('play')));
    await tester.pumpAndSettle();
    expect(find.text('Your target'), findsOneWidget);
    expect(find.text('10.0 s'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const Key('game-info')));
    await tester.pumpAndSettle();
    expect(find.text('How it works'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('original hold/release, random next-round lock and language', (tester) async {
    appLanguage.value = 'de';
    await tester.pumpWidget(const PunktlandungApp());
    await reveal(tester, find.byKey(const Key('play')));
    await tester.tap(find.byKey(const Key('play')));
    await tester.pumpAndSettle();
    expect(find.text('10,0 s'), findsOneWidget);
    final holdMode = find.byKey(const Key('mode-hold'));
    await reveal(tester, holdMode);
    await tester.tap(holdMode);
    await tester.pumpAndSettle();
    final hold = find.byKey(const Key('hold'));
    await reveal(tester, hold);
    final gesture = await tester.startGesture(tester.getCenter(hold));
    await tester.pump();
    expect(find.text('GEDRÜCKT HALTEN …'), findsOneWidget);
    await gesture.up();
    await tester.pumpAndSettle();
    expect(find.text('VERLOREN'), findsOneWidget);

    await reveal(tester, find.byKey(const Key('random')));
    await tester.tap(find.byKey(const Key('random')));
    await tester.pumpAndSettle();
    final display = find.byKey(const Key('target-display'));
    final targetBefore = tester.widget<Text>(display).data;
    await reveal(tester, hold);
    final randomGesture = await tester.startGesture(tester.getCenter(hold));
    await tester.pump();
    await randomGesture.cancel();
    await tester.pumpAndSettle();
    expect(find.text('RUNDE BEENDET'), findsOneWidget);
    expect(tester.widget<Text>(display).data, targetBefore);
    final next = find.byKey(const Key('next-random'));
    await reveal(tester, next);
    await tester.tap(next);
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(display).data, isNot(targetBefore));

    appLanguage.value = 'en';
    await tester.pumpAndSettle();
    expect(find.text('Your target'), findsOneWidget);
  });
  testWidgets('start/stop is default, stops on second tap and counts early stop',
      (tester) async {
    addTearDown(() {
      tester.binding.setSurfaceSize(null);
      appLanguage.value = 'de';
    });
    appLanguage.value = 'de';
    await tester.binding.setSurfaceSize(const Size(320, 568));
    await tester.pumpWidget(const PunktlandungApp());
    await reveal(tester, find.byKey(const Key('play')));
    await tester.tap(find.byKey(const Key('play')));
    await tester.pumpAndSettle();

    final tapMode = find.byKey(const Key('mode-tap'));
    final holdMode = find.byKey(const Key('mode-hold'));
    expect(tester.widget<FilledButton>(tapMode).style?.backgroundColor?.resolve({}), lavender);
    final startStop = find.byKey(const Key('start-stop'));
    await reveal(tester, startStop);
    await tester.pumpAndSettle();
    expect(find.text('START'), findsOneWidget);

    await tester.tap(startStop);
    await tester.pump();
    expect(find.text('STOPP'), findsOneWidget);
    expect(tester.widget<FilledButton>(holdMode).onPressed, isNull);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('STOPP'), findsOneWidget);
    await tester.tap(startStop);
    await tester.pumpAndSettle();
    expect(find.text('START'), findsOneWidget);
    expect(find.text('VERLOREN'), findsNothing);
    final difference = find.byKey(const Key('difference-metric'));
    await reveal(tester, difference);
    await tester.pumpAndSettle();
    expect(find.descendant(of: difference, matching: find.textContaining('−')),
        findsOneWidget);
    expect(tester.takeException(), isNull);

    await reveal(tester, holdMode);
    await tester.tap(holdMode);
    await tester.pumpAndSettle();
    final hold = find.byKey(const Key('hold'));
    await reveal(tester, hold);
    await tester.pumpAndSettle();
    expect(find.text('FINGER AUFLEGEN & HALTEN'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await reveal(tester, tapMode);
    await tester.tap(tapMode);
    await tester.pumpAndSettle();
    await reveal(tester, find.byKey(const Key('random')));
    await tester.tap(find.byKey(const Key('random')));
    await tester.pumpAndSettle();
    final display = find.byKey(const Key('target-display'));
    final targetBefore = tester.widget<Text>(display).data;
    await reveal(tester, startStop);
    await tester.pumpAndSettle();
    await tester.tap(startStop);
    await tester.pump();
    await tester.tap(startStop);
    await tester.pumpAndSettle();
    expect(find.text('RUNDE BEENDET'), findsOneWidget);
    expect(tester.widget<Text>(display).data, targetBefore);
    final next = find.byKey(const Key('next-random'));
    await reveal(tester, next);
    await tester.tap(next);
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(display).data, isNot(targetBefore));
    expect(tester.takeException(), isNull);
  });

  testWidgets('game options stay in one row on narrow phones in DE and EN', (tester) async {
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.view.resetPadding();
      appLanguage.value = 'de';
    });
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(390, 844);
    tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
    appLanguage.value = 'de';
    await tester.pumpWidget(const PunktlandungApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('play')));
    await tester.pumpAndSettle();

    void checkRow(List<String> keys, double width) {
      final rects = keys.map((key) => tester.getRect(find.byKey(Key(key)))).toList();
      for (var i = 0; i < rects.length; i++) {
        expect(rects[i].center.dy, closeTo(rects.first.center.dy, .01));
        expect(rects[i].height, greaterThanOrEqualTo(44));
        expect(rects[i].left, greaterThanOrEqualTo(0));
        expect(rects[i].right, lessThanOrEqualTo(width));
        if (i > 0) expect(rects[i - 1].right, lessThanOrEqualTo(rects[i].left));
      }
    }

    for (final size in [const Size(390, 844), const Size(320, 568)]) {
      tester.view.physicalSize = size;
      for (final language in ['de', 'en']) {
        appLanguage.value = language;
        await tester.pumpAndSettle();
        checkRow(['mode-tap', 'mode-hold'], size.width);
        checkRow(['target-5', 'target-10', 'target-15', 'random', 'target-custom'], size.width);
        final status = tester.widget<Text>(find.byKey(const Key('game-status')));
        expect(status.style?.fontSize, 13);
        expect(status.textAlign, TextAlign.center);
        if (size.height == 844) {
          expect(tester.getRect(find.byKey(const Key('difference-metric'))).bottom,
              lessThanOrEqualTo(size.height - 34));
          expect(tester.getRect(find.byKey(const Key('best-metric'))).bottom,
              lessThanOrEqualTo(size.height - 34));
        }
        expect(tester.takeException(), isNull);
      }
    }

    await tester.tap(find.byKey(const Key('mode-hold')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('hold')), findsOneWidget);
    await tester.tap(find.byKey(const Key('target-5')));
    await tester.pumpAndSettle();
    expect(find.text('5.0 s'), findsOneWidget);
    await tester.tap(find.byKey(const Key('target-custom')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('custom')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

}
