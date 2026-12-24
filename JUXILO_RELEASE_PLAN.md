# JUXILO – Veröffentlichungsreihenfolge

**Aktualisiert am 23.12.2026.** Die native Erstveröffentlichung von Wer muss?! und Punktlandung! ist priorisiert; beide iOS-1.0-Versionen wurden am 23.12. nach erfolgreichen Sandbox-Käufen (Build 35 bzw. 10) mit Review-Videos erneut eingereicht (zuletzt bestätigt: Waiting for Review; noch nicht veröffentlicht). Die älteren Statusabschnitte dokumentieren den damaligen Stand. Weitere Apps folgen wie unten priorisiert.

## 1. Wer muss?! – als erste App zeitnah veröffentlichen

Priorität **P1 / erster Store-Release**.

- Bestehende native Flutter-App als Produktbasis verwenden; Browser-Demo ist kein Store-Build.
- Mehrfinger-Erkennung, Countdown, Neustart, Seitenlayout und Sprachwechsel auf echten iPhones und Android-Geräten abnehmen.
- Release-Builds, Screenshots, Store-Texte, Datenschutz und Altersfreigabe fertigstellen.
- Werbefrei-In-App-Kauf und datenschutzkonforme Anzeigen gemäß `JUXILO_MONETARISIERUNG.md` umsetzen und testen, falls das beschlossene Monetarisierungsmodell bereits beim Launch gelten soll.
- Erst nach erfolgreichen Endgerätetests und Store-/Datenschutzprüfung zur Freigabe einreichen.

**Status:** Veröffentlichung priorisiert; noch nicht als veröffentlicht oder store-fertig bestätigt.

### Apple-Vorbereitung – 20.12.2026

- App Store Connect: **Wer muss?!**, iOS 1.0, Status „Prepare for Submission“.
- Registrierte Bundle-ID: `de.juxilo.wermuss`; Apple-App-ID: `6849894337`; SKU: `JUXILO-WER-MUSS-IOS`.
- Deutsche und englische (US) Store-Beschreibung, Werbetext, Keywords und Review-Hinweise angelegt; Login ist nicht erforderlich.
- Vorbereitung der nativen iOS-Projektdateien auf dem Mac: `bash scripts/prepare-ios.sh` (im Repository). Die Bundle-ID wird für Runner und RunnerTests gesetzt; AdMob bleibt bei der Entwicklungskonfiguration.
- GitHub Actions „iPhone-Build prüfen (manuell)“ bietet einen **unsignierten** Geräte-Build oder Simulator-Build; bei Änderungen am iOS-Build-Setup auf main wird der Geräte-Build automatisch geprüft. Kein App-Store-Upload aus diesem Workflow.
- Offen: signierter Build (Xcode/Apple-Team bzw. eigener Upload-Workflow), Geräteabnahme, finaler App-Icon, Screenshots, Support/Datenschutz, Altersfreigabe, Monetarisierung bzw. In-App-Kauf und tatsächliche Einreichung. Keine Veröffentlichung erfolgt.

