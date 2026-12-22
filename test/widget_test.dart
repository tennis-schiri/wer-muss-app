import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wer_muss/language.dart';
import 'package:wer_muss/main.dart';

void main() {
  testWidgets('Wer muss?! starts in German and supports English',
      (tester) async {
    // Use a portrait iPhone viewport rather than the default wide test view.
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(430, 932);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final originalLanguage = appLanguage.value;
    addTearDown(() => appLanguage.value = originalLanguage);
    appLanguage.value = 'de';

    const channel = MethodChannel('de.juxilo.wermuss/monetization');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel,
        (call) async => call.method == 'appVersion' ? {'version': '1.0.0', 'build': '42'} : null);
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null));
    await tester.pumpWidget(const WerMussApp());
    await tester.pumpAndSettle();

    expect(find.text('Version: 1.0.0 · Build 42'), findsOneWidget);
    expect(find.text('WER MUSS?!'), findsOneWidget);
    expect(find.text('LOS GEHT’S!'), findsOneWidget);
    expect(find.byWidgetPredicate((widget) => widget is Image &&
        widget.image is AssetImage &&
        (widget.image as AssetImage).assetName == 'assets/branding/wm04b.png'),
        findsOneWidget);

    appLanguage.value = 'en';
    await tester.pumpAndSettle();

    expect(find.text('WER MUSS?!'), findsOneWidget);
    expect(find.text('LET’S GO!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Legal and privacy information is available in DE and EN',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(430, 932);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final originalLanguage = appLanguage.value;
    addTearDown(() => appLanguage.value = originalLanguage);
    appLanguage.value = 'de';

    await tester.pumpWidget(const WerMussApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Anleitung und rechtliche Hinweise'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(Tab, 'Impressum'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Michael Wiedeck'), findsWidgets);
    expect(find.textContaining('Entwurf:'), findsNothing);

    final privacyTab = find.widgetWithText(Tab, 'Datenschutz');
    await tester.ensureVisible(privacyTab);
    await tester.tap(privacyTab);
    await tester.pumpAndSettle();
    expect(find.text('Datenschutzhinweise'), findsOneWidget);
    expect(find.text('1. Verantwortlicher'), findsOneWidget);
    appLanguage.value = 'en';
    await tester.pumpAndSettle();
    expect(find.text('Privacy notice'), findsOneWidget);
    expect(find.text('1. Controller'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('First finger lifted in an active round loses immediately',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(430, 932);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final originalLanguage = appLanguage.value;
    addTearDown(() => appLanguage.value = originalLanguage);
    appLanguage.value = 'de';

    await tester.pumpWidget(const WerMussApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('LOS GEHT’S!'));
    await tester.pumpAndSettle();

    final area = tester.getRect(find.byKey(const ValueKey('play-area')));
    final a = await tester.startGesture(area.topLeft + const Offset(90, 110), pointer: 41);
    final b = await tester.startGesture(area.topRight + const Offset(-90, 140), pointer: 42);
    final c = await tester.startGesture(area.bottomLeft + const Offset(90, -110), pointer: 43);
    await tester.pump();
    expect(find.text('NICHT LOSLASSEN'), findsOneWidget);
    expect(find.text('DU MUSST!'), findsNothing);

    await b.up();
    await tester.pump();
    expect(find.text('ZU FRÜH LOSGELASSEN'), findsOneWidget);
    expect(find.text('DU MUSST!'), findsOneWidget);
    expect(find.byKey(const ValueKey('selected-finger-42')), findsOneWidget);
    expect(find.byKey(const ValueKey('selected-finger-41')), findsNothing);
    expect(find.text('NICHT LOSLASSEN'), findsNothing);

    await a.up();
    await c.up();
    await tester.pump(const Duration(seconds: 12));
    expect(find.byKey(const ValueKey('selected-finger-42')), findsOneWidget);
    expect(find.text('ZU FRÜH LOSGELASSEN'), findsOneWidget);

    await tester.tap(find.text('NOCHMAL! ↻'));
    await tester.pumpAndSettle();
    expect(find.text('DU MUSST!'), findsNothing);
    expect(find.byKey(const ValueKey('selected-finger-42')), findsNothing);
    expect(find.text('ALLE FINGER'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('No loss before two fingers; system cancellation aborts the round',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(430, 932);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final originalLanguage = appLanguage.value;
    addTearDown(() => appLanguage.value = originalLanguage);
    appLanguage.value = 'de';

    await tester.pumpWidget(const WerMussApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('LOS GEHT’S!'));
    await tester.pumpAndSettle();
    final area = tester.getRect(find.byKey(const ValueKey('play-area')));
    final first = await tester.startGesture(area.topLeft + const Offset(90, 110), pointer: 51);
    await tester.pump();
    await first.up();
    await tester.pump();
    expect(find.text('DU MUSST!'), findsNothing);

    final a = await tester.startGesture(area.topLeft + const Offset(90, 110), pointer: 52);
    final b = await tester.startGesture(area.topRight + const Offset(-90, 140), pointer: 53);
    await tester.pump();
    expect(find.text('NICHT LOSLASSEN'), findsOneWidget);
    await b.cancel();
    await a.up();
    await tester.pumpAndSettle();
    expect(find.text('DU MUSST!'), findsNothing);
    expect(find.text('ALLE FINGER'), findsOneWidget);

    appLanguage.value = 'en';
    await tester.pumpAndSettle();
    final left = await tester.startGesture(
      area.topLeft + const Offset(90, 110), pointer: 54);
    final right = await tester.startGesture(
      area.topRight + const Offset(-90, 140), pointer: 55);
    await tester.pump();
    expect(find.text('KEEP HOLDING'), findsOneWidget);
    await left.up();
    await right.up();
    await tester.pumpAndSettle();
    expect(find.text('RELEASED TOO SOON'), findsOneWidget);
    expect(find.byKey(const ValueKey('selected-finger-54')), findsOneWidget);
    expect(find.text('YOU’RE IT!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
