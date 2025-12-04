import 'package:dynamicui/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/child_table_config.dart';

class ChildFormDialog extends StatefulWidget {
  final ChildTableConfig child;

  const ChildFormDialog({super.key, required this.child});

  @override
  State<ChildFormDialog> createState() => _ChildFormDialogState();
}

class _ChildFormDialogState extends State<ChildFormDialog> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.child.childHeading,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {
            final map = <String, dynamic>{};

            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text("Add ${widget.child.childHeading}"),
                content: SingleChildScrollView(
  child: Column(
    children: widget.child.fields.map((f) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 14), // spacing between fields
        child: TextFormField(
          decoration: InputDecoration(
            labelText: f.yourlabel,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade400),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.blue, width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
          onChanged: (v) => map[f.fieldname] = v,
        ),
      );
    }).toList(),
  ),
),

                actions: [

                  
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: SizedBox(
                      width: double.infinity,
                      child: Container(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          "Cancel",
                          style: TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),

                 
                  ElevatedButton(
                    onPressed: () {
                      if (widget.child.childHeading == "EDUCATION DETAILS") {
                        controller.addEducationRow(map);
                      } else {
                        controller.addWorkRow(map);
                      }
                      Get.back();
                    },
                    child: const Text("Add"),
                  ),
                ],
              ),
            );
          },
          child: Text("Add ${widget.child.childHeading}"),
        )
      ],
    );
  }
}
