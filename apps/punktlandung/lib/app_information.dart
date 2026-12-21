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
          leading: BackButton(key: const Key('info-back')),
          title: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              tr(context, 'Punktlandung! – Infos', 'Punktlandung! – Info'),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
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
              Tab(key: const Key('info-instructions'), text: tr(context, 'Anleitung', 'How to play')),
              Tab(key: const Key('info-legal'), text: tr(context, 'Impressum', 'Legal notice')),
              Tab(key: const Key('info-privacy'), text: tr(context, 'Datenschutz', 'Privacy')),
              Tab(key: const Key('info-about'), text: tr(context, 'Über die App', 'About')),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _InfoContent(children: [
              _InfoHeading(tr(context, 'So funktioniert’s', 'How it works')),
              _InfoParagraph(tr(context,
                '1. Wähle 5, 10 oder 15 Sekunden, eine eigene Zeit (0,1–999,9 Sekunden) oder Zufall (3,0–15,0 Sekunden). Die Zufallszeit siehst du vor dem Start.',
                '1. Choose 5, 10 or 15 seconds, a custom time (0.1–999.9 seconds) or a random target (3.0–15.0 seconds). You see the random target before starting.')),
              _InfoParagraph(tr(context,
                '2. Start & Stopp: Tippe einmal auf START und bei der geschätzten Zielzeit erneut auf STOPP. Das Ergebnis zeigt deine gemessene Zeit und die Abweichung (− zu früh, + zu spät). Je kleiner die Abweichung, desto besser.',
                '2. Start & stop: Tap START once, then tap STOP when you think the target time has elapsed. The result shows your elapsed time and the difference (− early, + late). The smaller the difference, the better.')),
              _InfoParagraph(tr(context,
                '3. Halten & Loslassen: Lege einen Finger auf die Spielfläche und halte ihn. Loslassen vor der Zielzeit bedeutet verloren. Danach zählt die Abweichung. Ein Abbruch beendet die Runde in beiden Modi.',
                '3. Hold & release: Keep a finger on the play area. Releasing before the target means you lose; otherwise the difference counts. An interruption cancels the round in either mode.')),
              _InfoParagraph(tr(context,
                '4. Im Blindmodus wird die laufende Uhr verborgen.',
                '4. Blind mode hides the running clock.')),
              _InfoParagraph(tr(context,
                '5. Bestwerte werden je Spielmodus und Zielzeit sowie separat für Zufall auf dem Gerät gespeichert. Nach jeder Zufallsrunde kannst du eine neue Zufallszeit wählen.',
                '5. Best scores are saved on your device separately for each game mode and target, with distinct random records. After each random round you can choose a new random target.')),
            ]),
            _InfoContent(children: [
              _InfoHeading(tr(context, 'Impressum', 'Legal notice')),
              _InfoSubheading(tr(context, "Angaben gemäß § 5 DDG", "Provider information (§ 5 DDG)")),
              _InfoParagraph(tr(context,
                "Michael Wiedeck\nHauptstr. 129\n15366 Neuenhagen bei Berlin\nDeutschland\nTelefon: +49 (172) 3064328\nE-Mail: michael@wiedeck.de",
                "Michael Wiedeck\nHauptstr. 129\n15366 Neuenhagen bei Berlin\nGermany\nPhone: +49 (172) 3064328\nEmail: michael@wiedeck.de")),
              _InfoParagraph(tr(context,
                "Angebot: Punktlandung! – eine App von JUXILO.\nWebsite: https://juxilo.de",
                "Service: Punktlandung! – an app by JUXILO.\nWebsite: https://juxilo.de")),
            ]),
            _InfoContent(children: [
              _InfoHeading(tr(context, 'Datenschutzhinweise', 'Privacy notice')),
              _InfoParagraph(tr(context,
                "Geltungsbereich: native App „Punktlandung!“, interne iOS-Betaversion. Stand: 21. Dezember 2026.",
                "Scope: native Punktlandung! app, internal iOS beta. Last updated: 21 December 2026.")),
              const _InfoParagraph('https://juxilo.de/datenschutz.html'),
              _InfoSubheading(tr(context, "1. Verantwortlicher", "1. Controller")),
              _InfoParagraph(tr(context,
                "Michael Wiedeck\nHauptstr. 129\n15366 Neuenhagen bei Berlin\nDeutschland\nTelefon: +49 (172) 3064328\nE-Mail: michael@wiedeck.de",
                "Michael Wiedeck\nHauptstr. 129\n15366 Neuenhagen bei Berlin\nGermany\nPhone: +49 (172) 3064328\nEmail: michael@wiedeck.de")),
              _InfoSubheading(tr(context, "2. Spielbetrieb, Sprache und Bestwerte", "2. Gameplay, language and best scores")),
              _InfoParagraph(tr(context,
                "Beim Spiel werden Berührungsereignisse (Tippen sowie Auflegen und Loslassen eines Fingers, temporäre Touch-ID) und die gemessene Zeit im Arbeitsspeicher verarbeitet, um das Spielergebnis zu berechnen. Es werden keine Fingerabdrücke erfasst. Die App sendet diese Spieldaten nicht an einen JUXILO-Server.",
                "During gameplay, touch events (tapping, placing and lifting a finger, temporary touch ID) and elapsed time are processed in memory to calculate the result. No fingerprints are captured. The app does not send this gameplay data to a JUXILO server.")),
              _InfoParagraph(tr(context,
                "Die gewählte Sprache (DE oder EN) und Bestwerte (Abweichungen je Spielmodus und Zielzeit sowie separate Zufalls-Bestwerte) werden lokal auf dem Gerät gespeichert, bis sie geändert, verbessert oder durch Löschen der App-Daten entfernt werden. Die App benötigt kein eigenes Nutzerkonto. Soweit personenbezogene Daten betroffen sind, dient die Verarbeitung der Bereitstellung des gewünschten Spiels (Art. 6 Abs. 1 lit. b DSGVO).",
                "The selected language (DE or EN) and best scores (differences for each game mode and target time, plus separate random records) are stored locally on the device until changed, improved or removed by deleting the app data. The app does not require its own user account. Where personal data is involved, processing is necessary to provide the requested game (Article 6(1)(b) GDPR).")),
              _InfoSubheading(tr(context, "3. Werbung und Drittanbieter", "3. Advertising and third parties")),
              _InfoParagraph(tr(context,
                "Diese interne Betaversion enthält Google Mobile Ads und die Google User Messaging Platform (UMP). Ohne eine konfigurierte AdMob-App wird lediglich eine lokale Testvorschau gezeigt. Bei eingerichteter AdMob-App werden ausschließlich Google-Testanzeigen auf dem Startbildschirm angefragt, wenn die Internetverbindung verfügbar ist, kein Werbefrei-Kauf vorliegt und UMP die erforderlichen Datenschutzeinstellungen geklärt hat. Es werden nicht personalisierte Anzeigen angefordert; die App fordert keinen Zugriff auf die Apple-Werbe-ID über ATT an.",
                "This internal beta includes Google Mobile Ads and the Google User Messaging Platform (UMP). Without a configured AdMob app, only a local test preview appears. With AdMob configured, only Google test ads are requested on the welcome screen when online, no ad-free purchase exists and UMP has resolved the necessary privacy settings. The app requests non-personalized ads and does not request access to the Apple advertising identifier through ATT.")),
              _InfoParagraph(tr(context,
                "Google kann zur Einwilligungsverwaltung, Anzeigenauslieferung, Messung und Sicherheit technische Daten wie IP-Adresse, ungefähren Standort, Gerätekennungen, Leistungs- und Diagnosedaten, Anzeigeninformationen und Interaktionen verarbeiten. Soweit erforderlich erfolgt die Verarbeitung auf Grundlage deiner Einwilligung (Art. 6 Abs. 1 lit. a DSGVO). Berührungsereignisse, Spielzeiten und Bestwerte werden nicht für Werbung übermittelt. Du kannst deine Werbe-Datenschutzeinstellungen ändern beziehungsweise eine Einwilligung widerrufen, wenn UMP den entsprechenden Dialog bereitstellt. Informationen zu Empfängern, Speicherdauer und internationalen Übermittlungen: https://policies.google.com/privacy. Die tatsächliche SDK-Datenverarbeitung und Store-Datenschutzangaben sind vor öffentlicher Freigabe erneut zu prüfen.",
                "Google may process technical data such as IP addresses, approximate location, device identifiers, performance and diagnostics, advertising information and interactions for consent management, ad delivery, measurement and security. Where required, processing is based on your consent (Article 6(1)(a) GDPR). Gameplay touch events, timing and best scores are not sent for advertising. You can change ad privacy choices or withdraw consent when UMP provides the relevant dialog. Information about recipients, retention and international transfers: https://policies.google.com/privacy. Actual SDK data processing and store disclosures must be reviewed again before public release.")),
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
              _InfoHeading(tr(context, 'Über Punktlandung!', 'About Punktlandung!')),
              _InfoParagraph(tr(context,
                'Eine Zielzeit. Zwei Spielmodi. Wie gut ist dein Zeitgefühl? Die Spielmechanik benötigt weder ein Konto noch Internet. Die Zeitmessung dient dem Spiel, nicht offiziellen Messungen.',
                'One target time. Two game modes. How good is your sense of time? Gameplay requires neither an account nor an internet connection. Timing is intended for fun, not official measurements.')),
              _InfoParagraph(tr(context,
                'Version: 1.0.0 – interner Test', 'Version: 1.0.0 – internal test')),
              const _InfoParagraph('JUXILO · https://juxilo.de'),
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
