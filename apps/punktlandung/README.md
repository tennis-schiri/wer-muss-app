# Punktlandung! · JUXILO
Eigenständige native Flutter-App im gemeinsamen JUXILO-Repository. Version 1.0.0+1; iOS zuerst. Die bestehende Web-Demo und Wer muss?! bleiben unverändert.

## Entwicklung
- Presets 5/10/15 s; eigene Zeit 0,1–999,9 s mit einer Nachkommastelle; Zufall 3,0–15,0 s, vorher sichtbar.
- Finger auflegen startet; Loslassen stoppt. Zu früh oder abgebrochen = verloren, kein Bestwert. Stoppuhr statt Tick-Zähler; Bestwerte je Zielzeit sowie eigener Zufallsrekord.
- Blindmodus, DE/EN (Gerätesprache + gespeicherte Wahl), lokal gespeicherte Bestwerte.
- Startbildschirm mit dem freigegebenen PL05-Icon. Das iOS-Icon ist vorläufig aus dem vorhandenen 320×320-Web-Asset auf 1024×1024 exportiert; vor öffentlichem Release durch hochauflösende Originaldatei ersetzen.
- Nur explizit mit `--dart-define=JUXILO_TEST_ADS=true` aktivierbares Debug-Testbanner auf dem Startbildschirm, keine Produktionsanzeigen, keine Anzeigen auf der Haltefläche.

## iOS / CI
- Bundle ID: `de.juxilo.punktlandung` (bei Apple registriert am 21.12.2026).
- [App Store Connect](https://appstoreconnect.apple.com/apps/6850179278/distribution): Version 1.0, App-ID `6850179278`, SKU `JUXILO-PUNKTLANDUNG-IOS`. DE/EN (US) Produkttexte, Untertitel, Keywords, URLs und Games/Casual gespeichert; kein Login erforderlich. Noch nicht zur Prüfung eingereicht.
- Minimum iOS 15 wie Wer muss?!; iPhone/iPad.
- GitHub Actions: `.github/workflows/punktlandung-ios.yml` baut und prüft auf macOS ohne Signierung. Ein grüner Lauf ist kein TestFlight-Upload.
- Xcode Cloud: eigener Workflow für `apps/punktlandung/ios/Runner.xcworkspace`, Scheme Runner; eigenes App-Store-Connect-Produkt / Bundle-ID und Signierung notwendig. Post-clone-Script befindet sich im Unterprojekt.
- Mac lokal: `cd apps/punktlandung && flutter pub get && flutter test && flutter build ios --no-codesign`; für signierte Builds mit dem eigenen Apple-Team in Xcode öffnen.

## Vor TestFlight / Release
1. Apple Bundle-ID und App sind angelegt; eigenes Signing/Xcode-Cloud-Archiv einrichten bzw. signierten Upload ausführen.
2. Echte Gerätetests: Halten und Loslassen inkl. seitlichem Rutschen, zweitem Finger, Abbruch (Anruf, Sperren, Hintergrund), Blindmodus, kleine Bildschirme, Querformat und eigene Zielzeit. Nach Neustart Bestwerte prüfen.
3. Hochauflösenden Original-Icon/Screenshots, Datenschutz/Support, Altersfreigabe und Store-Review abschließen.
4. Produktionsanzeigen, Einwilligung und einmalig werbefrei schalten (Zielpreis 1,99 €) erst gemäß JUXILO-Monetarisierungsplan fertigstellen/freigeben; aktuell nicht implementiert.
5. Veröffentlichungsreihenfolge bleibt Wer muss?!, Punktlandung!, Gib weiter!.

Store-Texte für DE/EN: [docs/APP_STORE.md](docs/APP_STORE.md).
