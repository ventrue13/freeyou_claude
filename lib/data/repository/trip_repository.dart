import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/model/activity.dart';
import '../../core/model/chat_message.dart';
import '../../core/model/memory.dart';
import '../../core/model/task.dart';
import '../../core/model/trip.dart';
import '../mock/mock_data.dart';

/// 行程仓库（mock 实现）
class TripRepository {
  Trip getActiveTrip() => MockData.tokyoTrip;
  List<TripTask> getTasks() => MockData.tasks;
  Memory? getMemory() => MockData.tokyoMemory;
}

final tripRepositoryProvider = Provider<TripRepository>((ref) {
  return TripRepository();
});

/// 当前活跃行程
final activeTripProvider = Provider<Trip>((ref) {
  return ref.watch(tripRepositoryProvider).getActiveTrip();
});

/// 今日待办（StateNotifier 支持勾选切换）
class TasksNotifier extends StateNotifier<List<TripTask>> {
  TasksNotifier(super.initial);

  void toggle(String id) {
    state = [
      for (final t in state)
        if (t.id == id) t.copyWith(done: !t.done) else t,
    ];
  }
}

final tasksProvider = StateNotifierProvider<TasksNotifier, List<TripTask>>((ref) {
  return TasksNotifier(ref.watch(tripRepositoryProvider).getTasks());
});

/// 旅行回忆
final memoryProvider = Provider<Memory?>((ref) {
  return ref.watch(tripRepositoryProvider).getMemory();
});

/// 今日活动状态切换
class ActivityNotifier extends StateNotifier<List<Activity>> {
  ActivityNotifier(List<Activity> initial) : super(initial);

  void toggleStatus(String id) {
    state = [
      for (final a in state)
        if (a.id == id)
          a.copyWith(
            status: a.status == ActivityStatus.done
                ? ActivityStatus.upcoming
                : a.status == ActivityStatus.ongoing
                    ? ActivityStatus.done
                    : ActivityStatus.ongoing,
          )
        else
          a,
    ];
  }
}

final todayActivitiesProvider =
    StateNotifierProvider<ActivityNotifier, List<Activity>>((ref) {
  final trip = ref.watch(activeTripProvider);
  final activities = trip.days.isEmpty ? <Activity>[] : trip.days.first.activities;
  return ActivityNotifier(activities);
});

/// AI 聊天消息列表
class ChatNotifier extends StateNotifier<List<ChatMessage>> {
  ChatNotifier() : super(MockData.initialChatMessages);

  void addUserMessage(String text) {
    state = [
      ...state,
      ChatMessage(
        id: 'u-${DateTime.now().millisecondsSinceEpoch}',
        sender: ChatSender.user,
        text: text,
        createdAt: DateTime.now(),
      ),
    ];
    // 模拟AI回复
    Future.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      state = [
        ...state,
        ChatMessage(
          id: 'a-${DateTime.now().millisecondsSinceEpoch}',
          sender: ChatSender.ai,
          text: '我已收到你的问题，正在为你查找最合适的推荐～',
          createdAt: DateTime.now(),
        ),
      ];
    });
  }
}

final chatProvider = StateNotifierProvider<ChatNotifier, List<ChatMessage>>((ref) {
  return ChatNotifier();
});
