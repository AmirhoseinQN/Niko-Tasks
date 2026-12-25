import 'package:flutter/material.dart';
import 'package:niko_tasks/models/goal_progress_card_theme.dart';
import 'package:niko_tasks/models/models.dart';
import 'package:niko_tasks/utils/validators.dart';

class GoalRepository {
  final List<Goal> goals;
  final List<FieldType> fieldTypes;
  final List<GoalHistoryEntry> goalHistoryEntries;
  final List<Item> items;

  GoalRepository({
    List<Goal>? goals,
    List<FieldType>? fieldTypes,
    List<GoalHistoryEntry>? goalHistoryEntries,
    List<Item>? items,
  })  : goals = goals ?? [],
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
  ) {
    List<ProgressGaugeFieldData> fieldsData = [];

    final Goal? goal = searchGoalById(goalId);

    if (goal == null) {
      return null;
    }

    for (String fieldId in goal.fieldIds) {
      final FieldTarget? fieldTarget = goal.fieldTargets
          .where((fieldTarget) => fieldTarget.fieldId == fieldId)
          .firstOrNull;
      if (fieldTarget == null) {
        return null;
      }

      final FieldType? fieldType = searchFieldTypeById(fieldId);
      if (fieldType == null) {
        return null;
      }

      dynamic value = 0.0;
      for (String entryId in goal.history) {
        GoalHistoryEntry? entry = searchGoalHistoryEntryById(entryId);
        if (entry == null) {
          continue;
        }
        dynamic entryValue = entry.fieldValueMap[fieldId];
        if (entryValue == null) {
          continue;
        }

        if (value != null) {
          value += entryValue;
        }
      }

      fieldsData.add(
        ProgressGaugeFieldData(
          fieldType: fieldType,
          value: value,
          fieldTarget: fieldTarget,
        ),
      );
    }

    return ProgressGaugeData(
      title: goal.title,
      fields: fieldsData,
    );
  }

  bool addGoal(Goal goal) {
    if (searchGoalById(goal.id) != null) {
      debugPrint('Goal already exists: ${goal.id}');
      return false;
    }
    goals.add(goal);
    return true;
  }

  bool addGoalHistoryEntry(GoalHistoryEntry entry, String goalId) {
    final goal = searchGoalById(goalId);
    if (goal == null) {
      debugPrint('Goal not found: $goalId');
      return false;
    }

    final converted = <String, dynamic>{};

    for (final MapEntry(:key, :value) in entry.fieldValueMap.entries) {
      final fieldType = searchFieldTypeById(key);
      if (fieldType == null) {
        debugPrint('Unknown fieldId: $key');
        return false;
      }

      try {
        converted[key] = convertValueType(value, fieldType.dataType);
      } on ArgumentError catch (e) {
        debugPrint('Incompatible datatype for fieldId $key: ${e.message}');
        return false;
      }
    }

    entry.fieldValueMap.addAll(converted);
    goalHistoryEntries.add(entry);
    goal.addGHEId(entry.id);
    return true;
  }

  bool addFieldType(FieldType fieldType) {
    if (!checkDisplayType(fieldType.dataType, fieldType.displayType)) {
      debugPrint('Incompatible types for ${fieldType.id}: '
          '${fieldType.dataType} with ${fieldType.displayType}');
      return false;
    }
    if (searchFieldTypeById(fieldType.id) != null) {
      debugPrint('Field type already exists: ${fieldType.id}');
      return false;
    }
    fieldTypes.add(fieldType);
    return true;
  }

  bool addFieldTarget(String goalId, FieldTarget fieldTarget) {
    final Goal? goal = searchGoalById(goalId);
    if (goal == null) {
      debugPrint('Could not find a goal with id: $goalId');
      return false;
    }

    final exists = goal.fieldTargets
        .any((target) => target.fieldId == fieldTarget.fieldId);
    if (exists) {
      debugPrint(
          'There already exists a fieldTarget with the fieldId: ${fieldTarget.fieldId}');
      return false;
    }

    final FieldType? fieldType = searchFieldTypeById(fieldTarget.fieldId);
    if (fieldType == null) {
      debugPrint('No fields exists with id:${fieldTarget.fieldId}');
      return false;
    }
    try {
      fieldTarget.value =
          convertValueType(fieldTarget.value, fieldType.dataType);
    } on ArgumentError catch (e) {
      debugPrint(
          'Incompatible value for fieldId ${fieldTarget.fieldId}: ${e.message}');
      return false;
    }
    goal.fieldTargets.add(fieldTarget);
    return true;
  }
}

// NOTE: The demo data inside initiate() is entirely AI-generated.
// It exists only for demonstration purposes and is not permanent.
// TODO: Replace it with real data.

FieldWidgetTheme _field(String icon, Color start, Color end, Color title) {
  return FieldWidgetTheme(
    icon: icon,
    iconColor: start,
    title: title,
    value: const Color(0xFFFFFFFF),
    target: const Color(0xB3FFFFFF),
    gradients: [start, end],
  );
}

