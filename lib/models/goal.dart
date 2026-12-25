import 'package:niko_tasks/models/goal_progress_card_theme.dart';

import 'field_target.dart';

class Goal {
  final String id;
  String title;
  DateTime createdAt;
  DateTime startsAt;
  DateTime? endsAt;
  List<String> fieldIds;
  List<String> history;
  List<String> itemIds;
  List<FieldTarget> fieldTargets;
  GoalProgressCardTheme progressCardTheme;

  Goal({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.startsAt,
    this.endsAt,
    GoalProgressCardTheme? progressCardTheme,
    List<String>? fieldIds,
    List<String>? history,
    List<String>? itemIds,
    List<FieldTarget>? fieldTargets,
  })  : fieldIds = fieldIds ?? [],
        history = history ?? [],
        itemIds = itemIds ?? [],
        fieldTargets = fieldTargets ?? [],
        progressCardTheme = progressCardTheme ?? GoalProgressCardTheme();

  void addGHEId(String entryId) {
    history.add(entryId);
  }
}
