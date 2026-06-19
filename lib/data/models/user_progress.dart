import 'package:hive/hive.dart';

class UserProgress {
  int xp;
  List<String> completedLessons;
  String? avatarId;

  UserProgress(
      {required this.xp, required this.completedLessons, this.avatarId});

  // Convert to Map for Hive storage
  Map<String, dynamic> toMap() => {
        'xp': xp,
        'completedLessons': completedLessons,
        'avatarId': avatarId,
      };

  factory UserProgress.fromMap(Map<dynamic, dynamic> map) => UserProgress(
        xp: map['xp'] as int? ?? 0,
        completedLessons:
            (map['completedLessons'] as List<dynamic>?)?.cast<String>() ?? [],
        avatarId: map['avatarId'] as String?,
      );
}
