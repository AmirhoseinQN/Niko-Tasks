enum DisplayType{
  progressGauge,
  valueLog,
  binaryStatus,
  milestone,
}

enum DataType{
  int,
  double,
  string,

}

class FieldTarget{
  final String fieldId;
  final dynamic value;
  final String? unit;

  FieldTarget({
    required this.fieldId,
    required this.value,
    this.unit,
  });
}

class Item{
  final String id;
  final String name;
  List<String> fieldIds;
  Item({
    required this.id,
    required this.name,
    List<String>? fieldIds,
  }) : fieldIds = fieldIds ?? [];
}

class FieldType{
  final String id;
  final String name;
  final DataType dataType;
  final DisplayType displayType;

  FieldType({
    required this.id,
    required this.name,
    required this.dataType,
    required this.displayType
  });
}

class GoalHistoryEntry{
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
    this.itemId
  });
}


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

  Goal({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.startsAt,
    this.endsAt,
    List<String>? fieldIds,
    List<String>? history,
    List<String>? itemIds,
    List<FieldTarget>? fieldTargets,
  }) : fieldIds = fieldIds ?? [] ,
        history = history ?? [],
        itemIds = itemIds ?? [],
        fieldTargets = fieldTargets ?? [];

  void addGHEId(String entryId){
    history.add(entryId);
  }

}



class ProgressGaugeFieldData{
  final FieldType fieldType;
  final dynamic value;
  final FieldTarget fieldTarget;
  final String? iconAddress;

  ProgressGaugeFieldData({
    required this.fieldType,
    required this.value,
    required this.fieldTarget,
    this.iconAddress
  });
}

class ProgressGaugeData{
  final String title;
  final String? titleIconAddress;
  List<ProgressGaugeFieldData> fields;

  ProgressGaugeData({
    required this.title,
    this.titleIconAddress,
    List<ProgressGaugeFieldData>? fields
  }) : fields = fields ?? [];

}

