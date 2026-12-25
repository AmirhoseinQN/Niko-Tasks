import 'enums.dart';

class FieldType {
  final String id;
  final String name;
  final DataType dataType;
  final DisplayType displayType;

  FieldType({
    required this.id,
    required this.name,
    required this.dataType,
    required this.displayType,
  });
}