GoalRepository initiate() {
  List<Goal> goals = [];
  List<FieldType> fieldTypes = [];
  List<GoalHistoryEntry> goalHistoryEntries = [];
  List<Item> items = [];

  // Goal 1: Fitness
  fieldTypes.add(FieldType(
      id: '0',
      name: 'Calories',
      dataType: DataType.int,
      displayType: DisplayType.progressGauge));
  fieldTypes.add(FieldType(
      id: '1',
      name: 'Protein',
      dataType: DataType.int,
      displayType: DisplayType.progressGauge));
  fieldTypes.add(FieldType(
      id: '2',
      name: 'Fiber',
      dataType: DataType.int,
      displayType: DisplayType.progressGauge));

  // Goal 2: Daily Wellness
  fieldTypes.add(FieldType(
      id: '3',
      name: 'Water',
      dataType: DataType.int,
      displayType: DisplayType.progressGauge));
  fieldTypes.add(FieldType(
      id: '4',
      name: 'Sleep',
      dataType: DataType.double,
      displayType: DisplayType.progressGauge));
  fieldTypes.add(FieldType(
      id: '5',
      name: 'Steps',
      dataType: DataType.int,
      displayType: DisplayType.progressGauge));

  items.add(Item(id: '0', name: 'Food', fieldIds: ['0', '1', '2']));
  items.add(Item(id: '1', name: 'Wellness Tracker', fieldIds: ['3', '4', '5']));

  // Goal 1: Fitness Goal Theme
  goals.add(Goal(
    id: '0',
    title: 'My Fitness Goal',
    createdAt: DateTime.now(),
    startsAt: DateTime.now(),
    fieldIds: ['0', '1', '2'],
    itemIds: ['0'],
    fieldTargets: [
      FieldTarget(fieldId: '0', value: 2500),
      FieldTarget(fieldId: '1', value: 150, unit: 'g'),
      FieldTarget(fieldId: '2', value: 35, unit: 'g'),
    ],
    progressCardTheme: GoalProgressCardTheme(
      mainIcon: 'fitness.svg',
      mainIconColor: const Color(0xFF4CAF50),
      cardGradientStart: const Color(0x404CAF50),
      cardGradientEnd: const Color(0x1A2196F3),
      fieldsTheme: {
        '0': _field('calory.svg', const Color(0xFFFFE57F),
            const Color(0xFFFFA000), const Color(0xFFFFECB3)),
        '1': _field('protein.svg', const Color(0xFF26E0C8),
            const Color(0xFF3D7BFF), const Color(0xFFB2EBF2)),
        '2': _field('fiber.svg', const Color(0xFFD4E157),
            const Color(0xFF2EAD5B), const Color(0xFFDCEDC8)),
      },
    ),
  ));

  // Goal 2: Daily Wellness Theme
  goals.add(Goal(
    id: '1',
    title: 'Daily Wellness',
    createdAt: DateTime.now(),
    startsAt: DateTime.now(),
    fieldIds: ['3', '4', '5'],
    itemIds: ['1'],
    fieldTargets: [
      FieldTarget(fieldId: '3', value: 2500, unit: 'ml'),
      FieldTarget(fieldId: '4', value: 8, unit: 'h'),
      FieldTarget(fieldId: '5', value: 10000, unit: 'steps'),
    ],
    progressCardTheme: GoalProgressCardTheme(
      mainIcon: 'wellness.svg',
      mainIconColor: const Color(0xFF00E5FF),
      cardGradientStart: const Color(0x507B1FA2),
      cardGradientEnd: const Color(0x3000E5FF),
      title: const Color(0xFFE0F7FA),
      fieldsTheme: {
        '3': _field('water.svg', const Color(0xFF4DE1FF),
            const Color(0xFF3D5AFE), const Color(0xFFB3E5FC)),
        '4': _field('sleep.svg', const Color(0xFFE59BFF),
            const Color(0xFF5B5CF0), const Color(0xFFD1C4E9)),
        '5': _field('steps.svg', const Color(0xFFA5F26B),
            const Color(0xFF00B8A9), const Color(0xFFC8F7E3)),
      },
    ),
  ));

  GoalRepository goalRepository = GoalRepository(
    goals: goals,
    fieldTypes: fieldTypes,
    goalHistoryEntries: goalHistoryEntries,
    items: items,
  );

  goalRepository.addGoalHistoryEntry(
    GoalHistoryEntry(
      id: '0',
      createdAt: DateTime.now(),
      fieldValueMap: {
        '0': 3165,
        '1': 150,
        '2': 20,
      },
      itemId: '0',
    ),
    '0',
  );

  goalRepository.addGoalHistoryEntry(
    GoalHistoryEntry(
      id: '1',
      createdAt: DateTime.now(),
      fieldValueMap: {
        '3': 1800,
        '4': 7.5,
        '5': 6500,
      },
      itemId: '1',
    ),
    '1',
  );

  return goalRepository;
}