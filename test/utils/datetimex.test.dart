import 'package:js_flutter/utils/datetimex.dart';
import 'package:test/test.dart';

void main() {
  final base = DateTime(2026, 12, 29, 12, 0);

  group('DateTime.prettyDuration', () {
    test('handles zero and sub-minute rounding', () {
      expect(base.prettyDuration(base), '0 minutes');
      expect(base.prettyDuration(base, short: true), '0min');
      expect(
        base.prettyDuration(base.add(const Duration(seconds: 29))),
        '0 minutes',
      );
      expect(
        base.prettyDuration(base.add(const Duration(seconds: 30))),
        '1 minute',
      );
      expect(
        base.prettyDuration(base.add(const Duration(seconds: 30)), short: true),
        '1min',
      );
      expect(
        base.prettyDuration(base.add(const Duration(seconds: 89))),
        '1 minute',
      );
      expect(
        base.prettyDuration(base.add(const Duration(seconds: 90))),
        '2 minutes',
      );
    });

    test(
      'transitions cleanly from minutes to hours without printing 60 minutes',
      () {
        expect(
          base.prettyDuration(
            base.add(const Duration(minutes: 59, seconds: 29)),
          ),
          '59 minutes',
        );
        expect(
          base.prettyDuration(
            base.add(const Duration(minutes: 59, seconds: 30)),
          ),
          '1 hour',
        );
        expect(
          base.prettyDuration(
            base.add(const Duration(minutes: 59, seconds: 30)),
            short: true,
          ),
          '1h',
        );
        expect(
          base.prettyDuration(base.add(const Duration(hours: 1))),
          '1 hour',
        );
      },
    );

    test('rounds hours at the 30-minute boundary', () {
      expect(
        base.prettyDuration(base.add(const Duration(hours: 1, minutes: 29))),
        '1 hour',
      );
      expect(
        base.prettyDuration(base.add(const Duration(hours: 1, minutes: 30))),
        '2 hours',
      );
      expect(
        base.prettyDuration(
          base.add(const Duration(hours: 1, minutes: 30)),
          short: true,
        ),
        '2h',
      );
      expect(
        base.prettyDuration(base.add(const Duration(hours: 23, minutes: 29))),
        '23 hours',
      );
    });

    test(
      'transitions cleanly from hours to days without printing 24 hours',
      () {
        expect(
          base.prettyDuration(
            base.add(const Duration(hours: 23, minutes: 29, seconds: 30)),
          ),
          '1 day',
        );
        expect(
          base.prettyDuration(base.add(const Duration(hours: 23, minutes: 30))),
          '1 day',
        );
        expect(
          base.prettyDuration(
            base.add(const Duration(hours: 23, minutes: 30)),
            short: true,
          ),
          '1d',
        );
        expect(base.prettyDuration(base.add(const Duration(days: 1))), '1 day');
      },
    );

    test('rounds days at the 12-hour boundary and never promotes to weeks', () {
      expect(
        base.prettyDuration(
          base.add(const Duration(days: 1, hours: 11, minutes: 59)),
        ),
        '1 day',
      );
      expect(
        base.prettyDuration(base.add(const Duration(days: 1, hours: 12))),
        '2 days',
      );
      expect(
        base.prettyDuration(
          base.add(const Duration(days: 1, hours: 12)),
          short: true,
        ),
        '2d',
      );
      expect(
        base.prettyDuration(base.add(const Duration(days: 10))),
        '10 days',
      );
    });

    test('is symmetric when other is earlier than this DateTime', () {
      expect(
        base.prettyDuration(base.subtract(const Duration(minutes: 45))),
        '45 minutes',
      );
      expect(
        base.prettyDuration(
          base.subtract(const Duration(hours: 23, minutes: 30)),
          short: true,
        ),
        '1d',
      );
    });
  });

  group('DateTime.dayDiff', () {
    test('test dayDiff', () {
      final now = DateTime(2027, 1, 2, 11, 18);

      expect(DateTime(2027, 1, 2, 0, 1).toDayDiff(now: now), 'today'); // today
      expect(DateTime(2027, 1, 1, 23, 59).toDayDiff(now: now), 'yesterday');
      expect(DateTime(2026, 12, 30, 8, 0).toDayDiff(now: now), '3 days ago');
      expect(DateTime(2027, 1, 3, 22, 0).toDayDiff(now: now), 'tomorrow');
      expect(DateTime(2027, 1, 6, 9, 30).toDayDiff(now: now), 'in 4 days');
    });
  });
}
