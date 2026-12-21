# Wer muss?! – interne iOS-Monetarisierungsbeta (21.12.2026)

Die iOS-Implementierung verwendet den bisherigen Google Mobile Ads Flutter Plugin 6.x (einschließlich UMP) und StoreKit 2 über einen nativen MethodChannel. Keine neuen CocoaPods-Abhängigkeiten; die getrennte Punktlandung-App und Browser-Demos bleiben unverändert.

## 1. App Store Connect

App: Wer muss?! (Bundle-ID `de.juxilo.wermuss`).

- Monetarisierung → In-App-Käufe → Nicht verbrauchbar (Non-Consumable).
- Referenzname: Werbefrei.
- Produkt-ID exakt: `de.juxilo.wermuss.removeads`.
- Preisstufe für Deutschland: 1,99 € (Zielpreis, im Store bestätigen).
- DE: „Werbung entfernen“ – „Einmal kaufen und dauerhaft ohne Werbung spielen.“
- EN: „Remove ads“ – „Pay once and play without ads permanently.“
- Erforderliche Metadaten, Vereinbarungen und Review-Screenshot vervollständigen. Sandbox-Verfügbarkeit kann verzögert sein.
- TestFlight verwendet Sandbox-Käufe. Die App zeigt den tatsächlich von StoreKit gelieferten lokalisierten Preis an; ohne verfügbares Produkt ist die Kaufoption gesperrt. Wiederherstellung über Apple AppStore.sync().

## 2. Google AdMob

- iOS-App mit Bundle-ID `de.juxilo.wermuss` hinzufügen; Zielgruppe und Einstufung bestätigen.
- AdMob-App-ID (mit ~) in `ios/Runner/Info.plist` unter GADApplicationIdentifier einsetzen.
- Datenschutz und Mitteilungen (Privacy & messaging) → passende EU-Mitteilung erstellen und für diese App veröffentlichen. Ablehnen und Datenschutzoptionen korrekt konfigurieren.
- Banner-Anzeigenblock anlegen und Produktions-ID (mit /) für spätere Freigabe dokumentieren.
- Die interne Beta verwendet ausschließlich Googles iOS-Testbanner-ID `ca-app-pub-3940256099942544/2934735716`. Keine Einnahmen, kein Produktionsverkehr.
- Ohne echte AdMob-App-ID erscheint online nur eine **lokale Testvorschau**; keine SDK-Initialisierung oder Anzeigenanfrage durch den App-Code.
- Mit App-ID: UMP-Update, ggf. Einwilligungsformular, canRequestAds, bekannte negative Kaufberechtigung und NWPathMonitor-Verbindung müssen erfolgreich sein. Keine ad-basierten Unterbrechungen auf Spielflächen. Datenschutzoptionen im Info-Tab, sofern UMP sie verlangt.
- Öffentliche Freigabe erst nach Tests, Datenschutz-/Altersklassifizierung, Prüfung der SDKs inkl. Export-Compliance und Store-Privacy-Angaben, app-ads.txt sowie AdMob-Freigabe. Keine Tracking-Berechtigung wird in dieser Beta angefragt.

## 3. Abnahmetest

1. Startbildschirm Testwerbeplatz; auf kleinen iPhones kein Banner. Spieloberfläche stets werbefrei.
2. UMP: Ersteinwilligung, Ablehnung, erneutes Öffnen der Datenschutzoptionen; keine Anzeigenanfragen bei Fehler oder fehlender Freigabe.
3. Kauf mit TestFlight (kein realer Preisabzug), Abbruch, ausstehender Kauf, kaufberechtigtes Konto, Wiederherstellen. Kein Banner für berechtigte Nutzer, auch nach Neustart.
4. Flugmodus beim Start, während Werbung geladen wird und nach Kauf: Spiel uneingeschränkt verfügbar, keine neuen Anfragen und keine Banneranzeige. Kauf und Wiederherstellung nur online.
5. DE und EN: Preis aus StoreKit, Dialoge, Datenschutzhinweise; Mehrfingerregel und Countdown.
6. Erst bei erfolgreichem realem iPhone-Test den Beta-Stand freigeben. Produktionswerbung bleibt in diesem Stand deaktiviert.

Referenzen:
- https://developers.google.com/admob/flutter/privacy
- https://developers.google.com/admob/flutter/test-ads
- https://developer.apple.com/help/app-store-connect/manage-in-app-purchases/create-consumable-or-non-consumable-in-app-purchases/
- https://developer.apple.com/documentation/storekit/transaction/currententitlements
