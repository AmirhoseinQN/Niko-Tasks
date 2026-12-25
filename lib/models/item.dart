class Item {
  final String id;
  final String name;
  List<String> fieldIds;

  Item({
    required this.id,
    required this.name,
    List<String>? fieldIds,
  }) : fieldIds = fieldIds ?? [];
}
