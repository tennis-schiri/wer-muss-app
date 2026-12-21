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
- TestFlight: [interne Gruppe „Punktlandung! – Interner Betatest“](https://appstoreconnect.apple.com/apps/6850179278/testflight/groups/051157e2-98d4-4a8f-af9f-51c778f52803) angelegt, ein interner Tester, Beta-Informationen gespeichert, automatische Verteilung regulärer Xcode-Builds aktiv. Stand 21.12.2026: 0 Builds. Xcode-Cloud-Builds werden der Gruppe manuell zugewiesen.
- Xcode Cloud: erstmalige Einrichtung in Xcode erforderlich; eigener Workflow für `apps/punktlandung/ios/Runner.xcworkspace`, Scheme Runner; eigenes App-Store-Connect-Produkt / Bundle-ID und Signierung notwendig. Post-clone-Script befindet sich im Unterprojekt.
- Mac lokal: `cd apps/punktlandung && flutter pub get && flutter test && flutter build ios --no-codesign`; für signierte Builds mit dem eigenen Apple-Team in Xcode öffnen.

## Alternativer TestFlight-Upload ohne eigenen Mac (vorbereitet, nicht verifiziert)
- `.github/workflows/punktlandung-testflight.yml` wird ausschließlich manuell auf `main` gestartet. Er prüft die App, archiviert und versucht die automatische Signierung sowie den Upload in App Store Connect. Keine Einreichung zur Prüfung und keine automatische Veröffentlichung.
- Vor dem ersten Lauf ist die gesondert freizugebende App-Store-Connect-API-Authentifizierung nötig. In GitHub unter Settings → Environments → `punktlandung-testflight` die Environment Secrets `PUNKTLANDUNG_ASC_KEY_ID`, `PUNKTLANDUNG_ASC_ISSUER_ID` und `PUNKTLANDUNG_ASC_PRIVATE_KEY` (Inhalt der `.p8`-Datei) hinterlegen. Den Schlüssel nicht in Chats oder im Repository speichern. Rollen und Zugriff auf andere Apps vorab prüfen; bestehende Schlüssel nicht verändern. Team-ID ist bereits im Projekt hinterlegt.
- Keine Secrets angelegt und kein signierter Lauf gestartet. Erst erfolgreicher Archive/Upload-Lauf und sichtbarer Build in TestFlight bestätigen, dass die automatische Signierung funktioniert. Abhängig vom Apple-Team können zusätzliche Zertifikate oder Berechtigungen nötig sein.

## Vor TestFlight / Release
1. Apple Bundle-ID, App und interne TestFlight-Gruppe sind angelegt; eigenes Signing/Xcode-Cloud-Archiv einrichten bzw. signierten Upload ausführen und Verarbeitung in TestFlight prüfen.
2. Echte Gerätetests: Halten und Loslassen inkl. seitlichem Rutschen, zweitem Finger, Abbruch (Anruf, Sperren, Hintergrund), Blindmodus, kleine Bildschirme, Querformat und eigene Zielzeit. Nach Neustart Bestwerte prüfen.
3. Hochauflösenden Original-Icon/Screenshots, Datenschutz/Support, Altersfreigabe und Store-Review abschließen.
4. Produktionsanzeigen, Einwilligung und einmalig werbefrei schalten (Zielpreis 1,99 €) erst gemäß JUXILO-Monetarisierungsplan fertigstellen/freigeben; aktuell nicht implementiert.
5. Veröffentlichungsreihenfolge bleibt Wer muss?!, Punktlandung!, Gib weiter!.

Store-Texte für DE/EN: [docs/APP_STORE.md](docs/APP_STORE.md).
