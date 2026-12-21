import 'dart:math';

enum TargetMode { preset, custom, random }

/// Separate mechanics; the original hold mode keeps its existing records.
enum PlayMode { tap, hold }

/// A target is stored in integer tenths; time is measured in microseconds.
int? parseTarget(String input) {
  final text = input.trim();
  if (!RegExp(r'^\d{1,3}(?:[.,]\d)?$').hasMatch(text)) return null;
  final parts = text.replaceAll(',', '.').split('.');
  final tenths = int.parse(parts.first) * 10 +
      (parts.length == 2 ? int.parse(parts.last) : 0);
  return tenths >= 1 && tenths <= 9999 ? tenths : null;
}

int nextRandomTarget(Random random, int previous) {
  // 121 inclusive tenths from 3.0 to 15.0, excluding the previous target.
  if (previous < 30 || previous > 150) return 30 + random.nextInt(121);
  final candidate = 30 + random.nextInt(120);
  return candidate >= previous ? candidate + 1 : candidate;
}

class RoundResult {
  const RoundResult(this.targetTenths, this.elapsedMicros, {
    this.cancelled = false,
    this.playMode = PlayMode.hold,
  });
  final int targetTenths;
  final int elapsedMicros;
  final bool cancelled;
  final PlayMode playMode;
  bool get lost => cancelled ||
      (playMode == PlayMode.hold && elapsedMicros < targetTenths * 100000);

  /// Signed difference: negative means too early, positive means too late.
  int? get differenceMicros => lost ? null : elapsedMicros - targetTenths * 100000;
  int? get deviationMicros => differenceMicros?.abs();
}

String recordKey(TargetMode mode, int targetTenths, {
  PlayMode playMode = PlayMode.hold,
}) {
  final prefix = playMode == PlayMode.tap ? 'pl_best_tap_' : 'pl_best_';
  return mode == TargetMode.random ? '${prefix}random' : '$prefix$targetTenths';
}

int? improvedRecord(int? old, RoundResult result) {
  final difference = result.deviationMicros;
  if (difference == null) return old;
  return old == null || difference < old ? difference : old;
}
