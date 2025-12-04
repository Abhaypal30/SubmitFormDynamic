import 'package:get/get.dart';
import '../data/json_data.dart';
import '../models/form_config.dart';
import '../services/api_service.dart';

class ProfileController extends GetxController {
  Rx<FormConfig?> formConfig = Rx<FormConfig?>(null);

  // Form values
  RxMap<String, dynamic> formValues = <String, dynamic>{}.obs;

  // Child table values
  RxList<Map<String, dynamic>> educationList = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> workList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadForm();
  }

  void loadForm() {
    formConfig.value = FormConfig.fromJson(mockFormJson[0]);
  }

  void updateField(String field, dynamic value) {
    formValues[field] = value;
  }

  void addEducationRow(Map<String, dynamic> row) {
    educationList.add(row);
  }

  void addWorkRow(Map<String, dynamic> row) {
    workList.add(row);
  }

  void submitData() {
    final payload = {
      "fields": formValues,
      "education": educationList,
      "work": workList,
    };

    ApiService.submitForm(payload);

    Get.snackbar("Success", "Form submitted successfully!");
  }
}
