class FieldTarget {
  final String fieldId;
  dynamic value;
  final String? unit;

  FieldTarget({
    required this.fieldId,
    required this.value,
    this.unit,
  });
}
