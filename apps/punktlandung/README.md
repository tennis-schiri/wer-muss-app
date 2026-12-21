# Punktlandung! · JUXILO
Eigenständige native Flutter-App im gemeinsamen JUXILO-Repository. Version 1.0.0+1; iOS zuerst. Die bestehende Web-Demo und Wer muss?! bleiben unverändert.

## Entwicklung
- Presets 5/10/15 s; eigene Zeit 0,1–999,9 s mit einer Nachkommastelle; Zufall 3,0–15,0 s, vorher sichtbar.
- Zwei Spielmodi: **Start & Stopp** (Standard) – erster Tipp startet, zweiter Tipp stoppt; Abweichung negativ bei zu früh, positiv bei zu spät, Anzeige in Tausendstelsekunden. **Halten & Loslassen** – bisherige Mechanik mit Niederlage bei vorzeitigem Loslassen. Abbruch in beiden Modi ohne Bestwert. Stoppuhr statt Tick-Zähler; Bestwerte je Spielmodus und Zielzeit sowie getrennte Zufallsrekorde. Vorhandene Halte-Bestwerte bleiben erhalten.
- Blindmodus, DE/EN (Gerätesprache + gespeicherte Wahl), lokal gespeicherte Bestwerte.
- Startbildschirm mit dem freigegebenen PL05-Icon. Das iOS-Icon ist vorläufig aus dem vorhandenen 320×320-Web-Asset auf 1024×1024 exportiert; vor öffentlichem Release durch hochauflösende Originaldatei ersetzen.
- Interne iOS-Beta mit Google-Testbanner auf dem Startbildschirm, UMP-Einwilligung und StoreKit-2-Kauf/Wiederherstellung (keine Produktionsanzeigen, keine Anzeigen auf der Spielfläche).

## Monetarisierung (interne iOS-Beta)
- AdMob-App-ID: `ca-app-pub-7527767832465400~1473925112`; Produktions-Banner-ID `ca-app-pub-7527767832465400/7791921455` ist reserviert, nicht aktiv.
- Gemeinsame EU-Einwilligung JUXILO für beide iOS-Apps (DE/EN, Ablehnung, EWR/UK/CH) laut Betreiber veröffentlicht. Datenschutz: https://juxilo.de/datenschutz.html.
- Nicht verbrauchbarer Kauf `de.juxilo.punktlandung.removeads`, Preis Deutschland 1,99 € und DE/EN-Metadaten laut Betreiber in App Store Connect angelegt. StoreKit liefert den lokalisierten Preis; Kauf/Wiederherstellung ausschließlich im Sandbox-TestFlight testen. Review-Screenshot fehlt.
- Gleiche Gates wie Wer muss?!: Internet, bekannte Kaufberechtigung, UMP-Freigabe; keine Werbung während einer Spielrunde. Test-ID `ca-app-pub-3940256099942544/2934735716`.

## iOS / CI
- Bundle ID: `de.juxilo.punktlandung` (bei Apple registriert am 21.12.2026).
- [App Store Connect](https://appstoreconnect.apple.com/apps/6850179278/distribution): Version 1.0, App-ID `6850179278`, SKU `JUXILO-PUNKTLANDUNG-IOS`. DE/EN (US) Produkttexte, Untertitel, Keywords, URLs und Games/Casual gespeichert; kein Login erforderlich. Noch nicht zur Prüfung eingereicht.
- Minimum iOS 15 wie Wer muss?!; iPhone/iPad.
- GitHub Actions: `.github/workflows/punktlandung-ios.yml` baut und prüft auf macOS ohne Signierung. Ein grüner Lauf ist kein TestFlight-Upload.
- TestFlight: [interne Gruppe „Punktlandung! – Interner Betatest“](https://appstoreconnect.apple.com/apps/6850179278/testflight/groups/051157e2-98d4-4a8f-af9f-51c778f52803) angelegt, ein interner Tester, Beta-Informationen gespeichert, automatische Verteilung regulärer Xcode-Builds aktiv. Stand 21.12.2026: Version 1.0.0, Build 1 erfolgreich in TestFlight sichtbar, der internen Gruppe zugeordnet; 1 Tester eingeladen, Installation noch nicht bestätigt. Xcode-Cloud-Builds werden der Gruppe manuell zugewiesen.
- Xcode Cloud: erstmalige Einrichtung in Xcode erforderlich; eigener Workflow für `apps/punktlandung/ios/Runner.xcworkspace`, Scheme Runner; eigenes App-Store-Connect-Produkt / Bundle-ID und Signierung notwendig. Post-clone-Script befindet sich im Unterprojekt.
- Mac lokal: `cd apps/punktlandung && flutter pub get && flutter test && flutter build ios --no-codesign`; für signierte Builds mit dem eigenen Apple-Team in Xcode öffnen.

## TestFlight-Upload ohne eigenen Mac (verifiziert)
- `.github/workflows/punktlandung-testflight.yml` wird ausschließlich manuell auf `main` gestartet. Er prüft die App, archiviert und führt die automatische Signierung sowie den Upload in App Store Connect. Keine Einreichung zur Prüfung und keine automatische Veröffentlichung.
- App-Store-Connect-API-Authentifizierung eingerichtet. In GitHub unter Settings → Environments → `punktlandung-testflight` die Environment Secrets `PUNKTLANDUNG_ASC_KEY_ID`, `PUNKTLANDUNG_ASC_ISSUER_ID` und `PUNKTLANDUNG_ASC_PRIVATE_KEY` (Inhalt der `.p8`-Datei) hinterlegen. Den Schlüssel nicht in Chats oder im Repository speichern. Rollen und Zugriff auf andere Apps vorab prüfen; bestehende Schlüssel nicht verändern. Team-ID ist bereits im Projekt hinterlegt.
- [Lauf 50793420636](https://github.com/tennis-schiri/wer-muss-app/actions/runs/50793420636), Versuch 1: Entwicklungssignatur/Archiv erfolgreich, Export mit Developer-Rolle wegen Cloud signing permission error fehlgeschlagen. Versuch 2 mit Admin-Team-Key: vollständig erfolgreich, Build 1 auf TestFlight verifiziert. Keine Geheimnisse im Repository ablegen; Admin-Key gilt kontoweit, Environment auf main einschränken und nicht mehr benötigte Keys nach Freigabe widerrufen.
- Apple-Zustellmail ITMS-90725: Build erfolgreich zugestellt; iOS 26.5 SDK. Ab April 2027 laut Mail für neue Uploads auf Xcode 27/iOS 27 SDK oder neuer umstellen.

## Vor TestFlight / Release
1. Erster signierter GitHub-Upload und interne TestFlight-Gruppe verifiziert. Einladung annehmen und Build auf einem echten iPhone installieren.
2. Echte Gerätetests: Start & Stopp mit zu frühen und zu späten Stopps, Halten & Loslassen inkl. seitlichem Rutschen und zweitem Finger, Abbruch (Anruf, Sperren, Hintergrund), Blindmodus in beiden Modi, kleine Bildschirme, Querformat und eigene Zielzeit. Nach Neustart getrennte Bestwerte prüfen.
3. Hochauflösenden Original-Icon/Screenshots, Datenschutz/Support, Altersfreigabe und Store-Review abschließen.
4. Einwilligung und Werbefrei-Kauf auf echtem Gerät testen; Produktionsanzeigen erst gemäß JUXILO-Monetarisierungsplan freigeben.
5. Veröffentlichungsreihenfolge bleibt Wer muss?!, Punktlandung!, Gib weiter!.

Store-Texte für DE/EN: [docs/APP_STORE.md](docs/APP_STORE.md).
