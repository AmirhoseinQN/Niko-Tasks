import '../models/models.dart';

dynamic convertValueType(dynamic value, DataType dataType) {
  switch (dataType) {
    case DataType.int:
      if (value is int) return value;
      if (value is num && value.isFinite) return value.toInt();
      if (value is String) {
        final parsed = int.tryParse(value.trim());
        if (parsed != null) return parsed;
      }

    case DataType.double:
      if (value is double) return value;
      if (value is num && value.isFinite) return value.toDouble();
      if (value is String) {
        final parsed = double.tryParse(value.trim());
        if (parsed != null) return parsed;
      }

    case DataType.string:
      if (value is String) return value;
      if (value is num || value is bool) return value.toString();
  }
  throw ArgumentError('Value $value cannot be converted to $dataType');
}

bool checkDisplayType(DataType dataType, DisplayType displayType){
  switch(displayType){
    case DisplayType.progressGauge:
      return dataType == DataType.double || dataType == DataType.int;
    case DisplayType.valueLog:
    // TODO: Handle this case.
      throw UnimplementedError();
    case DisplayType.binaryStatus:
    // TODO: Handle this case.
      throw UnimplementedError();
    case DisplayType.milestone:
    // TODO: Handle this case.
      throw UnimplementedError();
  }
}