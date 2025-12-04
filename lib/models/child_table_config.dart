import 'field_config.dart';

class ChildTableConfig {
  String childHeading;
  List<FieldConfig> fields;

  ChildTableConfig({
    required this.childHeading,
    required this.fields,
  });

  factory ChildTableConfig.fromJson(Map<String, dynamic> json) {
    return ChildTableConfig(
      childHeading: json["childHeading"],
      fields: (json["fields"] as List)
          .map((e) => FieldConfig.fromJson(e))
          .toList(),
    );
  }
}
