# JUXILO – Release-Check Wer muss?! & Punktlandung!
Stand: 22.12.2026 (vor der finalen Geräteabnahme; keine Einreichung ausgelöst)

## Builds und Monetarisierung
- Beide Apps zeigen die native installierte Version und Buildnummer auf dem Startbildschirm sowie unter (i) → Über die App.
- Punktlandung!: letzter bestätigter signierter Upload [Build 5](https://github.com/tennis-schiri/wer-muss-app/actions/runs/50894544771), **vor** der Versionsanzeige. Aktueller Stand braucht neue signierte Builds.
- TestFlight-Standard nutzt weiterhin Google-Testanzeigen. Produktionsbanner sind pro App bereits in der Info.plist hinterlegt. Kein Fallback auf Testanzeigen im Produktionsmodus. Banner nur auf der Startseite, nicht im Spiel, nicht bei erworbenem Werbefrei-Recht; UMP und Online-Status bleiben Voraussetzungen.
- Für den Store-Kandidaten nach Abgleich der AdMob-/Datenschutzkonfiguration: bei [Punktlandung! – TestFlight](https://github.com/tennis-schiri/wer-muss-app/actions/workflows/punktlandung-testflight.yml) production_ads aktivieren; für Wer muss?! in Xcode Cloud JUXILO_RELEASE_ADS=true setzen. Bei TestFlight mit Produktions-Werbeeinheit vor dem Test das Gerät in AdMob als Testgerät konfigurieren. Niemals auf echte Anzeigen zu Testzwecken klicken.
- Beide einmaligen Käufe sind laut Gerätetest mit EUR 1,99 lokalisiert; Berechtigung und Entfernen der Werbung beobachtet. IDs: de.juxilo.wermuss.removeads / de.juxilo.punktlandung.removeads. Vor Freigabe mit dem finalen Binärbuild verifizieren.

## Geräteabnahme
- Neue Versionsnummer/Buildnummer in Startansicht und Info vergleichen (beide Sprachen); Startbildschirm, Anzeige und safe area auf dem iPhone prüfen.
- Wer muss?!: 3/5/10 s, mindestens 2 Finger, vorzeitiges Abheben, Ergebnis bleibt sichtbar, Nochmals.
- Punktlandung!: Start & Stopp (früh/spät, Differenz), Halten & Loslassen (zu früh), Zielzeiten 5/10/15, Eigene, Zufall, Blindmodus, Bestwert getrennt je Modus.
- Alle: Sprache, Offline-Spiel, Wiederherstellen, Kaufdialog und Kaufberechtigung, UMP/Datenschutzoptionen. Preis aus StoreKit, nicht manuell formatieren.
- Versionsnummern und sichtbare Builds in App Store Connect mit gerade getesteten Builds abgleichen.

## App Store Connect – pro App prüfen, nicht ungeprüft einreichen
- [Wer muss?!](https://appstoreconnect.apple.com/apps/6849894337/distribution) · [Punktlandung!](https://appstoreconnect.apple.com/apps/6850179278/distribution).
- DE/EN Store-Texte, korrekte Screenshots ohne Testbanner (echte Geräte-/Simulatoraufnahmen), Support-URL, Datenschutzerklärung https://juxilo.de/datenschutz.html, Zuständigkeit/Altersfreigabe, Preis/Verfügbarkeit inkl. gewünschtem Ausschluss Festlandchina, Export-Compliance und Datenschutzdaten (Google Mobile Ads/UMP; konkrete SDK-Versionen und Datenverarbeitung abgleichen). Keine pauschale "Keine Daten gesammelt"-Angabe ohne Prüfung.
- Punktlandung! aktualisierte Texte für beide Modi: [APP_STORE.md](apps/punktlandung/docs/APP_STORE.md). Review-Text auf finalen Werbemodus abstimmen.
- In-App-Kauf: lokalisierte Beschreibungen, Verfügbarkeit, Preis, echter Review-Screenshot der Kaufansicht und Hinweise. Beide ersten nicht verbrauchbaren Produkte gemeinsam mit der jeweiligen neuen App-Version zur Prüfung einreichen.
- Review-Kontakt info@juxilo.de, kein Login zur Spielnutzung nötig; Review-Hinweis auf Werbefrei-Kauf am Startbildschirm.
- AdMob: eigene Banner-Einheiten, EU-Consent-Nachricht, app-ads.txt, tatsächliche Freigabe/Verknüpfung nach Store-Eintrag verifizieren. AdMob kann die Anzeigenauslieferung begrenzen, bis die App verifiziert ist.
- Nach Abnahme und ausdrücklicher Freigabe: finalen Build auswählen, ersten In-App-Kauf anhängen und zur App Review einreichen. Eine Einreichung ist keine sofortige Store-Freigabe; Apple bestimmt den Prüfzeitpunkt. Manuelle Veröffentlichung ist als kontrollierter Standard empfohlen.

Offizielle Referenzen:
- https://developer.apple.com/help/app-store-connect/manage-submissions-to-app-review/submit-an-app/
- https://developer.apple.com/help/app-store-connect/manage-in-app-purchases/submit-in-app-purchases-for-review/
- https://developers.google.com/admob/flutter/test-ads
- https://developers.google.com/admob/ios/privacy/data-disclosure
