import 'habit.dart';

class StreakCalculator {
  const StreakCalculator();
  String localDate(DateTime instant) => '${instant.year.toString().padLeft(4, '0')}-${instant.month.toString().padLeft(2, '0')}-${instant.day.toString().padLeft(2, '0')}';
  bool isDue(Habit habit, DateTime day) {
    final normalized = DateTime.utc(day.year, day.month, day.day);
    switch (habit.schedule.kind) {
      case ScheduleKind.daily: return true;
      case ScheduleKind.weekly: return habit.schedule.weekdays.contains(normalized.weekday % 7);
      case ScheduleKind.interval: return normalized.difference(DateTime.utc(habit.schedule.anchorDate!.year, habit.schedule.anchorDate!.month, habit.schedule.anchorDate!.day)).inDays % habit.schedule.everyDays == 0;
    }
  }
  int calculate(Habit habit, Iterable<HabitCompletion> completions, DateTime through) {
    final done = completions.where((c) => c.status == CompletionStatus.complete && c.progress >= 1).map((c) => c.localDate).toSet();
    var date = DateTime.utc(through.year, through.month, through.day), grace = habit.graceDays, streak = 0;
    for (var i = 0; i < 3660; i++, date = date.subtract(const Duration(days: 1))) {
      if (!isDue(habit, date)) continue;
      if (done.contains(localDate(date))) { streak++; continue; }
      if (grace-- > 0) continue;
      break;
    }
    return streak;
  }
}
