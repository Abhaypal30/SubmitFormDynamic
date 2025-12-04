import 'child_table_config.dart';
import 'field_config.dart';

class FormConfig {
  List<FieldConfig> fields;
  List<ChildTableConfig> childTables;

  FormConfig({required this.fields, required this.childTables});

  factory FormConfig.fromJson(Map<String, dynamic> json) {
    return FormConfig(
      fields: (json["fields"] as List)
          .map((e) => FieldConfig.fromJson(e))
          .toList(),
      childTables: json["child"] != null
          ? (json["child"] as List)
              .map((e) => ChildTableConfig.fromJson(e))
              .toList()
          : [],
    );
  }
}
