import 'dart:async';
import 'dart:math';
import 'dart:ui' show FontFeature;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_information.dart';
import 'app_version.dart';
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
        child: Column(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(22, 6, 22, 0),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: 480,
                        minHeight: max(0.0, constraints.maxHeight - 6),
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
                                      builder: (_) => const AppInformationPage(),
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
                                  'Eine Zielzeit. Zwei Spielmodi.\nWie gut ist dein Zeitgefühl?',
                                  'One target time. Two modes.\nHow good is your sense of time?'),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFFCDC9E0),
                                height: 1.45,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 24),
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
                                        'Tippe zum Starten und Stoppen.\nOder halte und lass genau richtig los.',
                                        'Tap to start and stop.\nOr hold and release on time.'),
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
            const Padding(
              padding: EdgeInsets.fromLTRB(22, 0, 22, 16),
              child: AppVersionLabel(compact: true),
            ),
          ],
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
  PlayMode _playMode = PlayMode.tap;
  bool _running = false;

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

  void _selectPlayMode(PlayMode mode) {
    if (_running || _playMode == mode) return;
    setState(() {
      _playMode = mode;
      _result = null;
      if (_needsRandom) {
        _target = nextRandomTarget(_random, _lastTarget);
        _lastTarget = _target!;
        _needsRandom = false;
      }
    });
  }

  void _toggleTap() {
    if (_playMode != PlayMode.tap) return;
    if (_running) {
      _finish();
    } else {
      _startRound();
    }
  }

  void _begin(PointerDownEvent event) {
    if (_playMode != PlayMode.hold) return;
    _startRound(pointer: event.pointer);
  }

  void _startRound({int? pointer}) {
    if (_running || _needsRandom || _target == null) return;
    // Tap mode measures between completed taps; hold mode starts on pointer down.
    _watch
      ..reset()
      ..start();
    FocusScope.of(context).unfocus();
    setState(() {
      _running = true;
      _pointer = pointer;
      _result = null;
    });
    unawaited(HapticFeedback.selectionClick());
    _timer = Timer.periodic(const Duration(milliseconds: 25), (_) {
      if (mounted && _running) setState(() {});
    });
  }

  void _end(PointerEvent event, {bool cancelled = false}) {
    if (_playMode == PlayMode.hold && event.pointer == _pointer) {
      _finish(cancelled: cancelled);
    }
  }

  void _finish({bool cancelled = false}) {
    if (!_running) return;
    _watch.stop();
    _timer?.cancel();
    _timer = null;
    final target = _target!;
    final result = RoundResult(target, _watch.elapsedMicroseconds,
        cancelled: cancelled, playMode: _playMode);
    final key = recordKey(_mode, target, playMode: _playMode);
    final previous = _records[key];
    final best = improvedRecord(previous, result);
    setState(() {
      _running = false;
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
    if (_running) return _playMode == PlayMode.tap
        ? tr(context, 'Bei der Zielzeit STOPP tippen.', 'Tap STOP at the target time.')
        : tr(context, 'Finger bis zur Zielzeit halten.',
            'Keep holding until the target time.');
    if (result == null) return _playMode == PlayMode.tap
        ? tr(context, 'Mit START beginnen. Bei der Zielzeit stoppen.', 'Tap START, then stop at the target time.')
        : tr(context, 'Auflegen. Halten. Bei der Zielzeit loslassen.',
            'Press, hold and release at the target time.');
    if (result.cancelled) return tr(context, 'Abgebrochen – leider verloren!', 'Interrupted – round lost!');
    if (result.lost) return tr(context, 'Zu früh losgelassen – verloren!', 'Released too early – round lost!');
    final difference = result.differenceMicros!;
    final deviation = difference.abs();
    if (deviation < 50000) return tr(context, 'Punktlandung! Perfekt getroffen.', 'Bullseye! Perfect timing.');
    if (deviation < 250000) return tr(context, 'Ganz knapp! Noch eine Runde?', 'So close! Another round?');
    if (difference < 0) return tr(context, 'Zu früh! Versuch es noch einmal.', 'Too early! Try again.');
    return tr(context, 'Zu spät! Versuch es noch einmal.', 'Too late! Try again.');
  }

  @override
  Widget build(BuildContext context) {
    final target = _target;
    final record = target == null ? null : _records[recordKey(_mode, target, playMode: _playMode)];
    final result = _result;
    final disabled = _needsRandom || target == null;
    final elapsedMicros = _running ? _watch.elapsedMicroseconds : result?.elapsedMicros ?? 0;
    // Never round a hold-mode clock up to the target before it is reached.
    final elapsedMillis = _running || _playMode == PlayMode.hold
        ? elapsedMicros ~/ 1000
        : (elapsedMicros + 500) ~/ 1000;
    final clock = _running && _blind ? tr(context, '••,•••', '••.•••')
        : _decimal(elapsedMillis / 1000, 3);
    final fill = _running ? mint : result?.lost == true ? coral : lemon;
    final difference = result?.differenceMicros;
    const decimals = 3;
    final differenceText = difference == null ? '–'
        : '${difference < 0 ? '−' : difference > 0 ? '+' : ''}${_decimal(difference.abs() / 1000000, decimals)} s';
    final buttonLabel = _playMode == PlayMode.tap
        ? (_running ? tr(context, 'STOPP', 'STOP')
            : _needsRandom ? tr(context, 'RUNDE BEENDET', 'ROUND COMPLETE')
            : tr(context, 'START', 'START'))
        : (_running ? tr(context, 'GEDRÜCKT HALTEN …', 'KEEP HOLDING …')
            : _needsRandom ? tr(context, 'RUNDE BEENDET', 'ROUND COMPLETE')
            : result != null ? tr(context, 'NOCHMAL HALTEN', 'HOLD AGAIN')
            : tr(context, 'FINGER AUFLEGEN & HALTEN', 'PRESS & HOLD'));
    final buttonFace = AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      height: 94,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: disabled ? panel : fill,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(12),
      child: Text(buttonLabel,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900,
            color: disabled ? lavender : night)),
    );
    return PopScope(
      canPop: !_running,
      child: Scaffold(
        appBar: AppBar(
          title: const FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text('Punktlandung!', style: TextStyle(fontWeight: FontWeight.w800)),
          ),
          actions: [
            if (!_running) ...[
              const LanguageToggle(),
              IconButton(
                key: const Key('game-info'),
                tooltip: tr(context, 'Anleitung und Infos', 'Instructions and information'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const AppInformationPage(),
                  ),
                ),
                icon: const Icon(Icons.info_outline, color: lemon),
              ),
            ],
            const SizedBox(width: 8),
          ],
          automaticallyImplyLeading: !_running,
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 530),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
                physics: _running ? const NeverScrollableScrollPhysics() : null,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                  _OptionHeading(tr(context, 'SPIELMODUS', 'GAME MODE')),
                  const SizedBox(height: 5),
                  Row(
                    key: const Key('game-mode-row'),
                    children: [
                      Expanded(child: _GameOption(
                        optionKey: const Key('mode-tap'),
                        label: tr(context, 'Start & Stopp', 'Start & stop'),
                        selected: _playMode == PlayMode.tap,
                        onPressed: _running ? null : () => _selectPlayMode(PlayMode.tap),
                      )),
                      const SizedBox(width: 6),
                      Expanded(child: _GameOption(
                        optionKey: const Key('mode-hold'),
                        label: tr(context, 'Halten & Loslassen', 'Hold & release'),
                        selected: _playMode == PlayMode.hold,
                        onPressed: _running ? null : () => _selectPlayMode(PlayMode.hold),
                      )),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _OptionHeading(tr(context, 'ZIELZEIT', 'TARGET TIME')),
                  const SizedBox(height: 5),
                  Row(
                    key: const Key('target-time-row'),
                    children: [
                      for (final t in [50, 100, 150]) ...[
                        Expanded(
                          flex: 5,
                          child: _GameOption(
                            optionKey: Key('target-${t ~/ 10}'),
                            label: '${t ~/ 10} s',
                            selected: _mode == TargetMode.preset && target == t,
                            onPressed: _running ? null : () => _select(TargetMode.preset, t),
                          ),
                        ),
                        const SizedBox(width: 5),
                      ],
                      Expanded(
                        flex: 7,
                        child: _GameOption(
                          optionKey: const Key('random'),
                          label: tr(context, 'Zufall', 'Random'),
                          selected: _mode == TargetMode.random,
                          onPressed: _running ? null : _newRandom,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        flex: 7,
                        child: _GameOption(
                          optionKey: const Key('target-custom'),
                          label: tr(context, 'Eigene', 'Custom'),
                          selected: _mode == TargetMode.custom,
                          onPressed: _running ? null : () => _select(TargetMode.custom, parseTarget(_custom.text)),
                        ),
                      ),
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
                    child: Row(children: [
                      Expanded(
                        child: Text(
                          tr(context, 'Dein Ziel', 'Your target'),
                          style: const TextStyle(color: lavender),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              target == null ? '–' : '${_decimal(target / 10, 1)} s',
                              key: const Key('target-display'),
                              maxLines: 1,
                              style: const TextStyle(fontSize: 25, color: lemon, fontWeight: FontWeight.w900),
                            ),
                          ),
                        ),
                      ),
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
                  ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 40),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
                      child: Center(
                        child: Text(
                          _status,
                          key: const Key('game-status'),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.35,
                            fontWeight: FontWeight.w500,
                            color: result?.lost == true ? coral
                                : _running ? mint
                                : const Color(0xFFC7C3D9),
                          ),
                        ),
                      ),
                    ),
                  ),
                  CheckboxListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    value: _blind,
                    onChanged: _running ? null : (value) => setState(() => _blind = value ?? false),
                    title: Text(
                      tr(context, 'Blindmodus – Uhr verbergen', 'Blind mode – hide the clock'),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  if (_playMode == PlayMode.tap)
                    Semantics(
                      button: true, enabled: !disabled,
                      child: GestureDetector(
                        key: const Key('start-stop'),
                        behavior: HitTestBehavior.opaque,
                        onTap: disabled ? null : _toggleTap,
                        child: buttonFace,
                      ),
                    )
                  else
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
                        child: buttonFace,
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
                    Expanded(child: _Metric(key: const Key('difference-metric'), label: tr(context, 'ABWEICHUNG', 'DIFFERENCE'),
                        value: result?.lost == true ? tr(context, 'VERLOREN', 'LOST')
                          : differenceText,
                        color: result?.lost == true ? coral : mint)),
                    const SizedBox(width: 8),
                    Expanded(child: _Metric(key: const Key('best-metric'), label: tr(context, 'BESTWERT', 'BEST'),
                        value: record == null ? '–' : '${_decimal(record / 1000000, decimals)} s',
                        color: lavender)),
                  ]),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OptionHeading extends StatelessWidget {
  const _OptionHeading(this.label);
  final String label;

  @override
  Widget build(BuildContext context) => Text(
    label,
    style: const TextStyle(
      color: lavender,
      fontSize: 12,
      fontWeight: FontWeight.w800,
      letterSpacing: .8,
    ),
  );
}

/// Compact, full-width selector: the label never wraps to another row.
/// The fixed 44-point target and selection semantics remain available on
/// smaller devices; only the label scales down if necessary.
class _GameOption extends StatelessWidget {
  const _GameOption({
    required this.optionKey,
    required this.label,
    required this.selected,
    required this.onPressed,
  });

  final Key optionKey;
  final String label;
  final bool selected;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    child: SizedBox(
      height: 44,
      child: FilledButton(
        key: optionKey,
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: selected ? lavender : panel,
          foregroundColor: selected ? night : Colors.white,
          disabledBackgroundColor: selected ? lavender : panel,
          disabledForegroundColor: selected ? night.withValues(alpha: .64)
              : const Color(0xFF88849E),
          minimumSize: Size.zero,
          padding: const EdgeInsets.symmetric(horizontal: 5),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.standard,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
          side: BorderSide(color: selected ? lavender : const Color(0xFF45435F)),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            softWrap: false,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    ),
  );
}

class _Metric extends StatelessWidget {
  const _Metric({super.key, required this.label, required this.value, required this.color});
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
