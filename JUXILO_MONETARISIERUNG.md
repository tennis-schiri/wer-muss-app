# JUXILO – Monetarisierung und Release-Regeln

**Entscheidung:** aktualisiert am 19.12.2026  
**Status:** Produktentscheidung getroffen; erste native Testbanner-Integration vorhanden, Produktionsanzeigen und Werbefrei-Kauf noch nicht freigegeben.  
**Geltungsbereich:** Wer muss?!, Punktlandung!, Fingerchaos, Nicht kleckern!, Nur noch einmal!, Völlig daneben!, Gib weiter! (native iOS-/Android-Apps). Die Browser-Demos auf `demo.juxilo.de` bleiben ohne Werbung.

## Geschäftsmodell

1. **Alle sieben Apps kostenlos herunterladen und vollständig spielen.** Keine Paywall für Spielmodi, keine Registrierung, keine Abonnements.
2. **Dezente Werbung** trägt die laufende Finanzierung. Kleine Banner auf Start-, Menü- und gegebenenfalls Ergebnisscreens sowie unter dem Spielfeld in einem getrennten, fest reservierten Bereich, sofern sicher und regelkonform; keine Banner über aktiven Spiel- oder Touchflächen.
3. **Werbung entfernen** als freiwilliger **einmaliger, nicht verbrauchbarer In-App-Kauf**, Zielpreis **1,99 € pro App inklusive Umsatzsteuer** (vor Store-Freigabe und Tests final prüfen). Nach dem Kauf dauerhaft ohne Werbung; Wiederherstellen auf weiteren Geräten desselben Store-Kontos sicherstellen.
4. Keine Pflichtvideos, keine Sperren zum Fortspielen, keine Vollbildwerbung bei App-Start, keine Vollbildwerbung nach jeder Runde und keine manipulative Ansprache zur Freischaltung.
5. **Offline uneingeschränkt spielbar**, dann ohne Werbeabruf. Werbefrei-Käufe werden nach erfolgter Verifizierung lokal berücksichtigt. Für Kauf und Wiederherstellung kann zeitweise eine Internetverbindung notwendig sein.
6. Jede App ist eigenständig. Ein gemeinsamer Bundle- oder JUXILO-Pass ist **derzeit nicht beschlossen**.

## Anzeigenplatzierung und UX

- Für alle sieben Apps: Startbildschirm und optional ein fest reservierter Bannerbereich unterhalb des Spielfelds. Keine Überlagerung, kein Layoutsprung, ausreichend Abstand zu Spielflächen und Bedienelementen; auf zu kleinen Displays und bei erhöhtem Risiko versehentlicher Klicks ausblenden. Die Platzierung im Spiel ist eine Produktvorgabe unter Vorbehalt der AdMob-/Store-Regeln und erfolgreicher UX-Tests, keine bereits implementierte Freigabe.
- Wer muss?! und Punktlandung!: Multitouch-/Halteflächen und Neustart-Tasten müssen ausreichend Abstand zur Anzeige haben; im Zweifel nur Start-/Menübanner.
- Fingerchaos, Nicht kleckern!, Nur noch einmal!, Völlig daneben! und Gib weiter!: dieselben Regeln; insbesondere keine Werbung, die beim Weiterreichen des Geräts zu unbeabsichtigten Klicks führt.
- Interstitial- oder Rewarded-Ads werden **nicht** im ersten Release eingesetzt. Später nur nach bewusstem Produktentscheid und erneutem UX-Test.
- Keine Anzeige, wenn Nutzer „Werbung entfernen“ gekauft haben oder wenn noch keine datenschutzkonforme Anzeigenfreigabe möglich ist.

## Umsetzung – verbindliche Reihenfolge

- [ ] A. Alterseinstufung und Zielgruppe festlegen; bei Kinderzielgruppen Apple-/Google-Familienregeln und zulässige SDKs prüfen.
- [ ] B. AdMob-Konto, App-IDs und Anzeigenflächen pro Plattform einrichten; **Testanzeigen** für Entwicklung verwenden. IDs und reale Produktionsanzeigen erst nach Freigabe.
- [ ] C. Google Mobile Ads Flutter Plugin für native iOS-/Android-Apps integrieren; Browserdemos bleiben davon getrennt.
- [ ] D. Datenschutzgrundlagen: EU-Einwilligung über eine geeignete Google-zertifizierte CMP / UMP, Widerruf/Datenschutzeinstellungen, iOS ATT falls Tracking eingesetzt wird, Datenschutzerklärung sowie Store-Datenschutzangaben.
- [ ] E. Anzeigenverwaltung zentralisieren: Platzierungen nur auf freigegebenen Screens, bei fehlender Freigabe oder Offline keine Werbeanfragen, Tests für Anzeigenfehler und Layout.
- [ ] F. Nicht verbrauchbaren In-App-Kauf „Werbung entfernen“ für iOS und Android mit Wiederherstellung/Prüfung des Kaufstatus integrieren, **zunächst mit Store-Sandbox-Tests**.
- [ ] G. Echte Geräte auf iOS/Android testen: Multitouch, Countdown, Touch-Zonen, Werbefrei-Schaltung, Offline, Datenschutzdialoge, Darkmode, DE/EN und Barrierefreiheit.
- [ ] H. Erst nach Rechts-/Store-Review, Datenschutzprüfung und bestandenen Tests in die Stores geben.

**Technischer Ist-Zustand am 19.12.2026:** Native Flutter-Basis für „Wer muss?!“, sechs interaktive Browser-Demos, siebte App als Konzept. Google Mobile Ads SDK und ausdrücklich aktivierbares Debug-Testbanner für den Startbildschirm eingebunden; Build- und Gerätetests noch nicht bestätigt. Produktionsanzeigen, Banner unter Spielfeldern, UMP und Werbefrei-Kauf noch nicht umgesetzt bzw. freigegeben. Website-Texte dürfen das geplante Modell ankündigen, aber nicht behaupten, dass Werbung oder Kauf bereits verfügbar wären.

## Erfolg messen und nach drei Monaten prüfen

- Kennzahlen: aktive Nutzer, 1-/7-/30-Tage-Wiederkehr, App-Abstürze, tatsächliche Anzeigenimpressionen, eCPM, Werbeerlös, Werbefrei-Käufe, Supportanfragen; jeweils nur mit datenschutzkonform zulässiger Erfassung.
- Prüfen, ob Werbung die Nutzer stört bzw. Spielabbrüche verursacht; Werbung reduzieren oder abschalten, wenn der Ertrag den Nutzungsschaden nicht rechtfertigt.
- Budget/Tracking: keine unnötigen Server, keine bezahlten KI-APIs; Hosting und externe Gebühren transparent planen.

## Technische Referenzen

- Google Mobile Ads Flutter: https://developers.google.com/admob/flutter/quick-start
- Google UMP / Privacy für Flutter: https://developers.google.com/admob/flutter/privacy
- Apple In-App-Käufe / Wiederherstellung: https://developer.apple.com/in-app-purchase/
- Google Play Zielgruppe/Familien: https://support.google.com/googleplay/android-developer/answer/9893335

**Abgrenzung:** TENNILO ist nicht betroffen und bleibt nach derzeitiger Planung werbefrei.
