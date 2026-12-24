import 'package:niko_tasks/models/goal.dart';


class GoalRepository{
  final List <Goal> goals;
  final List<FieldType> fieldTypes;
  final List<GoalHistoryEntry> goalHistoryEntries;
  final List<Item> items;

  GoalRepository({
  List <Goal>? goals,
  List<FieldType>? fieldTypes,
  List<GoalHistoryEntry>? goalHistoryEntries,
  List<Item>? items,
  }) : goals = goals ?? [],
    fieldTypes = fieldTypes ?? [],
    goalHistoryEntries = goalHistoryEntries ?? [],
    items = items ?? [];

  Goal? searchGoalById(String id) =>
      goals.where((goal) => goal.id == id).firstOrNull;

  FieldType? searchFieldTypeById(String id) =>
      fieldTypes.where((fieldType) => fieldType.id == id).firstOrNull;

  GoalHistoryEntry? searchGoalHistoryEntryById(String id) =>
      goalHistoryEntries.where((entry) => entry.id == id).firstOrNull;

  Item? searchItemById(String id) =>
      items.where((item) => item.id == id).firstOrNull;

  ProgressGaugeData? getPGD(
      String goalId,
      DateTime? start,
      DateTime? end,
      String? titleIcon,
      Map<String, String> fieldIcons,
      ){

    List<ProgressGaugeFieldData> fieldsData = [];

    final Goal? goal = searchGoalById(goalId);

    if (goal == null){
      return null;
    }

    for (String fieldId in goal.fieldIds){

      final FieldTarget? fieldTarget = goal.fieldTargets.where((fieldTarget) => fieldTarget.fieldId == fieldId).firstOrNull;
      if (fieldTarget == null){
        return null;
      }

      final FieldType? fieldType = searchFieldTypeById(fieldId);
      if (fieldType == null){
        return null;
      }

      dynamic value = 0.0;
      for (String entryId in goal.history){
        GoalHistoryEntry? entry = searchGoalHistoryEntryById(entryId);
        if (entry == null){
          continue;
        }
        dynamic entryValue = entry.fieldValueMap[fieldId];
        if (entryValue == null){
          continue;
        }

        if (value != null){
          value += entryValue;
        }
      }

      fieldsData.add(
        ProgressGaugeFieldData(
          fieldType: fieldType,
          value: value,
          fieldTarget: fieldTarget,
          iconAddress: fieldIcons[fieldId]
        )
      );

    }

    return ProgressGaugeData(
        title: goal.title,
        titleIconAddress: titleIcon,
        fields: fieldsData
    );
  }

  void addGoal(Goal goal){
    goals.add(goal);
  }

  void addGoalHistoryEntry(GoalHistoryEntry entry, String goalId){
    goalHistoryEntries.add(entry);
    searchGoalById(goalId)!.addGHEId(entry.id);
  }

}



// main

List <Goal> goals = [];
List<FieldType> fieldTypes = [];
List<GoalHistoryEntry> goalHistoryEntries = [];
List<Item> items = [];

GoalRepository initiate(){
  fieldTypes.add(FieldType(id: '0', name: 'Calories', dataType: DataType.double, displayType: DisplayType.progressGauge));
  fieldTypes.add(FieldType(id: '1', name: 'Protein', dataType: DataType.double, displayType: DisplayType.progressGauge));
  fieldTypes.add(FieldType(id: '2', name: 'Fiber', dataType: DataType.double, displayType: DisplayType.progressGauge));

  items.add(Item(id: '0', name: 'Food', fieldIds: ['0', '1', '2']));

  goals.add(Goal(
    id: '0',
    title: 'My Fitness Goal',
    createdAt: DateTime.now(),
    startsAt: DateTime.now(),
    fieldIds: ['0', '1', '2'],
    itemIds: ['0'],
    fieldTargets: [
      FieldTarget(fieldId: '0', value: 2500.0),
      FieldTarget(fieldId: '1', value: 150.0, unit: 'g'),
      FieldTarget(fieldId: '2', value: 20.0, unit: 'g'),
    ]
  ));

  GoalRepository goalRepository = GoalRepository(
    goals:  goals,
    fieldTypes: fieldTypes,
    goalHistoryEntries: goalHistoryEntries,
    items: items
  );

  goalRepository.addGoalHistoryEntry(GoalHistoryEntry(id: '0', createdAt: DateTime.now(), fieldValueMap: {
      '0' : 3165.00,
      '1' : 150.00,
      '2' : 35.00
    }, itemId: '0'), '0');

  return goalRepository;
}

final GoalRepository rep = initiate();