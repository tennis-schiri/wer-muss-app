import 'dart:math';

enum TargetMode { preset, custom, random }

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
  const RoundResult(this.targetTenths, this.elapsedMicros, {this.cancelled = false});
  final int targetTenths;
  final int elapsedMicros;
  final bool cancelled;
  bool get lost => cancelled || elapsedMicros < targetTenths * 100000;
  int? get differenceMicros => lost ? null : elapsedMicros - targetTenths * 100000;
}

String recordKey(TargetMode mode, int targetTenths) =>
    mode == TargetMode.random ? 'pl_best_random' : 'pl_best_$targetTenths';

int? improvedRecord(int? old, RoundResult result) {
  final difference = result.differenceMicros;
  if (difference == null) return old;
  return old == null || difference < old ? difference : old;
}
