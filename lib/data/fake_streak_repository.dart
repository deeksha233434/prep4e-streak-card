import '../models/streak_day.dart';

class FakeStreakRepository {
  StreakSummary getInitialSampleStreak({bool simulateMissedDay = false}) {
    final days = simulateMissedDay
        ? const [
            StreakDay(label: 'Mon', completed: true),
            StreakDay(label: 'Tue', completed: true),
            StreakDay(label: 'Wed', completed: true),
            StreakDay(label: 'Thu', completed: false),
            StreakDay(label: 'Fri', completed: true),
            StreakDay(label: 'Sat', completed: false),
            StreakDay(label: 'Sun', completed: false),
          ]
        : const [
            StreakDay(label: 'Mon', completed: false),
            StreakDay(label: 'Tue', completed: true),
            StreakDay(label: 'Wed', completed: true),
            StreakDay(label: 'Thu', completed: true),
            StreakDay(label: 'Fri', completed: true),
            StreakDay(label: 'Sat', completed: true),
            StreakDay(label: 'Sun', completed: false),
          ];

    return StreakSummary(
      currentStreak: simulateMissedDay ? 1 : 5,
      bestStreak: simulateMissedDay ? 6 : 7,
      practisedToday: false,
      missedYesterday: simulateMissedDay,
      lastSevenDays: days,
    );
  }
}
