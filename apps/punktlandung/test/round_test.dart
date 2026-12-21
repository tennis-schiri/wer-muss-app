import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:punktlandung/round.dart';

void main() {
  test('custom time accepts exactly one decimal and valid range', () {
    for (final entry in {'0,1': 1, '999.9': 9999, '7,5': 75, '10': 100}.entries) {
      expect(parseTarget(entry.key), entry.value);
    }
    for (final value in ['', '0', '1000', '7.55', '-1', '1e2', 'NaN']) {
      expect(parseTarget(value), isNull);
    }
  });
  test('early release loses even one microsecond before target', () {
    expect(const RoundResult(100, 9999999).lost, isTrue);
    expect(const RoundResult(100, 10000000).differenceMicros, 0);
    expect(const RoundResult(100, 10082000).differenceMicros, 82000);
  });
  test('start/stop scores both early and late stops with signed deviation', () {
    const early = RoundResult(100, 9750000, playMode: PlayMode.tap);
    const late = RoundResult(100, 10250000, playMode: PlayMode.tap);
    const exact = RoundResult(100, 10000000, playMode: PlayMode.tap);
    expect(early.lost, isFalse);
    expect(early.differenceMicros, -250000);
    expect(early.deviationMicros, 250000);
    expect(late.differenceMicros, 250000);
    expect(late.deviationMicros, 250000);
    expect(exact.differenceMicros, 0);
    expect(improvedRecord(null, early), 250000);
    expect(improvedRecord(100000, early), 100000);
    expect(improvedRecord(300000, late), 250000);
    expect(improvedRecord(300000, exact), 0);
  });
  test('interrupted start/stop round has no result or record', () {
    const interrupted = RoundResult(100, 9700000,
        cancelled: true, playMode: PlayMode.tap);
    expect(interrupted.lost, isTrue);
    expect(interrupted.differenceMicros, isNull);
    expect(improvedRecord(null, interrupted), isNull);
    expect(improvedRecord(15000, interrupted), 15000);
  });
  test('interruption loses even after target and never overwrites a record', () {
    const cancelled = RoundResult(100, 12000000, cancelled: true);
    expect(cancelled.lost, isTrue);
    expect(improvedRecord(null, cancelled), isNull);
    expect(improvedRecord(0, cancelled), 0);
    expect(improvedRecord(50000, const RoundResult(100, 10010000)), 10000);
    expect(improvedRecord(0, const RoundResult(100, 10010000)), 0);
  });
  test('random target in inclusive range without immediate repeat', () {
    final random = Random(21);
    final seen = <int>{};
    var previous = 100;
    for (var i = 0; i < 10000; i++) {
      final next = nextRandomTarget(random, previous);
      expect(next, inInclusiveRange(30, 150));
      expect(next, isNot(previous));
      seen.add(next);
      previous = next;
    }
    expect(seen.length, 121);
  });
  test('records shared by target across preset and custom, random separate', () {
    expect(recordKey(TargetMode.preset, 100), recordKey(TargetMode.custom, 100));
    expect(recordKey(TargetMode.preset, 100), isNot(recordKey(TargetMode.preset, 50)));
    expect(recordKey(TargetMode.random, 30), recordKey(TargetMode.random, 150));
    expect(recordKey(TargetMode.random, 100), isNot(recordKey(TargetMode.preset, 100)));
  });
  test('records are isolated by game mode and legacy hold keys are retained', () {
    expect(recordKey(TargetMode.preset, 100), 'pl_best_100');
    expect(recordKey(TargetMode.random, 100), 'pl_best_random');
    expect(recordKey(TargetMode.preset, 100, playMode: PlayMode.tap), 'pl_best_tap_100');
    expect(recordKey(TargetMode.custom, 100, playMode: PlayMode.tap), 'pl_best_tap_100');
    expect(recordKey(TargetMode.random, 100, playMode: PlayMode.tap), 'pl_best_tap_random');
    expect(recordKey(TargetMode.random, 150, playMode: PlayMode.tap), 'pl_best_tap_random');
  });
}
