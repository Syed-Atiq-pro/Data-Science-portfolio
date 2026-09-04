enum CompletionStatus { complete, partial, skipped }
enum ScheduleKind { daily, weekly, interval }

class HabitSchedule {
  const HabitSchedule.daily() : kind = ScheduleKind.daily, weekdays = const [], everyDays = 1, anchorDate = null;
  const HabitSchedule.weekly(this.weekdays) : kind = ScheduleKind.weekly, everyDays = 1, anchorDate = null;
  const HabitSchedule.interval(this.everyDays, this.anchorDate) : kind = ScheduleKind.interval, weekdays = const [];
  final ScheduleKind kind;
  final List<int> weekdays;
  final int everyDays;
  final DateTime? anchorDate;
  Map<String, dynamic> toJson() => {'kind': kind.name, 'weekdays': weekdays, 'everyDays': everyDays, 'anchorDate': anchorDate?.toIso8601String()};
}

class Habit {
  const Habit({required this.id, required this.ownerId, required this.title, required this.schedule, required this.timeZone, this.graceDays = 0, this.archivedAt, required this.updatedAt});
  final String id, ownerId, title, timeZone;
  final HabitSchedule schedule;
  final int graceDays;
  final DateTime? archivedAt;
  final DateTime updatedAt;
}

class HabitCompletion {
  const HabitCompletion({required this.id, required this.habitId, required this.localDate, required this.status, required this.progress, required this.occurredAt, required this.updatedAt});
  final String id, habitId, localDate;
  final CompletionStatus status;
  final double progress;
  final DateTime occurredAt, updatedAt;
  static String idFor(String habitId, String localDate) => '$habitId:$localDate';
}
