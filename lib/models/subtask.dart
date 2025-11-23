import 'package:hive/hive.dart';

part 'subtask.g.dart';

@HiveType(typeId: 1)
enum SubtaskStatus {
  @HiveField(0)
  incomplete,
  @HiveField(1)
  complete,
}

@HiveType(typeId: 0)
class Subtask extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  SubtaskStatus status;

  Subtask({
    required this.title,
    this.status = SubtaskStatus.incomplete,
  });
}