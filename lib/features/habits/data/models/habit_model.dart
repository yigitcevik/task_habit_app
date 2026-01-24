import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'habit_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 3)
class HabitModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final DateTime createdAt;

  @HiveField(3)
  final int streak;

  @HiveField(4)
  final int targetDays;

  @HiveField(5)
  final DateTime? lastCompletedDate;

  HabitModel({
    required this.id,
    required this.title,
    required this.createdAt,
    this.streak = 0,
    this.targetDays = 21,
    this.lastCompletedDate,
  });

  factory HabitModel.fromJson(Map<String, dynamic> json) =>
      _$HabitModelFromJson(json);
  Map<String, dynamic> toJson() => _$HabitModelToJson(this);

  bool get isCompletedToday {
    if (lastCompletedDate == null) return false;
    final now = DateTime.now();
    return lastCompletedDate!.year == now.year &&
        lastCompletedDate!.month == now.month &&
        lastCompletedDate!.day == now.day;
  }

  bool get isStreakExpired {
    if (lastCompletedDate == null) return false;

    final now = DateTime.now();
    final todayAtMidnight = DateTime(now.year, now.month, now.day);
    final lastCompletionAtMidnight = DateTime(lastCompletedDate!.year,
        lastCompletedDate!.month, lastCompletedDate!.day);

    return todayAtMidnight.difference(lastCompletionAtMidnight).inDays > 1;
  }

  HabitModel copyWith({
    String? id,
    String? title,
    DateTime? createdAt,
    int? streak,
    int? targetDays,
    DateTime? lastCompletedDate,
    bool setDateToNull = false,
  }) {
    return HabitModel(
      id: id ?? this.id,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      streak: streak ?? this.streak,
      targetDays: targetDays ?? this.targetDays,
      lastCompletedDate:
          setDateToNull ? null : (lastCompletedDate ?? this.lastCompletedDate),
    );
  }
}
