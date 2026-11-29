class StreakDay {
  final String label;
  final bool completed;

  const StreakDay({
    required this.label,
    required this.completed,
  });

  StreakDay copyWith({
    String? label,
    bool? completed,
  }) {
    return StreakDay(
      label: label ?? this.label,
      completed: completed ?? this.completed,
    );
  }
}

class StreakSummary {
  final int currentStreak;
  final int bestStreak;
  final bool practisedToday;
  final bool missedYesterday;
  final List<StreakDay> lastSevenDays;

  const StreakSummary({
    required this.currentStreak,
    required this.bestStreak,
    required this.practisedToday,
    required this.missedYesterday,
    required this.lastSevenDays,
  });

  StreakSummary copyWith({
    int? currentStreak,
    int? bestStreak,
    bool? practisedToday,
    bool? missedYesterday,
    List<StreakDay>? lastSevenDays,
  }) {
    return StreakSummary(
      currentStreak: currentStreak ?? this.currentStreak,
      bestStreak: bestStreak ?? this.bestStreak,
      practisedToday: practisedToday ?? this.practisedToday,
      missedYesterday: missedYesterday ?? this.missedYesterday,
      lastSevenDays: lastSevenDays ?? this.lastSevenDays,
    );
  }
}
