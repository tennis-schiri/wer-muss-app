# JUXILO – Veröffentlichungsreihenfolge

**Festgelegt am 18.12.2026.** Veröffentlichung der nativen Apps in dieser Reihenfolge, nicht parallel.

## 1. Wer muss?! – als erste App zeitnah veröffentlichen

Priorität **P1 / erster Store-Release**.

- Bestehende native Flutter-App als Produktbasis verwenden; Browser-Demo ist kein Store-Build.
- Mehrfinger-Erkennung, Countdown, Neustart, Seitenlayout und Sprachwechsel auf echten iPhones und Android-Geräten abnehmen.
- Release-Builds, Screenshots, Store-Texte, Datenschutz und Altersfreigabe fertigstellen.
- Werbefrei-In-App-Kauf und datenschutzkonforme Anzeigen gemäß `JUXILO_MONETARISIERUNG.md` umsetzen und testen, falls das beschlossene Monetarisierungsmodell bereits beim Launch gelten soll.
- Erst nach erfolgreichen Endgerätetests und Store-/Datenschutzprüfung zur Freigabe einreichen.

**Status:** Veröffentlichung priorisiert; noch nicht als veröffentlicht oder store-fertig bestätigt.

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

**Status:** Browser-Demo erweitert; native Punktlandung-App und Store-Veröffentlichung noch nicht bestätigt.

## Weitere JUXILO-Apps

Fingerchaos, Nicht kleckern!, Nur noch einmal! und Völlig daneben! folgen erst nach den beiden priorisierten Veröffentlichungen. Genaue Reihenfolge ist offen.

**Wichtig:** `juxilo.de` und `demo.juxilo.de` sind Websites und werden über getrennte GitHub-Actions-Workflows ausgerollt. Ein Website-Upload veröffentlicht **keine** native App in einem Store.
