class FieldConfig {
  String fieldname;
  String yourlabel;
  String controlname;
  bool isRequired;
  bool isEditable;
  String? sectionHeader;
  dynamic dropDownValues;
  String referenceTable;
  String referenceColumn;
  String type;

  FieldConfig({
    required this.fieldname,
    required this.yourlabel,
    required this.controlname,
    required this.isRequired,
    required this.isEditable,
    this.sectionHeader,
    this.dropDownValues,
    required this.referenceTable,
    required this.referenceColumn,
    required this.type,
  });

  factory FieldConfig.fromJson(Map<String, dynamic> json) {
    return FieldConfig(
      fieldname: json["fieldname"],
      yourlabel: json["yourlabel"],
      controlname: json["controlname"],
      isRequired: json["isRequired"] ?? false,
      isEditable: json["isEditable"] ?? true,
      sectionHeader: json["sectionHeader"],
      dropDownValues: json["dropDownValues"],
      referenceTable: json["referenceTable"] ?? "",
      referenceColumn: json["referenceColumn"] ?? "",
      type: json["type"] ?? "string",
    );
  }
}
