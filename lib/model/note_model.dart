import 'package:hive/hive.dart';

part 'note_model.g.dart'; // This must match the filename exactly!

@HiveType(typeId: 0)
class Note extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String content;

  @HiveField(2)
  final DateTime date;

  @HiveField(3)
  bool isDeleted; // NEW

  Note({
    required this.title,
    required this.content,
    required this.date,
    this.isDeleted = false,
  });
}
