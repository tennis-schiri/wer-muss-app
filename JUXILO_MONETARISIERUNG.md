# JUXILO – Monetarisierung und Release-Regeln

**Entscheidung:** aktualisiert am 23.12.2026  
**Status:** Version 1.0 beider iOS-Apps am 23.12.2026 erneut eingereicht; Sandbox-Kauf erfolgreich bestätigt, tatsächliche Werbeauslieferung noch zu prüfen. Version 1.1: zusätzliche Interstitials für Wer muss?! und Punktlandung! beschlossen, noch nicht umgesetzt.  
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
- Interstitial- oder Rewarded-Ads werden **nicht** im ersten Release eingesetzt. Für Wer muss?! und Punktlandung! ist ab Version 1.1 Interstitial-Werbung nach den unten dokumentierten Grenzen beschlossen; andere Apps weiterhin nur nach eigenem Produktentscheid und UX-Test.
- Keine Anzeige, wenn Nutzer „Werbung entfernen“ gekauft haben oder wenn noch keine datenschutzkonforme Anzeigenfreigabe möglich ist.

## Version 1.1 – Wer muss?! und Punktlandung! (beschlossen 23.12.2026)

**Status: geplant, nach Freigabe von Version 1.0; keine Änderung an den laufenden 1.0-Einreichungen.**

- [ ] **Wer muss?!:** Startbildschirm-Banner beibehalten; Interstitial zwischen Runden nach jeweils fünf abgeschlossenen Spielrunden, frühestens 90 Sekunden nach der letzten Vollbildanzeige.
- [ ] **Punktlandung!:** identisches Werbemodell; Interstitial nur am natürlichen Übergang nach einem abgeschlossenen Versuch, nicht während der Zeitmessung.
- [ ] Je App und Plattform eigenen AdMob-Interstitial-Anzeigenblock anlegen; separate Ad-Unit-ID in der App konfigurieren, Testanzeigen in TestFlight/Entwicklung. Optional zusätzlich AdMob Frequency Capping als Sicherheitsgrenze nutzen.
- [ ] Gemeinsame konfigurierbare Runden- und Zeitgrenze (5 / 90 s); keine Vollbildwerbung beim Start, im laufenden Spiel oder vor der Ergebnisdarstellung. Ist eine Anzeige nicht verfügbar, ohne Verzögerung weiterspielen; keine nachträgliche Unterbrechung.
- [ ] Werbefrei einmalig 1,99 € pro App bleibt bestehen, vorhandene Käufe und Wiederherstellung schalten Banner und Interstitials vollständig ab. Alle Spielmodi weiterhin kostenlos; offline spielbar.
- [ ] UMP-/Datenschutzfreigabe respektieren, Datenschutz- und Store-Angaben gegen tatsächliche SDK-Nutzung prüfen; auf iPhone/iPad mit und ohne Werbefrei testen, insbesondere Zeitmessung/Multitouch, Offline, Ladefehler, Rundenwechsel und Wiederherstellung. Produktionsanzeigen erst nach erfolgreichem Test freigeben.

Die Entscheidung gilt zunächst nur für diese beiden Apps; die anderen JUXILO-Apps bleiben beim bestehenden Modell bis zu einer eigenen Entscheidung. Siehe [Release-Plan](JUXILO_RELEASE_PLAN.md).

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

## Monetarisierungsfreigabe der zwei iOS-Apps – 21.12.2026

**Stand:** AdMob-App- und Produktions-Banner-IDs sind in beiden nativen iOS-Projekten hinterlegt. Die AdMob-IDs und Kaufprodukte wurden am 21.12.2026 direkt in den Konsolen bestätigt. AdMob-Konto genehmigt; Apple Paid Apps Agreement aktiv. Die gemeinsame EU-Mitteilung war bereits dokumentiert, konnte aber in der aktuellen AdMob-Oberfläche nicht erneut geprüft werden. TestFlight fordert ausschließlich Googles Testbanner an, auch bei hinterlegter Produktions-ID.

| App | Apple-App-ID | In-App-Kauf (nicht verbrauchbar) | AdMob-App-ID | AdMob-Banner-ID (Produktion, nicht aktiv) |
| --- | --- | --- | --- | --- |
| Wer muss?! | 6849894337 | `de.juxilo.wermuss.removeads` | `ca-app-pub-7527767832465400~6516686624` | `ca-app-pub-7527767832465400/6570500827` |
| Punktlandung! | 6850179278 | `de.juxilo.punktlandung.removeads` | `ca-app-pub-7527767832465400~1473925112` | `ca-app-pub-7527767832465400/7791921455` |

