import 'field_target.dart';
import 'field_type.dart';

class ProgressGaugeFieldData {
  final FieldType fieldType;
  final num value;
  final FieldTarget fieldTarget;

  ProgressGaugeFieldData({
    required this.fieldType,
    required this.value,
    required this.fieldTarget,
  });
}

class ProgressGaugeData {
  final String title;
  List<ProgressGaugeFieldData> fields;

  ProgressGaugeData({
    required this.title,
    List<ProgressGaugeFieldData>? fields,
  }) : fields = fields ?? [];
}
