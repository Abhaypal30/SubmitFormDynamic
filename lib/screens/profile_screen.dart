import 'package:dynamicui/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../widgets/child_form_dialog.dart';
import '../widgets/dropdown_widget.dart';
import '../widgets/section_widget.dart';
import '../widgets/text_field_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Form"),
        centerTitle: true,
        elevation: 0,
      ),

      body: Obx(() {
        final form = controller.formConfig.value;
        if (form == null) return const Center(child: CircularProgressIndicator());

        // Group fields by section
        final grouped = <String, List<dynamic>>{};
        for (var field in form.fields) {
          grouped.putIfAbsent(field.sectionHeader ?? "OTHER", () => []);
          grouped[field.sectionHeader]!.add(field);
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              //  Transparent Section Cards
              ...grouped.entries.map((section) => Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.transparent, // transparent background
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.grey.shade400, // subtle border
                          width: 1,
                        ),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionWidget(title: section.key),
                          const SizedBox(height: 14),

                          ...section.value.map((field) => Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: field.controlname == "text"
                                    ? TextFieldWidget(field: field)
                                    : field.controlname == "dropdown"
                                        ? DropdownWidget(field: field)
                                        : const SizedBox.shrink(),
                              )),
                        ],
                      ),
                    ),
                  )),

              const SizedBox(height: 10),

              // Transparent Child Table Cards
              ...form.childTables.map((child) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1,
                        ),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: ChildFormDialog(child: child),
                    ),
                  )),

              const SizedBox(height: 20),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: controller.submitData,
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Submit",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        );
      }),
    );
  }
}
