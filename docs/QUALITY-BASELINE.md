# JUXILO — Qualitätsbasis und Abnahme

Stand 02.01.2027, Basis-Commit `3cce6a86d5d8866ac9f2d26a118984f453b9416f`. Keine Produkt- oder Releaseänderung.

## Lokale Baseline

Node v24.24.0, 15 erforderliche Dateien mit Git-Blob-SHAs des Basis-Commits abgeglichen:

| Prüfskript | Ergebnis |
| --- | --- |
| coffee-physics.test.cjs | bestanden: Neigung, Überlauf, Nachfüllen |
| gib-weiter.test.cjs | bestanden: drei Modi, Timer, Ende, Neustart, Abbruch |
| mobile-readiness.test.cjs | bestanden: mobile Demos, Initialisierung, Eingaben, Layout-Konfiguration |
| punktlandung-release.test.cjs | bestanden: Halten/Loslassen, Frühverlust, Rekorde, Dezimal-/Zufallszeit, Tastatur |

Reproduzieren aus Repo-Stamm: `for f in demo/tests/*.cjs; do node "$f" || exit 1; done`.

## PR-Qualitäts-Gate

Die neue, rein lesende CI prüft die vier Web-Prüfskripte sowie Flutter-Analyse und Unit-/Widget-Tests in beiden App-Verzeichnissen unabhängig. GitHub-Web-Checks für `site/` und `demo/` bleiben erhalten. Keine iOS-Signierung, keine signierten Builds, keine Live-FTPS-Aufträge und keine Store-Aktionen im Gate.

## Freigabematrix

| Bereich | Normalfall | Fehler-/Grenzfälle |
| --- | --- | --- |
| Wer muss?! | Auswahl mit zwei Fingern | vorzeitiges Abheben, zusätzlicher Finger, Unterbrechung |
| Punktlandung! | gültiger Versuch und Bestwert | zu frühes Loslassen, Abbruch, eigene Dezimalzeit/Zufall, Bestwerte je Modus |
| Beide | Sprache und Offline-Spiel | kleiner Bildschirm, Hintergrund/Sperre, Neustart, persistierte Einstellungen |
| Werbung/Kauf | Testbanner bzw. Sandbox-Kauf | offline, fehlende Einwilligung, erworbenes Werbefrei-Recht, Wiederherstellen, keine echte Werbeinteraktion |

Lokale Linux-Umgebung: kein Flutter/Xcode; keine native Kompilierung, Gerätetests, echten Anzeigen, Store-Käufe oder Veröffentlichungen ausgeführt. Die CI kann Flutter-Tests nachholen, kann echte Geräte-/Store-Abnahme aber nicht ersetzen. Maßgeblich sind aktuelle [Release-Checkliste](../JUXILO_RELEASE_CHECKLIST.md) und [Monetarisierung](../JUXILO_MONETARISIERUNG.md); historische Angaben darin nicht ohne neuen Nachweis als aktuellen Store-Stand behandeln.
