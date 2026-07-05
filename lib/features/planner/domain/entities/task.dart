import 'package:isar/isar.dart';

part 'task.g.dart';

@collection
class Task {
  Id isarId = Isar.autoIncrement;

  final String id;
  final String title;
  final String? description;
  final bool isCompleted;
  final DateTime date;
  final String? time;

  Task({
    required this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
    required this.date,
    this.time,
  });

  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? date,
    String? time,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      date: date ?? this.date,
      time: time ?? this.time,
    );
  }
}