[App Store Connect](https://appstoreconnect.apple.com/apps/6849894337/distribution)

## 2. Punktlandung! – als zweite App

Priorität **P2 / nach Wer muss?!**.

### Verbindliche Spielregeln (Browser-Demo seit Dezember 2026)

- Drei feste Zielzeiten: **5 / 10 / 15 Sekunden**.
- Freie Zielzeit: **0,1 bis 999,9 Sekunden**, maximal eine Nachkommastelle.
- Zufallszielzeit: **3,0 bis 15,0 Sekunden** in 0,1-Sekunden-Schritten.
- Die Zufallszeit ist **vor Beginn des Versuchs deutlich sichtbar**.
- **Finger auflegen und gedrückt halten** startet die Zeit; **Loslassen** beendet die Runde.
- Wer **vor Erreichen der Zielzeit** loslässt, verliert diese Runde automatisch; es wird kein Bestwert gespeichert.
- Bei Loslassen ab Zielzeit wird die positive Abweichung gewertet. Bestwerte je fester/eigener Zeit und separat für den Zufallsmodus.
- Ein abgebrochener Touch-/Pointer-Vorgang zählt als verlorene Runde.
- Nach einer Zufallsrunde wird die nächste Zufallszeit **bewusst** gezogen und erneut vor dem Start angezeigt.
- Desktop-Tastatur: Leertaste drücken/halten/loslassen; optional Enter bei fokussierter Spieltaste.
- Verdeckte laufende Uhr bleibt als Schwierigkeitsvariante.

### Technische Reihenfolge

1. Browser-Demo und mobile Steuerung automatisiert prüfen.
2. Spielmechanik anschließend in die **native** iOS-/Android-App übernehmen; Browser-Code allein ist kein App-Store-Release.
3. Auf echten Geräten testen, besonders Pointer-/Touch-Abbruch, Berechtigungen, Displaygrößen, Sperrbildschirm, Zehntelsekunden und Blindmodus.
4. App-Store-/Play-Store-Anforderungen, Monetarisierung und Datenschutz vor Veröffentlichung abschließen.

**Status, 21.12.2026:** Native Flutter-Beta unter `apps/punktlandung/` mit eigenem iOS-Projekt (registrierte Bundle-ID `de.juxilo.punktlandung`), separatem macOS-Build-Workflow, DE/EN, lokalen Bestwerten, Testbanner-Option angelegt. Codeanalyse, Unit-/Widget-Tests und der erste unsignierte iOS-Gerätebuild sind in [GitHub Actions](https://github.com/tennis-schiri/wer-muss-app/actions/runs/50758393537) erfolgreich abgeschlossen. [App Store Connect](https://appstoreconnect.apple.com/apps/6850179278/distribution): iOS 1.0, Apple-App-ID `6850179278`, SKU `JUXILO-PUNKTLANDUNG-IOS`; App und Bundle-ID registriert, deutsche/englische (US) Beschreibungen, Werbetexte, Keywords, Untertitel, Support-/Marketing-URL und Kategorie Games/Casual gespeichert. Kein Login erforderlich. Interne TestFlight-Gruppe „Punktlandung! – Interner Betatest“ mit einem Tester, automatischer Verteilung regulärer Xcode-Builds und Beta-Informationen eingerichtet. Version 1.0.0, Build 1 ist nach erfolgreichem signiertem GitHub-Upload am 21.12.2026 in TestFlight sichtbar und der internen Gruppe zugewiesen; Testerstatus „Invited“, Installation noch nicht bestätigt. Endgerätetests, Review-Kontakt, Screenshots, Datenschutz-/Altersangaben und Veröffentlichung sind noch offen. Original-Icon hochauflösend, Produktionsanzeigen/Einwilligung und Werbefrei-Kauf bleiben offen. [TestFlight-Gruppe](https://appstoreconnect.apple.com/apps/6850179278/testflight/groups/051157e2-98d4-4a8f-af9f-51c778f52803). Der manuelle GitHub-Actions-Workflow für automatische Signierung und Upload (`.github/workflows/punktlandung-testflight.yml`) ist mit getrennten Environment Secrets eingerichtet und erfolgreich verifiziert ([Lauf 50793420636, Versuch 2](https://github.com/tennis-schiri/wer-muss-app/actions/runs/50793420636)). Der Developer-Key reichte für die Entwicklungssignatur, nicht für die Cloud-Verteilungssignatur; der erfolgreiche zweite Versuch nutzte einen Admin-Team-Key. Nicht mehr benötigte Schlüssel nach Freigabe widerrufen. SDK-Hinweis von Apple (ITMS-90725): Build 1 verwendet iOS 26.5 SDK; laut Zustellmail benötigen neue Uploads ab April 2027 das iOS 27 SDK/Xcode 27 oder neuer. Xcode-Cloud-Onboarding ist optional und für diese App noch nicht initialisiert. Siehe [Punktlandung README](apps/punktlandung/README.md).

## Version 1.1 – Wer muss?! und Punktlandung! (beschlossen 23.12.2026)

**Status: geplant, nach Freigabe von Version 1.0; keine Änderung an den laufenden 1.0-Einreichungen.**

- [ ] **Wer muss?!:** Startbildschirm-Banner beibehalten; Interstitial zwischen Runden nach jeweils fünf abgeschlossenen Spielrunden, frühestens 90 Sekunden nach der letzten Vollbildanzeige.
- [ ] **Punktlandung!:** identisches Werbemodell; Interstitial nur am natürlichen Übergang nach einem abgeschlossenen Versuch, nicht während der Zeitmessung.
- [ ] Je App und Plattform eigenen AdMob-Interstitial-Anzeigenblock anlegen; separate Ad-Unit-ID in der App konfigurieren, Testanzeigen in TestFlight/Entwicklung. Optional zusätzlich AdMob Frequency Capping als Sicherheitsgrenze nutzen.
- [ ] Gemeinsame konfigurierbare Runden- und Zeitgrenze (5 / 90 s); keine Vollbildwerbung beim Start, im laufenden Spiel oder vor der Ergebnisdarstellung. Ist eine Anzeige nicht verfügbar, ohne Verzögerung weiterspielen; keine nachträgliche Unterbrechung.
- [ ] Werbefrei einmalig 1,99 € pro App bleibt bestehen, vorhandene Käufe und Wiederherstellung schalten Banner und Interstitials vollständig ab. Alle Spielmodi weiterhin kostenlos; offline spielbar.
- [ ] UMP-/Datenschutzfreigabe respektieren, Datenschutz- und Store-Angaben gegen tatsächliche SDK-Nutzung prüfen; auf iPhone/iPad mit und ohne Werbefrei testen, insbesondere Zeitmessung/Multitouch, Offline, Ladefehler, Rundenwechsel und Wiederherstellung. Produktionsanzeigen erst nach erfolgreichem Test freigeben.

Die Entscheidung gilt zunächst nur für diese beiden Apps; die anderen JUXILO-Apps bleiben beim bestehenden Modell bis zu einer eigenen Entscheidung. Siehe [Monetarisierung](JUXILO_MONETARISIERUNG.md).

### Separate Beta-Apps (beschlossen 23.12.2026)

**Stand 25.12.2026:** Separate Apple-App-IDs und App-Store-Connect-Einträge angelegt. Gemeinsamer isolierter Beta-Workflow eingerichtet (`juxilo-beta-testflight.yml`, Version 1.1.0); Beide internen TestFlight-Gruppen mit automatischer Verteilung und Micha als Tester angelegt. Separate nicht verbrauchbare Sandbox-Produkte (`de.juxilo.wermuss.beta.removeads`, `de.juxilo.punktlandung.beta.removeads`) mit 1,99 € Testpreis, deutschem Text und Deutschland-Verfügbarkeit eingerichtet. Build 1 an bereits vorhandener Sichtbarkeitswarnung gescheitert; Annotation korrigiert, Build 2 gestartet. Build-, Installations- und Sandbox-Abnahme noch offen. Keine Veröffentlichung der Beta-Apps im Store.

- [x] Wer muss?! Beta: eigene Bundle-ID `de.juxilo.wermuss.beta` und eigener App-Store-Connect-/TestFlight-Eintrag, ausschließlich für Betatests.
- [x] Punktlandung! Beta: eigene Bundle-ID `de.juxilo.punktlandung.beta` und eigener App-Store-Connect-/TestFlight-Eintrag, ausschließlich für Betatests.
- [ ] Beta-Varianten mit gekennzeichnetem App-Icon, eigenem Anzeigenamen und getrennten lokalen Spielständen; parallele Installation neben beiden offiziellen Store-Apps auf iPhone/iPad testen.
- [ ] Gemeinsame Codebasis je Produkt, getrennte Build-Konfigurationen, Signierung und automatische TestFlight-Workflows. Produktions-Bundle-IDs, Store-Einträge und Release-Workflows unverändert lassen.
- [ ] Nur Testanzeigen in den Beta-Varianten; separate Sandbox-Kaufprodukte für die Beta-Bundle-IDs einrichten und testen. Produktive Werbefrei-Käufe bleiben den offiziellen Apps zugeordnet.
- [ ] Version 1.1 zuerst in den Beta-Apps testen; vor Store-Einreichung zusätzlich den regulären Produktionsbuild über TestFlight bzw. geeignete Geräte-QA abnehmen.

### Werbefrei-Geschenkcodes für beide offiziellen iOS-Apps (beschlossen 23.12.2026)

**Stand 25.12.2026:** Je App kostenloses Angebot und 500 Einmalcodes bis 31.01.2027 erstellt; Listen privat in der JUXILO-Dateibibliothek abgelegt. Einlösung und Kaufwiederherstellung noch zu testen.

- [x] In App Store Connect je App ein kostenloses Angebot (Free Offer) für den bestehenden dauerhaften Werbefrei-Kauf anlegen: Wer muss?! und Punktlandung!
- [x] Codes für Micha selbst, Familie und Freunde bereitstellen; Anzahl und Gültigkeit nach Bedarf festlegen. Bevorzugt private Custom Codes mit begrenzter Einlösungszahl und kurzer Laufzeit für den kleinen Empfängerkreis (Apple verlangt bei zufällig generierten Einmalcodes mindestens 500 pro Charge). Codes nicht öffentlich in GitHub oder auf der Website ablegen.
- [ ] Auf den regulären App-Store-Versionen mit privatem Apple-Account einlösen, dauerhafte Werbefreiheit und Kaufwiederherstellung testen. Sandbox-Käufe und Beta-Apps bleiben getrennt. Auch zukünftige Interstitials müssen durch die Freischaltung deaktiviert sein.
- [ ] Regulärer Preis bleibt 1,99 € pro App; keine Änderung an den laufenden Einreichungen, keine versteckte Entwicklerfreischaltung und kein neuer Build allein für die Code-Erstellung vorgesehen.

Apple-Dokumentation: [Angebotscodes für In-App-Käufe](https://developer.apple.com/help/app-store-connect/manage-in-app-purchases/create-offer-codes-for-in-app-purchases/).

## 3. Gib weiter! – dritte Veröffentlichung (siebtes JUXILO-Produkt)

Priorität **P3 / nach Punktlandung!**.

- Partyspiel ohne Anmeldung oder feste Spielerzahl: Smartphone in der Runde weiterreichen; wer es beim Ablauf des unsichtbaren Zufallstimers hält, verliert.
- Drei Modi: Schnell (5–15 s), Normal (15–45 s), Nervenkitzel (30–90 s). Die konkrete Laufzeit wird nicht angezeigt.
- Tickgeräusche, gelegentliche Vibrationen und eine spielerische virtuelle Explosion als Rundensignal; Ton und Vibration abschaltbar.
- Einfacher Start, Abbrechen und Neustart; Timer bei Abbruch und Verlassen der App zuverlässig beenden. Keine Aufforderung, das Gerät zu werfen.
- Deutsch/Englisch, offline spielbar; kostenlos mit dezenten Bannern oder einmalig 1,99 € werbefrei pro App gemäß Monetarisierungskonzept.
- Zunächst Browser-Prototyp, dann native App; Endgerätetests und Store-Prüfung vor Veröffentlichung.

**Status:** Konzept beschlossen am 19.12.2026; spielbarer Browser-Prototyp im Repository, Live-Upload und Gerätetests noch zu bestätigen. Native App noch nicht entwickelt. Name noch nicht auf Verfügbarkeit geprüft.

## Weitere JUXILO-Apps

Fingerchaos, Nicht kleckern!, Nur noch einmal! und Völlig daneben! folgen nach den drei priorisierten Veröffentlichungen. Genaue Reihenfolge ist offen.

## Unverbindlicher Zeitrahmen

Wer muss?!: Januar 2027 (iOS-Ziel 10.01., abhängig von Tests und Freigabe); Punktlandung!: Februar 2027; Gib weiter!: danach, frühestens März 2027 als Planungsannahme. Android-Termine hängen auch von den Store-Testanforderungen ab. Weitere Apps erst nach Kapazität und erfolgreicher Freigabe der vorherigen Apps.

**Wichtig:** `juxilo.de` und `demo.juxilo.de` sind Websites und werden über getrennte GitHub-Actions-Workflows ausgerollt. Ein Website-Upload veröffentlicht **keine** native App in einem Store.
