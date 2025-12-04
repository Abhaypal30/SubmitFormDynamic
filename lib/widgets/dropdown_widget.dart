import 'package:dynamicui/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/field_config.dart';

class DropdownWidget extends StatelessWidget {
  final FieldConfig field;

  const DropdownWidget({super.key, required this.field});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return DropdownButtonFormField(
      decoration: InputDecoration(
        labelText: field.yourlabel,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade400, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.blue, width: 1.5),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
      ),

      items: (field.dropDownValues ?? [])
          .map<DropdownMenuItem>((item) => DropdownMenuItem(
                value: item,
                child: Text(item.toString()),
              ))
          .toList(),

      onChanged:
          field.isEditable ? (v) => controller.updateField(field.fieldname, v) : null,

      validator: field.isRequired ? (v) => v == null ? "Required" : null : null,
    );
  }
}
