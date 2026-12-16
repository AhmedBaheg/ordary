import 'dart:convert';

/// Resolves active seasonal occasion keys strictly from Firebase Remote Config
/// `seasonal_schedule` JSON using Egyptian local calendar dates (UTC+2).
class SeasonalScheduleResolver {
  const SeasonalScheduleResolver();

  static const String defaultSeason = 'default';

  /// Returns today's calendar date in Egypt local time (UTC+2).
  static DateTime defaultEgyptToday() {
    final egypt = DateTime.now().toUtc().add(const Duration(hours: 2));
    return DateTime.utc(egypt.year, egypt.month, egypt.day);
  }

  /// Resolves the active occasion for [now] solely from [scheduleJson].
  /// Returns [defaultSeason] when no valid entry matches [now].
  String resolveSeason({required DateTime now, required String scheduleJson}) {
    final today = DateTime.utc(now.year, now.month, now.day);
    return _matchScheduledOccasion(today, scheduleJson) ?? defaultSeason;
  }

  String? _matchScheduledOccasion(DateTime today, String scheduleJson) {
    final trimmed = scheduleJson.trim();
    if (trimmed.isEmpty) return null;

    final dynamic decoded;
    try {
      decoded = jsonDecode(trimmed);
    } catch (_) {
      return null;
    }

    if (decoded is! List) return null;

    for (final entry in decoded) {
      if (entry is! Map) continue;
      final season = entry['season'];
      final startRaw = entry['start_date'];
      final endRaw = entry['end_date'];
      if (season is! String || startRaw is! String || endRaw is! String) {
        continue;
      }

      final normalizedSeason = season.trim().toLowerCase();
      final start = _parseDateOnly(startRaw);
      final end = _parseDateOnly(endRaw);
      if (normalizedSeason.isEmpty ||
          start == null ||
          end == null ||
          end.isBefore(start)) {
        continue;
      }

      if (!today.isBefore(start) && !today.isAfter(end)) {
        return normalizedSeason;
      }
    }
    return null;
  }

  DateTime? _parseDateOnly(String raw) {
    final parts = raw.trim().split('-');
    if (parts.length != 3) return null;
    final y = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    final d = int.tryParse(parts[2]);
    if (y == null || m == null || d == null) return null;
    if (m < 1 || m > 12 || d < 1 || d > 31) return null;
    final parsed = DateTime.utc(y, m, d);
    if (parsed.year != y || parsed.month != m || parsed.day != d) return null;
    return parsed;
  }
}
