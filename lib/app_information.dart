// Source fingerprint MW-WMA-2026-8d573e4b | Copyright (c) 2026 Michael Wiedeck. All rights reserved.
import 'package:flutter/material.dart';

import 'language.dart';
import 'start_banner.dart' show PrivacyOptionsButton;

/// Instructions and legal information for the internal test version, in DE/EN.
class AppInformationPage extends StatelessWidget {
  const AppInformationPage({super.key});

  static const _background = Color(0xFF111224);
  static const _panel = Color(0xFF1D1D37);
  static const _accent = Color(0xFFF5F36D);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: _background,
        appBar: AppBar(
          backgroundColor: _background,
          foregroundColor: Colors.white,
          title: Text(
            tr(context, 'Wer muss?! – Infos', 'Wer muss?! – Info'),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          actions: const [
            LanguageToggle(),
            SizedBox(width: 12),
          ],
          bottom: TabBar(
            isScrollable: true,
            labelColor: _accent,
            unselectedLabelColor: const Color(0xFFC4C0D6),
            indicatorColor: _accent,
            tabs: [
              Tab(text: tr(context, 'Anleitung', 'How to play')),
              Tab(text: tr(context, 'Impressum', 'Legal notice')),
              Tab(text: tr(context, 'Datenschutz', 'Privacy')),
              Tab(text: tr(context, 'Über die App', 'About')),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _InfoContent(children: [
              _InfoHeading(tr(context, 'So funktioniert’s', 'How it works')),
              _InfoParagraph(tr(context,
                '1. Mindestens zwei Personen legen jeweils einen Finger auf das Display.',
                '1. At least two players each place one finger on the screen.')),
              _InfoParagraph(tr(context,
                '2. Alle Finger bleiben während des Countdowns liegen. Wer zuerst abhebt, verliert sofort.',
                '2. Keep all fingers on the screen during the countdown. The first player to lift a finger loses immediately.')),
              _InfoParagraph(tr(context,
                '3. Vor dem Start sind 3, 5 oder 10 Sekunden wählbar.',
                '3. Choose a 3, 5 or 10-second countdown before starting.')),
              _InfoParagraph(tr(context,
                '4. Wenn alle Finger liegen bleiben, entscheidet das Los. Der leuchtende Kreis markiert die ausgewählte Person oder den Finger, der zu früh abgehoben wurde.',
                '4. If everyone keeps holding, a random draw decides. The glowing circle marks the chosen person or the finger that was lifted too early.')),
              _InfoParagraph(tr(context,
                '5. Das Ergebnis bleibt bis „Nochmal!“ sichtbar.',
                '5. The result stays visible until you tap “Again!”.')),
              _InfoParagraph(tr(context,
                'Wie viele Finger gleichzeitig erkannt werden, hängt vom Gerät ab. Ein zusätzlicher Finger startet den Countdown erneut. Vor dem Countdown (weniger als zwei Finger) kann noch niemand verlieren.',
                'The number of fingers recognized at once depends on the device. Adding another finger restarts the countdown. Before the countdown (fewer than two fingers), no player can lose yet.')),
            ]),
            _InfoContent(children: [
              _InfoHeading(tr(context, 'Impressum', 'Legal notice')),
              _InfoSubheading(tr(context, "Angaben gemäß § 5 DDG", "Provider information (§ 5 DDG)")),
              _InfoParagraph(tr(context,
                "Michael Wiedeck\nHauptstr. 129\n15366 Neuenhagen bei Berlin\nDeutschland\nTelefon: +49 (172) 3064328\nE-Mail: michael@wiedeck.de",
                "Michael Wiedeck\nHauptstr. 129\n15366 Neuenhagen bei Berlin\nGermany\nPhone: +49 (172) 3064328\nEmail: michael@wiedeck.de")),
              _InfoParagraph(tr(context,
                "Angebot: Wer muss?! – eine App von JUXILO.\nWebsite: https://juxilo.de",
                "Service: Wer muss?! – an app by JUXILO.\nWebsite: https://juxilo.de")),
            ]),
            _InfoContent(children: [
              _InfoHeading(tr(context, 'Datenschutzhinweise', 'Privacy notice')),
              _InfoParagraph(tr(context,
                "Geltungsbereich: native App „Wer muss?!“, interne iOS-Betaversion. Stand: 21. Dezember 2026.",
                "Scope: native Wer muss?! app, internal iOS beta. Last updated: 21 December 2026.")),
              _InfoSubheading(tr(context, "1. Verantwortlicher", "1. Controller")),
              _InfoParagraph(tr(context,
                "Michael Wiedeck\nHauptstr. 129\n15366 Neuenhagen bei Berlin\nDeutschland\nTelefon: +49 (172) 3064328\nE-Mail: michael@wiedeck.de",
                "Michael Wiedeck\nHauptstr. 129\n15366 Neuenhagen bei Berlin\nGermany\nPhone: +49 (172) 3064328\nEmail: michael@wiedeck.de")),
              _InfoSubheading(tr(context, "2. Spielbetrieb und Sprache", "2. Gameplay and language")),
              _InfoParagraph(tr(context,
                "Beim Spiel werden Berührungspunkte (Positionen und temporäre Touch-IDs) im Arbeitsspeicher verarbeitet, um die teilnehmenden Finger darzustellen und eine Person zufällig auszuwählen. Es werden keine Fingerabdrücke erfasst. Nach dem Zurücksetzen der Runde werden die Spielinformationen verworfen. Die App sendet diese Spieldaten nicht an einen JUXILO-Server.",
                "During gameplay, touch positions and temporary touch IDs are processed in memory to display the participants’ fingers and randomly select one person. No fingerprints are captured. Round information is discarded on reset. The app does not send this gameplay data to a JUXILO server.")),
              _InfoParagraph(tr(context,
                "Die gewählte Sprache (DE oder EN) wird lokal in den App-Einstellungen gespeichert, bis sie geändert oder die App-Daten gelöscht werden. Die App benötigt kein eigenes Nutzerkonto. Soweit personenbezogene Daten betroffen sind, dient die Verarbeitung der Bereitstellung des gewünschten Spiels (Art. 6 Abs. 1 lit. b DSGVO).",
                "The selected language (DE or EN) is stored locally in the app’s settings until changed or the app data is deleted. The app does not require its own user account. Where personal data is involved, processing is necessary to provide the requested game (Article 6(1)(b) GDPR).")),
              _InfoSubheading(tr(context, "3. Werbung und Drittanbieter", "3. Advertising and third parties")),
              _InfoParagraph(tr(context,
                "Diese interne Betaversion enthält Google Mobile Ads und die Google User Messaging Platform (UMP). Ohne eine konfigurierte AdMob-App wird lediglich eine lokale Testvorschau gezeigt. Bei eingerichteter AdMob-App werden ausschließlich Google-Testanzeigen auf dem Startbildschirm angefragt, wenn die Internetverbindung verfügbar ist, kein Werbefrei-Kauf vorliegt und UMP die erforderlichen Datenschutzeinstellungen geklärt hat. Es werden nicht personalisierte Anzeigen angefordert; die App fordert keinen Zugriff auf die Apple-Werbe-ID über ATT an.",
                "This internal beta includes Google Mobile Ads and the Google User Messaging Platform (UMP). Without a configured AdMob app, only a local test preview appears. With AdMob configured, only Google test ads are requested on the welcome screen when online, no ad-free purchase exists and UMP has resolved the necessary privacy settings. The app requests non-personalized ads and does not request access to the Apple advertising identifier through ATT.")),
              _InfoParagraph(tr(context,
                "Google kann zur Einwilligungsverwaltung, Anzeigenauslieferung, Messung und Sicherheit technische Daten wie IP-Adresse, ungefähren Standort, Gerätekennungen, Leistungs- und Diagnosedaten, Anzeigeninformationen und Interaktionen verarbeiten. Soweit erforderlich erfolgt die Verarbeitung auf Grundlage deiner Einwilligung (Art. 6 Abs. 1 lit. a DSGVO). Die Spiel-Fingerpositionen werden nicht für Werbung übermittelt. Du kannst deine Werbe-Datenschutzeinstellungen ändern beziehungsweise eine Einwilligung widerrufen, wenn UMP den entsprechenden Dialog bereitstellt. Informationen zu Empfängern, Speicherdauer und internationalen Übermittlungen: https://policies.google.com/privacy. Die tatsächliche SDK-Datenverarbeitung und Store-Datenschutzangaben sind vor öffentlicher Freigabe erneut zu prüfen.",
                "Google may process technical data such as IP addresses, approximate location, device identifiers, performance and diagnostics, advertising information and interactions for consent management, ad delivery, measurement and security. Where required, processing is based on your consent (Article 6(1)(a) GDPR). Gameplay touch positions are not sent for advertising. You can change ad privacy choices or withdraw consent when UMP provides the relevant dialog. Information about recipients, retention and international transfers: https://policies.google.com/privacy. Actual SDK data processing and store disclosures must be reviewed again before public release.")),
              const PrivacyOptionsButton(),
              _InfoSubheading(tr(context, "4. Apple In-App-Kauf", "4. Apple in-app purchase")),
              _InfoParagraph(tr(context,
                "Die optionale, einmalige Werbefrei-Schaltung wird über Apple StoreKit abgewickelt. Die App prüft die von Apple verifizierte Kaufberechtigung auf dem Gerät und verwendet sie, um Werbung zu unterdrücken und Käufe wiederherzustellen (Art. 6 Abs. 1 lit. b DSGVO). Apple verarbeitet die Kauf- und Zahlungsdaten; die App erhält keine Zahlungsinstrumentdaten. TestFlight-Käufe erfolgen in der Testumgebung. Die Kaufberechtigung bleibt gemäß Apple-Store-Konto erhalten, bis sie beispielsweise widerrufen oder erstattet wird. Weitere Informationen: https://www.apple.com/legal/privacy/data/en/app-store/.",
                "The optional, one-time ad-free purchase is handled through Apple StoreKit. The app checks the purchase entitlement verified by Apple on the device and uses it to suppress ads and restore purchases (Article 6(1)(b) GDPR). Apple processes purchase and payment information; the app does not receive payment instrument details. TestFlight purchases use the test environment. The entitlement remains associated with the Apple Store account until, for example, it is revoked or refunded. More information: https://www.apple.com/legal/privacy/data/en/app-store/.")),
              _InfoSubheading(tr(context, "5. Apple TestFlight", "5. Apple TestFlight")),
              _InfoParagraph(tr(context,
                "Bei Nutzung von TestFlight verarbeitet Apple Daten zur Bereitstellung des Betatests. Apple stellt dem App-Anbieter unter anderem Testerinformationen, Nutzungs- und Absturzdaten sowie freiwillig übermitteltes Feedback, gegebenenfalls mit Screenshots, zur Verfügung. Diese Informationen werden zur Fehlerbehebung und Verbesserung der App genutzt (Art. 6 Abs. 1 lit. f DSGVO; berechtigtes Interesse an einer stabilen App) und vom App-Anbieter nur so lange aufbewahrt, wie es für den Test und die Fehlerbehebung erforderlich ist. Apple kann Daten auch außerhalb des EWR verarbeiten; Informationen zu Empfängern, Übermittlungen und Schutzmaßnahmen finden sich in den Datenschutzhinweisen von Apple: https://www.apple.com/legal/privacy/data/en/test-flight/.",
                "When using TestFlight, Apple processes data to provide beta testing. Apple shares tester information, usage and crash data, and voluntarily submitted feedback, including screenshots where applicable, with the app provider. This information is used to fix issues and improve the app (Article 6(1)(f) GDPR; legitimate interest in a stable app) and retained only as long as needed for testing and troubleshooting. Apple may also process data outside the EEA; information on recipients, transfers and safeguards is available in Apple’s privacy notice: https://www.apple.com/legal/privacy/data/en/test-flight/.")),
              _InfoSubheading(tr(context, "6. Kontakt", "6. Contact")),
              _InfoParagraph(tr(context,
                "Bei Kontaktaufnahme per E-Mail oder Telefon werden die übermittelten Daten zur Bearbeitung der Anfrage verarbeitet (Art. 6 Abs. 1 lit. b oder lit. f DSGVO). Die Daten werden gelöscht, sobald sie dafür nicht mehr benötigt werden, sofern gesetzliche Aufbewahrungspflichten nicht entgegenstehen.",
                "If you contact us by email or phone, the information you provide is processed to respond to your request (Article 6(1)(b) or (f) GDPR). It is deleted when no longer needed unless statutory retention obligations apply.")),
              _InfoSubheading(tr(context, "7. Deine Rechte", "7. Your rights")),
              _InfoParagraph(tr(context,
                "Du hast nach Maßgabe der DSGVO das Recht auf Auskunft, Berichtigung, Löschung, Einschränkung der Verarbeitung, Datenübertragbarkeit und Widerspruch (Art. 15–21 DSGVO). Bei einer Verarbeitung aufgrund einer Einwilligung kannst du diese jederzeit mit Wirkung für die Zukunft widerrufen. Du kannst dich bei einer Datenschutzaufsichtsbehörde beschweren, insbesondere bei der Landesbeauftragten für den Datenschutz Brandenburg (https://www.lda.brandenburg.de).",
                "Under the GDPR, you have rights of access, rectification, erasure, restriction of processing, data portability and objection (Articles 15–21 GDPR), subject to the applicable conditions. Where processing is based on consent, you can withdraw it at any time with future effect. You may lodge a complaint with a supervisory authority, particularly the Brandenburg Data Protection Commissioner (https://www.lda.brandenburg.de).")),
            ]),
            _InfoContent(children: [
              _InfoHeading(tr(context, 'Über Wer muss?!', 'About Wer muss?!')),
              _InfoParagraph(tr(context,
                'Eine kleine Zufalls-App für die ganz großen Fragen. Finger drauf, Countdown abwarten und schauen, wen es trifft.',
                'A small random-picker app for big decisions. Place your fingers, wait for the countdown and find out who is chosen.')),
              _InfoParagraph(tr(context,
                'Version: 1.0 – interner Test', 'Version: 1.0 – internal test')),
              const _InfoParagraph('Logo: WM04b'),
            ]),
          ],
        ),
      ),
    );
  }
}

class _InfoContent extends StatelessWidget {
  const _InfoContent({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppInformationPage._panel,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoHeading extends StatelessWidget {
  const _InfoHeading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 22,
        color: AppInformationPage._accent,
        fontWeight: FontWeight.w900,
      ),
    ),
  );
}

class _InfoParagraph extends StatelessWidget {
  const _InfoParagraph(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 13),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        height: 1.55,
        color: Color(0xFFE3E0F1),
      ),
    ),
  );
}

class _InfoSubheading extends StatelessWidget {
  const _InfoSubheading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 6, bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: AppInformationPage._accent,
      ),
    ),
  );
}
