import 'package:flutter/material.dart';
import '../models/muscle.dart';

class RecoveryService {
  static double recoveryRatio(Muscle muscle, DateTime now) {
    final last = muscle.lastWorkedAt;
    if (last == null) return 1.0;

    final elapsedMinutes = now.difference(last).inMinutes;
    final totalMinutes = muscle.recoveryHours * 60;

    final r = elapsedMinutes / totalMinutes;
    if (r < 0) return 0;
    if (r > 1) return 1;
    return r;
  }

  static Color colorForRatio(double r) {
    if (r < 0.33) return Colors.red;
    if (r < 0.66) return Colors.orange;
    return Colors.green;
  }

  static String timeRemainingText(Muscle muscle, DateTime now) {
    final last = muscle.lastWorkedAt;
    if (last == null) return 'Fully recovered';

    final total = Duration(hours: muscle.recoveryHours);
    final elapsed = now.difference(last);
    final remaining = total - elapsed;

    if (remaining.isNegative) return 'Fully recovered';

    final hours = remaining.inHours;
    final minutes = remaining.inMinutes % 60;
    return '${hours}h ${minutes}m remaining';
  }
}