**Einmalig 1,99 € pro App (Deutschland), in der aktuellen Preisübersicht beider Kaufprodukte bestätigt.** Keine Abos. StoreKit liefert den lokalisierten Preis. Produktname DE: „Werbung entfernen“; Beschreibung: „Entferne dauerhaft alle Werbeanzeigen.“ EN: “Remove Ads”; “Permanently remove all ads.”

### AdMob bis zur Veröffentlichung vorbereiten

- [x] Getrennte App-/Banner-IDs im iOS-Projekt; ausschließlich Test-ID für die Beta.
- [x] `site/app-ads.txt` für das gemeinsame Publisher-Konto `pub-7527767832465400` angelegt; Website-Deploy vom 21.12.2026 ([Run 50830329733](https://github.com/tennis-schiri/wer-muss-app/actions/runs/50830329733)) erfolgreich, inkl. Übertragung der Datei nach https://juxilo.de/app-ads.txt. Inhalt stimmt exakt mit dem persönlichen AdMob-Snippet überein. Direkte HTTP-Erreichbarkeit konnte nicht unabhängig bestätigt werden; AdMob hat noch keine app-ads.txt-Anfragen erfasst.
- [x] AdMob-Konto genehmigt; App-ID und jeweils ein aktiver Banner-Anzeigenblock pro iOS-App direkt bestätigt. Beide Apps: Überprüfung nötig, Anzeigenbereitstellung begrenzt, Shop hinzufügen. Keine Duplikate angelegt.
- [ ] EU-Mitteilung (DE/EN mit Ablehnung) erneut im Dashboard kontrollieren und UMP auf dem iPhone testen; die Datenschutz-Oberfläche blieb beim erneuten Aufruf leer.
- [ ] Nach erfolgreicher Geräteprüfung das Bannerlayout / die adaptive Größe abnehmen und Produktionsanzeigen ausdrücklich freigeben. Die aktuelle Beta bleibt unverändert.
- [ ] Nach der App-Store-Veröffentlichung die jeweiligen öffentlichen Store-Einträge in AdMob verknüpfen, `app-ads.txt` verifizieren und App-Readiness-Prüfung abwarten.

### App Store Connect: Werbefrei

- [x] StoreKit-2-Berechtigung, Kauf, Wiederherstellung und dynamischer Preis im Code beider Apps.
- [x] Produkte in [Wer muss?!](https://appstoreconnect.apple.com/apps/6849894337/distribution/iaps/6850234872) und [Punktlandung!](https://appstoreconnect.apple.com/apps/6850179278/distribution/iaps/6850237249) direkt geprüft: korrekte IDs, nicht verbrauchbarer Typ, 1,99 € (DE), DE/EN-Lokalisierungen, Verfügbarkeit in allen 175 Store-Regionen (unverändert), Status Prepare for Submission; Apple Paid Apps Agreement aktiv. Bestehende Produkte nicht neu angelegt.
- [ ] TestFlight: Werbefrei-Dialog in jeder App öffnen, Preis und Sandbox-Kauf testen. Je App einen echten Screenshot des Kaufdialogs (mit Kaufangebot) für App Review sichern.
- [x] Review-Hinweis (EN) in beiden vorhandenen Kaufprodukten gespeichert: “On the welcome screen, tap ‘Go ad-free’ (German: ‘Werbefrei’). The dialog offers a one-time non-consumable purchase to remove ads permanently. The price is supplied by StoreKit. ‘Restore purchases’ is available in the same dialog. No account is required to play.”
- [ ] Je App den echten Review-Screenshot nach Gerätetest hochladen; beide Screenshot-Felder sind noch leer.
- [ ] Erst nach den Gerätetests den ersten nicht verbrauchbaren Kauf zusammen mit der jeweiligen neuen App-Version zur Prüfung einreichen. Keine Einreichung/Veröffentlichung jetzt. Vor Produktionsfreigabe Datenschutztexte und App-Store-/AdMob-Datenschutz- und Altersangaben an tatsächliche Einstellungen anpassen.

Referenzen: [AdMob app-ads.txt](https://support.google.com/admob/answer/9363762), [AdMob App-Verifizierung](https://support.google.com/admob/answer/14538460), [Apple IAP-Angaben](https://developer.apple.com/help/app-store-connect/reference/in-app-purchases-and-subscriptions/in-app-purchase-information/), [Apple erste In-App-Kauf-Einreichung](https://developer.apple.com/help/app-store-connect/manage-submissions-to-app-review/submit-an-in-app-purchase).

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
