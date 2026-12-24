import 'package:flutter/foundation.dart';
import 'package:routine_app/features/stats/presentation/domain/stats_calculations.dart';
import 'package:routine_app/features/today/presentation/today_view_model.dart';

class StatsViewModel extends ChangeNotifier {
  StatsViewModel(this._todayVm) {
    _todayVm.addListener(_reload);
    _reload();
  }

  final TodayViewModel _todayVm;

  int _totalCheckIns = 0;
  int _completionPercent = 0;
  int _bestStreakDays = 0;
  List<DayActivity> _weekDays = const <DayActivity>[];
  int _weekDaysMax = 0;
  List<DayActivity> _heatmapDays = const <DayActivity>[];
  int _heatmapMax = 0;

  int get totalCheckIns => _totalCheckIns;
  bool get hasStats => _totalCheckIns > 0;
  int get completionPercent => _completionPercent;
  int get bestStreakDays => _bestStreakDays;
  List<DayActivity> get weekDays => _weekDays;
  int get weekDaysMax => _weekDaysMax;
  List<DayActivity> get heatmapDays => _heatmapDays;
  int get heatmapMax => _heatmapMax;

  @override
  void dispose() {
    _todayVm.removeListener(_reload);
    super.dispose();
  }

  void _reload() {
    final habits = _todayVm.habits;
    final countsByDate = _todayVm.completionCountsByDate;

    _totalCheckIns = _todayVm.totalCheckIns;
    _completionPercent = weeklyCompletionPercent(
      habits: habits,
      countsByDate: countsByDate,
      today: _todayVm.today,
    );
    _bestStreakDays = bestStreak(
      habits: habits,
      completedDateKeysFor: _todayVm.completedDateKeysFor,
      today: _todayVm.today,
    );
    _weekDays = lastSevenDays(
      today: _todayVm.today,
      countsByDate: countsByDate,
    );
    _weekDaysMax = maxDayCount(_weekDays);
    _heatmapDays = lastFiveWeeks(
      today: _todayVm.today,
      countsByDate: countsByDate,
    );
    _heatmapMax = maxDayCount(_heatmapDays);

    notifyListeners();
  }
}