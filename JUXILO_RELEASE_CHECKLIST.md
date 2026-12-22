# JUXILO – Release-Check Wer muss?! & Punktlandung!
Stand: 22.12.2026, nach Ergänzung der Store- und IAP-Prüfbilder (vor der finalen Geräteabnahme; keine Einreichung ausgelöst)

## Builds und Monetarisierung
- Beide Apps zeigen die native installierte Version und Buildnummer auf dem Startbildschirm sowie unter (i) → Über die App.
- Auf dem iPhone bestätigt: Wer muss?! 1.0.0 Build 26, Punktlandung! 1.0.0 Build 6 ([signierter Upload](https://github.com/tennis-schiri/wer-muss-app/actions/runs/51006270116)); beide mit Testbanner. Punktlandung: Spielmodus- und Zielzeitwahl passen jeweils in eine Zeile, Abweichung und Bestwert sichtbar. Englische Versionszeile war abgeschnitten; Footer und kompakter EN-Text im Code korrigiert, neuer Gerätebuild noch zu testen. [TestFlight-Lauf Nr. 7](https://github.com/tennis-schiri/wer-muss-app/actions/runs/51110762433) wurde gestartet und war bei der Kontrolle in der Warteschlange. Anzeigeninhaltsfilter G in beide Apps eingebaut, neue Builds müssen geprüft werden.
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
- Erledigt in App Store Connect: DE/EN Texte, Untertitel, Spiele/Casual, Support- und Datenschutz-URLs, Review-Kontakt (nur Apple), Altersfragebögen 4+ mit regionalen Ausnahmen (nicht Kinderkategorie), Inhaltsrechte nach ausdrücklicher Nutzerbestätigung. Beide kostenlosen Apps und beide IAPs sind für 174/175 Regionen verfügbar: Festlandchina ausgeschlossen. Generische China-Hinweise erscheinen weiterhin, keine falschen Nachweise einreichen.
- Screenshots: je zwei DE/EN Spielszenen für Wer muss?!, je eine für Punktlandung!, erfolgreich hochgeladen als 1179×2556 PNG. Zusätzlich: Startseiten ohne Testbanner für Wer muss?! DE/EN und Punktlandung! DE erfolgreich hochgeladen; damit 3 DE + 3 EN für Wer muss?!, 2 DE + 1 EN für Punktlandung!. Punktlandung! EN-Startseite erst nach Footer-Korrektur neu aufnehmen, weitere Spielszenen optional ergänzen. Datenschutz in App Store Connect: für beide Apps die Datenerhebung bestätigt und sechs Kategorien als unveröffentlichten Entwurf gespeichert (ungefährer Standort, Geräte-ID, Produktinteraktion, Werbedaten, Absturzdaten, Leistungsdaten). Beide Podfile.lock: Google Mobile Ads SDK 12.2.0, UMP 3.1.0, google_mobile_ads 6.0.0. App-Code fordert nicht personalisierte Anzeigen an, nutzt UMP und fordert keinen ATT-Zugriff an. Die von Google publizierte allgemeine SDK-Offenlegung benennt diese sechs Kategorien; genaue Zwecke, Datenverknüpfung und Apple-Tracking-Einstufung müssen mit den Privacy-Manifesten der tatsächlich eingebundenen Versionen und dem konkreten Werbemodus abgeglichen werden. Der Punktlandung-Workflow protokolliert beim nächsten signierten Build die SDK-Privacy-Manifeste zur Prüfung (Lauf 7 noch queued). Keine pauschale "Keine Daten gesammelt"-Angabe und keine Veröffentlichung vor finalem Abgleich und Zustimmung.
- Punktlandung! aktualisierte Texte für beide Modi: [APP_STORE.md](apps/punktlandung/docs/APP_STORE.md). Review-Text auf finalen Werbemodus abstimmen.
- In-App-Kauf: lokalisierte Beschreibungen, Verfügbarkeit, Preis, echte englische Review-Screenshots der Kaufansichten (1,99 €) und Hinweise sind in beiden IAP-Datensätzen hinterlegt. Beide ersten nicht verbrauchbaren Produkte gemeinsam mit der jeweiligen neuen App-Version zur Prüfung einreichen.
- Review-Kontakt info@juxilo.de, kein Login zur Spielnutzung nötig; Review-Hinweis auf Werbefrei-Kauf am Startbildschirm.
- AdMob: eigene Banner-Einheiten, EU-Consent-Nachricht, app-ads.txt, tatsächliche Freigabe/Verknüpfung nach Store-Eintrag verifizieren. AdMob kann die Anzeigenauslieferung begrenzen, bis die App verifiziert ist.
- Nach Abnahme und ausdrücklicher Freigabe: finalen Build auswählen, ersten In-App-Kauf anhängen und zur App Review einreichen. Eine Einreichung ist keine sofortige Store-Freigabe; Apple bestimmt den Prüfzeitpunkt. Manuelle Veröffentlichung ist als kontrollierter Standard empfohlen.

Offizielle Referenzen:
- https://developer.apple.com/help/app-store-connect/manage-submissions-to-app-review/submit-an-app/
- https://developer.apple.com/help/app-store-connect/manage-in-app-purchases/submit-in-app-purchases-for-review/
- https://developers.google.com/admob/flutter/test-ads
- https://developers.google.com/admob/ios/privacy/data-disclosure
