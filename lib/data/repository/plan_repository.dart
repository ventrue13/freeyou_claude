import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/model/budget_item.dart';
import '../../core/model/checklist_item.dart';
import '../../core/model/scenic_spot.dart';
import '../../core/model/weather_day.dart';
import '../mock/mock_plan_data.dart';

/// 景点推荐
final scenicSpotsProvider = Provider<List<ScenicSpot>>((ref) {
  return MockPlanData.scenicSpots;
});

/// 行前 CheckList（支持勾选）
class ChecklistNotifier extends StateNotifier<List<ChecklistItem>> {
  ChecklistNotifier(super.initial);

  void toggle(String id) {
    state = [
      for (final item in state)
        if (item.id == id) item.copyWith(checked: !item.checked) else item,
    ];
  }

  void addItems(List<ChecklistItem> items) {
    state = [...state, ...items];
  }

  int get checkedCount => state.where((i) => i.checked).length;
}

final checklistProvider =
    StateNotifierProvider<ChecklistNotifier, List<ChecklistItem>>((ref) {
  return ChecklistNotifier(MockPlanData.checklistItems);
});

/// 预算计划
final budgetPlanProvider = Provider<BudgetPlan>((ref) {
  return MockPlanData.budgetPlan;
});

/// 天气预报
final weatherForecastProvider = Provider<List<WeatherDay>>((ref) {
  return MockPlanData.weatherForecast;
});
