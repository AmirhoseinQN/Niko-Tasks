class GoalHistoryEntry {
  final String id;
  final DateTime createdAt;
  final String? note;
  final Map<String, dynamic> fieldValueMap;
  final String? itemId;

  GoalHistoryEntry({
    required this.id,
    required this.createdAt,
    this.note,
    required this.fieldValueMap,
    this.itemId,
  });
}
