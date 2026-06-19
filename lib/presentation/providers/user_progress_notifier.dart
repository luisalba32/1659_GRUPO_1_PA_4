import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/user_progress.dart';
import 'package:hive/hive.dart';

final userProgressProvider =
    StateNotifierProvider<UserProgressNotifier, UserProgress>((ref) {
  // Load from Hive or initialize default
  final box = Hive.box('userProgress');
  final stored = box.get('progress');
  final progress = stored != null
      ? UserProgress.fromMap(Map<String, dynamic>.from(stored))
      : UserProgress(xp: 0, completedLessons: [], avatarId: null);
  return UserProgressNotifier(progress);
});

class UserProgressNotifier extends StateNotifier<UserProgress> {
  UserProgressNotifier(UserProgress state) : super(state);

  void addXp(int amount) {
    state = UserProgress(
        xp: state.xp + amount,
        completedLessons: state.completedLessons,
        avatarId: state.avatarId);
    _save();
  }

  void completeLesson(String lessonId) {
    if (!state.completedLessons.contains(lessonId)) {
      final updated = List<String>.from(state.completedLessons)..add(lessonId);
      state = UserProgress(
          xp: state.xp, completedLessons: updated, avatarId: state.avatarId);
      _save();
    }
  }

  void setAvatar(String avatarId) {
    state = UserProgress(
        xp: state.xp,
        completedLessons: state.completedLessons,
        avatarId: avatarId);
    _save();
  }

  void _save() {
    final box = Hive.box('userProgress');
    box.put('progress', state.toMap());
  }
}
