# AGENTS.md — JUXILO Mini-Apps

Entwicklungsstandard 1.1, angepasst an die bestehenden Produkte.

## Arbeitsweise
- Aktuellen Branch, betroffene Dateien und freigegebene Projektentscheidungen lesen. Bei komplexen Aufgaben messbare Erfolgskriterien, Risiken und Tests vorab definieren. Bekannte Fehler reproduzieren, kleinste tragfähige Änderung wählen, Nachbarfälle prüfen. Bestehende Regeln, Daten, Design und Schnittstellen erhalten.
- Unabhängige Teile abschließen; echte Blockaden oder widersprüchliche Vorgaben benennen. Keine ungefragten Funktionen, Abhängigkeiten, Preise oder Versionsänderungen.
- Vor Commit/PR Diff, Zweige, Workflow-Trigger und Seiteneffekte prüfen; bei Unsicherheit isolierten Branch nutzen. Keine Zugangsdaten, privaten Kundendaten oder Store-Credentials in Code oder Logs. Abschluss mit Änderungen, konkreten Tests und offenen Punkten.

## Produkte und Quellen
- Wer muss?!: native Flutter-App im Repository-Stamm (`lib/`, `test/`, `ios/`, `pubspec.yaml`). Punktlandung!: eigener Flutter-Code und eigene Version in `apps/punktlandung/`. `demo/` sind Browser-Prototypen; `site/` ist der öffentliche JUXILO-Auftritt. Kein Browser-Prototyp ist ein nativer Store-Build.
- Bestehendes Spielverhalten und DE/EN, native App-IDs, freigegebene Icons und JX04-Marke erhalten. Neue App-Regeln nur aus aktuellen Produktentscheidungen; historische Entwürfe im README/Release-Plan nicht als aktuellen Store-Status ausgeben.
- [JUXILO_MONETARISIERUNG.md](JUXILO_MONETARISIERUNG.md) und [JUXILO_RELEASE_CHECKLIST.md](JUXILO_RELEASE_CHECKLIST.md) sind die projektspezifische Grundlage. Keine ungefragte Monetarisierungsänderung. Offline spielbar, keine verpflichtenden Videos oder Paywall. Kaufstatus/Wiederherstellung, Datenschutz-/Einwilligungsfreigabe und sichere Anzeigenplatzierung schützen; niemals echte Anzeigen testweise anklicken. Auch spätere Anzeigen nach den jeweils freigegebenen Regeln testen.
- Wer muss?!: Mehrfinger-/Countdown- und Abhebeverhalten, Wiederholung; Punktlandung!: Start/Stopp und Halten/Loslassen, getrennte Zielzeiten/Bestwerte, Abbruch, Blindmodus. Browser-Demos und native Apps separat prüfen, Änderungen bewusst übertragen.

## Prüfungen
- Weblogik: `for f in demo/tests/*.cjs; do node "$f" || exit 1; done`.
- Beide nativen Projekte jeweils im eigenen Ordner: `flutter pub get`, `flutter analyze --no-fatal-infos`, `flutter test`. Nur Test-/Mock-Daten; weder Signierung noch Upload.
- Qualitäts-Gate im PR: [quality-check.yml](.github/workflows/quality-check.yml). Bestehende Browser-/Website-Checks weiter verwenden; [Qualitätsbasis](docs/QUALITY-BASELINE.md) erklärt Testgrenzen und nächste Abnahme.
- Echte Mehrfinger-, Zeitmessungs-, Unterbrechungs-, Offline-, Anzeigen-/Kauf- und kleine/mehrsprachige Display-Tests am Gerät bleiben eigenständige Freigabeschritte.

## Veröffentlichung
- `site/` und `demo/` haben getrennte Live-Deployments; siehe [JUXILO_DEPLOY.md](JUXILO_DEPLOY.md) und aktuelle Workflow-Trigger. Native Releases, Beta-Builds, TestFlight, Store und Website sind separate Schritte. Keine Veröffentlichung aus einem Qualitätstest; Xcode-Cloud-Trigger vor main-Push prüfen.
- In diesem Repository befinden sich auch separate TENNILO-Score-Review-Workflows. Sie gehören nicht zum JUXILO-Qualitäts-Gate und werden hier weder verändert noch gestartet.
- Nur ausdrücklich beauftragte Veröffentlichung durchführen. Anschließend tatsächliches Ziel und Inhalt prüfen; Upload und Store-Verfügbarkeit nicht aus einem grünen Check ableiten.
