import 'package:flutter/foundation.dart';
import '../data/fake_streak_repository.dart';
import '../models/streak_day.dart';

class StreakController extends ChangeNotifier {
  final FakeStreakRepository _repository;
  StreakSummary _summary;

  StreakController(this._repository)
      : _summary = _repository.getInitialSampleStreak();

  StreakSummary get summary => _summary;

  void markPractisedToday() {
    // Streak increases once per day
    if (_summary.practisedToday) return;

    // Reset streak if a day was missed, then count today as 1
    final nextCurrent = _summary.missedYesterday ? 1 : _summary.currentStreak + 1;
    final nextBest =
        nextCurrent > _summary.bestStreak ? nextCurrent : _summary.bestStreak;

    final updatedDays = List<StreakDay>.from(_summary.lastSevenDays);
    if (updatedDays.isNotEmpty) {
      final lastIndex = updatedDays.length - 1;
      updatedDays[lastIndex] = updatedDays[lastIndex].copyWith(completed: true);
    }

    _summary = _summary.copyWith(
      currentStreak: nextCurrent,
      bestStreak: nextBest,
      practisedToday: true,
      missedYesterday: false,
      lastSevenDays: updatedDays,
    );

    notifyListeners();
  }

  void loadSampleScenario({required bool missedYesterday}) {
    _summary = _repository.getInitialSampleStreak(
      simulateMissedDay: missedYesterday,
    );
    notifyListeners();
  }
}
