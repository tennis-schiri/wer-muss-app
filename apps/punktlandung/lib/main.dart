import 'dart:async';
import 'dart:math';
import 'dart:ui' show FontFeature;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'language.dart';
import 'round.dart';
import 'start_banner.dart';

const night = Color(0xFF111224);
const panel = Color(0xFF1D1D37);
const lemon = Color(0xFFF5F36D);
const lavender = Color(0xFFB6A5FF);
const mint = Color(0xFF71E6C8);
const coral = Color(0xFFFF9288);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeAppLanguage();
  SharedPreferences? preferences;
  try {
    preferences = await SharedPreferences.getInstance();
  } catch (_) {
    // All game modes remain playable without persistent storage.
  }
  runApp(PunktlandungApp(preferences: preferences));
}

class PunktlandungApp extends StatelessWidget {
  const PunktlandungApp({super.key, this.preferences});
  final SharedPreferences? preferences;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<String>(
        valueListenable: appLanguage,
        builder: (context, language, _) => AppLanguageScope(
          notifier: appLanguage,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Punktlandung!',
            locale: Locale(language),
            supportedLocales: const [Locale('de'), Locale('en')],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            theme: ThemeData(
              brightness: Brightness.dark,
              colorScheme: const ColorScheme.dark(
                primary: lemon, onPrimary: night, secondary: lavender,
                surface: panel, error: coral,
              ),
              scaffoldBackgroundColor: night,
              appBarTheme: const AppBarTheme(backgroundColor: night),
              useMaterial3: true,
            ),
            home: HomePage(preferences: preferences),
          ),
        ),
      );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, this.preferences});
  final SharedPreferences? preferences;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: night,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 6, 22, 16),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: 480,
                  minHeight: max(0.0, constraints.maxHeight - 22),
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const MonetizationButton(),
                          const LanguageToggle(),
                          const SizedBox(width: 8),
                          IconButton(
                            key: const Key('home-info'),
                            tooltip: tr(context, 'Anleitung und Infos',
                                'Instructions and information'),
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const InfoPage(),
                              ),
                            ),
                            icon: const Icon(Icons.info_outline, color: lemon),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(112 * .22),
                          child: Image.asset(
                            'assets/branding/pl05.webp',
                            width: 112,
                            height: 112,
                            fit: BoxFit.cover,
                            filterQuality: FilterQuality.high,
                            gaplessPlayback: true,
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      const FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'PUNKTLANDUNG!',
                          key: Key('home-title'),
                          maxLines: 1,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 44,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            letterSpacing: -2.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        tr(context,
                            'Eine Zielzeit. Ein Finger.\nWie gut ist dein Zeitgefühl?',
                            'One target time. One finger.\nHow good is your sense of time?'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFFCDC9E0),
                          height: 1.45,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 19, horizontal: 14,
                        ),
                        decoration: BoxDecoration(
                          color: panel,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: const Color(0xFF45435F)),
                        ),
                        child: Column(
                          children: [
                            const FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _TimingPreviewRing(
                                    color: lavender,
                                    icon: Icons.touch_app_rounded,
                                  ),
                                  SizedBox(width: 14),
                                  _TimingPreviewRing(
                                    color: lemon,
                                    icon: Icons.track_changes_rounded,
                                    selected: true,
                                  ),
                                  SizedBox(width: 14),
                                  _TimingPreviewRing(
                                    color: mint,
                                    icon: Icons.timer_outlined,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              tr(context,
                                  'Finger halten, zur Zielzeit loslassen.\nZu früh losgelassen? Verloren!',
                                  'Hold, then release at the target time.\nReleased too early? You lose!'),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFFC7C3D9),
                                fontSize: 13,
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Text(
                        tr(context,
                            '5 / 10 / 15 Sek.  ·  Zufall  ·  Eigene Zeit',
                            '5 / 10 / 15 sec.  ·  Random  ·  Custom'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFFA9A5BF),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        height: 58,
                        width: double.infinity,
                        child: FilledButton(
                          key: const Key('play'),
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => GamePage(preferences: preferences),
                            ),
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: lemon,
                            foregroundColor: night,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          child: Text(
                            tr(context, 'LOS GEHT’S!', 'LET’S GO!'),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              letterSpacing: .4,
                            ),
                          ),
                        ),
                      ),
                      const StartBanner(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TimingPreviewRing extends StatelessWidget {
  const _TimingPreviewRing({
    required this.color,
    required this.icon,
    this.selected = false,
  });

  final Color color;
  final IconData icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: selected ? 68 : 60,
      height: selected ? 68 : 60,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: selected ? .55 : .20),
        border: Border.all(
          color: selected ? Colors.white : color,
          width: selected ? 5 : 3,
        ),
        boxShadow: selected
            ? [BoxShadow(color: color.withValues(alpha: .45), blurRadius: 22)]
            : [],
      ),
      child: Icon(icon, color: selected ? night : color,
          size: selected ? 34 : 24),
    );
  }
}

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: BackButton(key: const Key('info-back'), onPressed: () => Navigator.of(context).pop()),
      title: Text(tr(context, 'Anleitung & Infos', 'How to play & info')),
    ),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          Text(tr(context, 'So geht’s', 'How to play'),
              style: const TextStyle(color: lemon, fontSize: 25, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(tr(context,
            'Wähle 5, 10 oder 15 Sekunden, eine eigene Zeit (0,1–999,9 Sekunden) oder Zufall (3,0–15,0 Sekunden). Die Zufallszeit siehst du vor dem Start. Lege einen Finger auf die Spielfläche und halte ihn bis zur Zielzeit. Loslassen vor der Zielzeit bedeutet verloren. Danach zählt der Abstand zur Zielzeit – je kleiner, desto besser. Abbrüche zählen als Verlust. Im Blindmodus wird die laufende Uhr verborgen. Bestwerte werden je Zielzeit und separat für Zufall auf dem Gerät gespeichert.',
            'Choose 5, 10 or 15 seconds, a custom time (0.1–999.9 seconds) or a random target (3.0–15.0 seconds). You see the random target before starting. Hold your finger on the play area until the target time. Releasing early means you lose. After the target, the smallest difference wins. Interrupted gestures count as a loss. Blind mode hides the running clock. Best scores are saved on your device for each target, with a separate random record.')),
          const SizedBox(height: 24),
          Text(tr(context, 'Über die App', 'About the app'),
              style: const TextStyle(color: lemon, fontSize: 21, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(tr(context,
            'JUXILO · Punktlandung! · Version 1.0\nDie Spielmechanik benötigt weder ein Konto noch Internet. Die Zeitmessung dient dem Spiel, nicht offiziellen Messungen.\n\njuxilo.de',
            'JUXILO · Punktlandung! · Version 1.0\nGameplay requires neither an account nor an internet connection. Timing is intended for fun, not official measurements.\n\njuxilo.de')),
          const SizedBox(height: 24),
          Text(tr(context, 'Datenschutz und Werbung', 'Privacy and ads'),
              style: const TextStyle(color: lemon, fontSize: 21, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(tr(context,
            'Sprache und Bestwerte bleiben auf dem Gerät gespeichert. Touch-Ereignisse und Zeitmessung werden nur zur Spieldurchführung verarbeitet. Es gibt kein JUXILO-Nutzerkonto und keine Übertragung von Bestwerten an JUXILO-Server. Die interne Beta verwendet Google AdMob und UMP. Nicht personalisierte Testanzeigen werden nur auf dem Startbildschirm angefragt, wenn die Internetverbindung verfügbar ist, kein Werbefrei-Kauf vorliegt und die erforderlichen Datenschutzeinstellungen geklärt sind. Google kann technische Daten zur Einwilligungsverwaltung, Anzeigenauslieferung, Messung und Sicherheit verarbeiten. Es wird keine ATT-Berechtigung angefordert. Die einmalige Werbefrei-Schaltung und Wiederherstellung erfolgen über Apple StoreKit in der Testumgebung. Weitere Informationen: https://juxilo.de/datenschutz.html',
            'Language and best scores are stored on your device. Touch events and timing are processed only to play the game. There is no JUXILO account and no transfer of scores to JUXILO servers. The internal beta uses Google AdMob and UMP. Non-personalized test ads are requested only on the welcome screen when online, no ad-free purchase exists and the required privacy settings have been resolved. Google may process technical data for consent management, ad delivery, measurement and security. No ATT permission is requested. The one-time ad-free purchase and restoration use Apple StoreKit in the test environment. More information: https://juxilo.de/datenschutz.html')),
          const SizedBox(height: 12),
          const PrivacyOptionsButton(),
        ],
      ),
    ),
  );
}

class GamePage extends StatefulWidget {
  const GamePage({super.key, this.preferences});
  final SharedPreferences? preferences;

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> with WidgetsBindingObserver {
  final _watch = Stopwatch();
  final _random = Random();
  final _custom = TextEditingController();
  final _records = <String, int>{};
  Timer? _timer;
  int? _pointer;
  int? _target = 100;
  int _lastTarget = 100;
  TargetMode _mode = TargetMode.preset;
  RoundResult? _result;
  bool _blind = false;
  bool _needsRandom = false;
  bool get _running => _pointer != null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final prefs = widget.preferences;
    if (prefs != null) {
      for (final key in prefs.getKeys().where((key) => key.startsWith('pl_best_'))) {
        final value = prefs.getInt(key);
        if (value != null && value >= 0) _records[key] = value;
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed && _running) _finish(cancelled: true);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _watch.stop();
    _custom.dispose();
    super.dispose();
  }

  void _select(TargetMode mode, int? target) {
    if (_running) return;
    setState(() {
      _mode = mode;
      _target = target;
      if (target != null) _lastTarget = target;
      _result = null;
      _needsRandom = false;
    });
  }

  void _newRandom() => _select(TargetMode.random, nextRandomTarget(_random, _lastTarget));

  void _begin(PointerDownEvent event) {
    if (_running || _needsRandom || _target == null) return;
    // The timer is established at the actual pointer down, not on a tap callback.
    _watch
      ..reset()
      ..start();
    FocusScope.of(context).unfocus();
    setState(() {
      _pointer = event.pointer;
      _result = null;
    });
    unawaited(HapticFeedback.selectionClick());
    _timer = Timer.periodic(const Duration(milliseconds: 25), (_) {
      if (mounted && _running) setState(() {});
    });
  }

  void _end(PointerEvent event, {bool cancelled = false}) {
    if (event.pointer == _pointer) _finish(cancelled: cancelled);
  }

  void _finish({bool cancelled = false}) {
    if (!_running) return;
    _watch.stop();
    _timer?.cancel();
    _timer = null;
    final target = _target!;
    final result = RoundResult(target, _watch.elapsedMicroseconds, cancelled: cancelled);
    final key = recordKey(_mode, target);
    final previous = _records[key];
    final best = improvedRecord(previous, result);
    setState(() {
      _pointer = null;
      _result = result;
      _needsRandom = _mode == TargetMode.random;
      if (best != null) _records[key] = best;
    });
    if (best != null && best != previous) {
      final prefs = widget.preferences;
      if (prefs != null) unawaited(_saveRecord(prefs, key, best));
    }
    unawaited(HapticFeedback.mediumImpact());
  }

  Future<void> _saveRecord(SharedPreferences prefs, String key, int value) async {
    try {
      await prefs.setInt(key, value);
    } catch (_) {
      // A storage failure must not affect the current round.
    }
  }

  String _decimal(num value, int decimals) {
    final text = value.toStringAsFixed(decimals);
    return AppLanguageScope.current(context) == 'en' ? text : text.replaceAll('.', ',');
  }

  String get _status {
    final result = _result;
    if (_target == null) return tr(context, 'Gültige Zielzeit eingeben.', 'Enter a valid target time.');
    if (_running) return tr(context, 'Finger halten! Nicht zu früh loslassen.',
        'Keep holding! Don’t release too early.');
    if (result == null) return tr(context, 'Auflegen, halten und zur Zielzeit loslassen.',
        'Press, hold and release at the target time.');
    if (result.cancelled) return tr(context, 'Abgebrochen – leider verloren!', 'Interrupted – round lost!');
    if (result.lost) return tr(context, 'Zu früh losgelassen – verloren!', 'Released too early – round lost!');
    final difference = result.differenceMicros!;
    if (difference < 50000) return tr(context, 'Punktlandung! Perfekt getroffen.', 'Bullseye! Perfect timing.');
    if (difference < 250000) return tr(context, 'Ganz knapp! Noch eine Runde?', 'So close! Another round?');
    return tr(context, 'Zu spät! Versuch es noch einmal.', 'Too late! Try again.');
  }

  @override
  Widget build(BuildContext context) {
    final target = _target;
    final record = target == null ? null : _records[recordKey(_mode, target)];
    final result = _result;
    final disabled = _needsRandom || target == null;
    final clock = _running && _blind ? '••,••' : _decimal(
        (_running ? _watch.elapsedMicroseconds : result?.elapsedMicros ?? 0) / 1000000, 2);
    final fill = _running ? mint : result?.lost == true ? coral : lemon;
    final difference = result?.differenceMicros;
    return PopScope(
      canPop: !_running,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Punktlandung!', style: TextStyle(fontWeight: FontWeight.w800)),
          actions: [
            if (!_running) const LanguageToggle(),
            const SizedBox(width: 12),
          ],
          automaticallyImplyLeading: !_running,
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 530),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
                physics: _running ? const NeverScrollableScrollPhysics() : null,
                children: [
                  Text(tr(context, 'ZIELZEIT', 'TARGET TIME'),
                      style: const TextStyle(color: lavender, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 7, runSpacing: 4,
                    children: [
                      for (final t in [50, 100, 150])
                        ChoiceChip(label: Text('${t ~/ 10} s'),
                          selected: _mode == TargetMode.preset && target == t,
                          onSelected: _running ? null : (_) => _select(TargetMode.preset, t)),
                      ChoiceChip(
                        key: const Key('random'),
                        label: Text(tr(context, 'Zufall', 'Random')),
                        selected: _mode == TargetMode.random,
                        onSelected: _running ? null : (_) => _newRandom()),
                      ChoiceChip(
                        label: Text(tr(context, 'Eigene', 'Custom')),
                        selected: _mode == TargetMode.custom,
                        onSelected: _running ? null : (_) => _select(TargetMode.custom, parseTarget(_custom.text))),
                    ],
                  ),
                  if (_mode == TargetMode.custom) ...[
                    const SizedBox(height: 8),
                    TextField(
                      key: const Key('custom'),
                      controller: _custom,
                      enabled: !_running,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      textInputAction: TextInputAction.done,
                      maxLength: 5,
                      decoration: InputDecoration(
                        labelText: tr(context, 'Eigene Zeit (Sek.)', 'Custom time (sec.)'),
                        hintText: tr(context, 'z. B. 7,5', 'e.g. 7.5'),
                        counterText: '',
                        errorText: target == null ? tr(context, '0,1–999,9; eine Nachkommastelle',
                            '0.1–999.9; one decimal place') : null,
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: (text) => _select(TargetMode.custom, parseTarget(text)),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 18),
                    decoration: BoxDecoration(
                      color: panel, borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: lavender.withValues(alpha: .5))),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(tr(context, 'Dein Ziel', 'Your target'), style: const TextStyle(color: lavender)),
                      Text(target == null ? '–' : '${_decimal(target / 10, 1)} s',
                          key: const Key('target-display'),
                          style: const TextStyle(fontSize: 25, color: lemon, fontWeight: FontWeight.w900)),
                    ]),
                  ),
                  const SizedBox(height: 8),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(clock,
                      key: const Key('clock'),
                      style: const TextStyle(fontSize: 68, height: 1.15,
                          fontWeight: FontWeight.w900, fontFeatures: [FontFeature.tabularFigures()])),
                  ),
                  Text(_status, textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, color: result?.lost == true ? coral : Colors.white)),
                  CheckboxListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    value: _blind,
                    onChanged: _running ? null : (value) => setState(() => _blind = value ?? false),
                    title: Text(tr(context, 'Blindmodus – Uhr verbergen', 'Blind mode – hide the clock')),
                  ),
                  Semantics(
                    button: true, enabled: !disabled,
                    label: tr(context, 'Finger auflegen und halten, zur Zielzeit loslassen',
                        'Press and hold, release at the target time'),
                    child: Listener(
                      key: const Key('hold'),
                      behavior: HitTestBehavior.opaque,
                      onPointerDown: _begin,
                      onPointerUp: (event) => _end(event),
                      onPointerCancel: (event) => _end(event, cancelled: true),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        height: 112,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: disabled ? panel : fill,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          _running ? tr(context, 'GEDRÜCKT HALTEN …', 'KEEP HOLDING …')
                            : _needsRandom ? tr(context, 'RUNDE BEENDET', 'ROUND COMPLETE')
                            : result != null ? tr(context, 'NOCHMAL HALTEN', 'HOLD AGAIN')
                            : tr(context, 'FINGER AUFLEGEN & HALTEN', 'PRESS & HOLD'),
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900,
                              color: disabled ? lavender : night),
                        ),
                      ),
                    ),
                  ),
                  if (_needsRandom) ...[
                    const SizedBox(height: 8),
                    OutlinedButton(
                      key: const Key('next-random'),
                      onPressed: _newRandom,
                      child: Text(tr(context, 'NEUE ZUFALLSZEIT', 'NEW RANDOM TARGET')),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(child: _Metric(label: tr(context, 'ABWEICHUNG', 'DIFFERENCE'),
                        value: result?.lost == true ? tr(context, 'VERLOREN', 'LOST')
                          : difference == null ? '–' : '+${_decimal(difference / 1000000, 2)} s',
                        color: result?.lost == true ? coral : mint)),
                    const SizedBox(width: 8),
                    Expanded(child: _Metric(label: tr(context, 'BESTWERT', 'BEST'),
                        value: record == null ? '–' : '${_decimal(record / 1000000, 2)} s',
                        color: lavender)),
                  ]),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value, required this.color});
  final String label;
  final String value;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16)),
    child: Column(children: [
      Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      FittedBox(fit: BoxFit.scaleDown, child: Text(value,
        style: TextStyle(fontSize: 23, color: color, fontWeight: FontWeight.w900))),
    ]),
  );
}
