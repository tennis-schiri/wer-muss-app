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
}
