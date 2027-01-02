import 'package:intl/intl.dart';

extension DateTimeX on DateTime {
  String toHumanString() =>
      '${DateFormat.yMMMd().format(this)}, ${DateFormat.Hm().format(this)}';

  String toTechString() => DateFormat('yyyyMMdd_HHmmss').format(this);

  String toMMMMYYYY() => DateFormat('MMMM yyyy').format(this);

  String toHumanDate() => DateFormat.yMMMd().format(this);

  String toDayDiff({DateTime? now}) {
    final current = now ?? DateTime.now();

    final todayUtc = DateTime.utc(current.year, current.month, current.day);
    final targetUtc = DateTime.utc(year, month, day);

    final dayDiff = targetUtc.difference(todayUtc).inDays;

    return switch (dayDiff) {
      0 => 'today',
      -1 => 'yesterday',
      1 => 'tomorrow',
      < -1 => '${dayDiff.abs()} days ago',
      _ => 'in $dayDiff days',
    };
  }

  String dateSpan(DateTime? other) {
    if (other == null) {
      return '${DateFormat.yMMMd().format(this)} -';
    }
    final earlier = isBefore(other) ? this : other;
    final later = isBefore(other) ? other : this;
    if (earlier.year == later.year) {
      return '${DateFormat.MMMd().format(earlier)} - ${DateFormat.yMMMd().format(later)}';
    } else {
      return '${DateFormat.yMMMd().format(earlier)} - ${DateFormat.yMMMd().format(later)}';
    }
  }

  String prettyDuration(DateTime other, {bool short = false}) {
    final diff = difference(other);
    final totalMinutes = (diff.abs().inSeconds / 60).round();

    if (totalMinutes >= Duration.minutesPerDay - 30) {
      final days = (totalMinutes / Duration.minutesPerDay).round();
      final label = short
          ? 'd'
          : days == 1
          ? ' day'
          : ' days';
      return '$days$label';
    }

    if (totalMinutes >= Duration.minutesPerHour) {
      final hours = (totalMinutes / Duration.minutesPerHour).round();
      final label = short
          ? 'h'
          : hours == 1
          ? ' hour'
          : ' hours';
      return '$hours$label';
    }

    final label = short
        ? 'min'
        : totalMinutes == 1
        ? ' minute'
        : ' minutes';
    return '$totalMinutes$label';
  }
}
