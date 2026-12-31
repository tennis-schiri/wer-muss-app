# AGENTS.md — Entwicklungsstandard 1.0

## Zusammenarbeit und Umfang
- Lies vor Änderungen die relevanten Projektdateien, aktuellen Branch und bestehenden Entscheidungen. Projektbezogene Ergänzungen unten und spezifischere AGENTS.md-Dateien gelten für ihren Bereich.
- Erfülle den Auftrag vollständig mit kleinen, überprüfbaren Änderungen. Erhalte bestehende Funktionen, Regeln, Design, Datenformate und Schnittstellen, sofern der Auftrag nichts anderes verlangt.
- Plane bei komplexen, riskanten oder mehrstufigen Aufgaben zuerst Änderungen, Risiken und Tests. Unterscheide gesicherte Fakten von Annahmen; weise auf Widersprüche hin. Frage nur bei einer echten Blockade oder einer notwendigen Entscheidung nach.
- Nutze bestehende Tools, Komponenten und Tests zuerst. Neue Abhängigkeiten, große Refactorings und Formatierungsänderungen nur bei begründetem Bedarf. Keine ungefragten Funktions-, Preis-, Marken- oder Versionsänderungen.

## Qualität und Sicherheit
- Prüfe den Diff und den aktuellen Stand vor jedem Commit bzw. PR. Bestehende fremde oder lokale Änderungen erhalten; keine unerwarteten Änderungen überschreiben.
- Führe die passenden vorhandenen Tests aus und prüfe betroffene Grenzfälle. UI: mobil/desktop bzw. native Zielgeräte, relevante Zustände, Lesbarkeit, Bedienbarkeit und reduzierte Bewegung. Reale Geräte- oder Browserprüfung ehrlich von statischen Tests unterscheiden.
- Tests mit Beispieldaten oder isolierten Testdiensten durchführen. Keine echten Buchungen, Nachrichten, Zahlungen oder produktiven Datenänderungen durch Tests auslösen.
- Keine Zugangsdaten, Tokens, private personenbezogene Daten oder Sessiondaten in Code, Git, Logs oder öffentlichen Artefakten. Nur bereits genehmigte Zugänge nutzen; Zugriffsbeschränkungen respektieren.
- Fehler untersuchen und sinnvoll beheben; nicht durch Abschalten von Tests oder Umgehen der Ursache kaschieren. Nicht ausgeführte oder fehlgeschlagene Prüfungen benennen.

## Auslieferung
- Vor einem Push Workflow-Trigger, Branch, Zielumgebung und Seiteneffekte prüfen; bei Unsicherheit einen isolierten Branch verwenden. Produktiv-Deployments, irreversible Aktionen und externe Veröffentlichungen nur entsprechend dem konkreten Auftrag; nie allein zur Demonstration auslösen.
- Nach autorisierter Veröffentlichung Ziel, Ausführungsstatus und tatsächliches Ergebnis prüfen. Ein Commit oder grüner Build ist kein Nachweis einer Live-Aktualisierung.
- Abschluss knapp berichten: Änderungen, Tests/Ergebnisse, offene Punkte und tatsächlicher Deployment-/Release-Status.

## Projektspezifische Ergänzung
### JUXILO – Wer muss?!, Punktlandung! und Web-Demos
- README.md, JUXILO_RELEASE_CHECKLIST.md, JUXILO_MONETARISIERUNG.md, JUXILO_DEPLOY.md, docs/MINI_APPS.md und apps/punktlandung/README.md beachten. Wer muss?! im Repo-Root, Punktlandung! in apps/punktlandung/, Browser-Demos in demo/, Markenwebsite in site/.
- Regeln, Modi, Touch-Verhalten, Spielzustände, persönliche Bestwerte, Haptik und DE/EN getrennt je App prüfen. Offline-Spiel erhalten, originale JUXILO-Assets/Logos und Gestaltung bewahren; keine fremden Spielassets übernehmen.
- Freier Zugang zu Spielmodi, keine Abos/Registrierung, freiwilliger Werbefrei-Kauf je App; Anzeigen nur mit aktuell genehmigter Strategie und passenden Consent-/Store-Vorgaben. 1.1-Interstitials entsprechend dokumentierter Entscheidung; Web-Demos werbefrei. Tests mit Testanzeigen und Store-Sandbox, keine echten Anzeigen anklicken oder echte Käufe auslösen.
- Version/Build, App-IDs, Store-Produkte und Release-Workflow je App eindeutig prüfen. flutter analyze --no-fatal-infos und flutter test im betreffenden App-Verzeichnis; Demo-Tests gemäß check-mini-apps.yml, z. B. node demo/tests/mobile-readiness.test.cjs und node demo/tests/punktlandung-release.test.cjs. Geräteabnahme iPhone/iPad gesondert.
- Deployments für JUXILO-Site, Browser-Demos, TestFlight, Xcode Cloud und Store sind verschiedene Ziele. Root-AGENTS.md nicht ungefragt in apps/punktlandung/ duplizieren (dieser Pfad triggert Builds). Wegen Xcode-Cloud-Konfiguration außerhalb GitHub und laufenden Releases Dokumentationsbranch bis bestätigtem sicheren Merge halten. Die repo-fremden score-review-Workflows nicht für JUXILO-Tests auslösen.
