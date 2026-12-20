import 'package:flutter/material.dart';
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

    await tester.pumpWidget(const WerMussApp());
    await tester.pumpAndSettle();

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
}
