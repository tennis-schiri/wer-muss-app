import 'dart:ui' show Size;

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

    appLanguage.value = 'en';
    await tester.pumpAndSettle();

    expect(find.text('WER MUSS?!'), findsOneWidget);
    expect(find.text('LET’S GO!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
