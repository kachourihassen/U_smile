import 'package:get/get.dart';
import 'package:usmile/bloc/systemVariables/system_variable_repo.dart';
import 'package:usmile/models/system_variable.dart';

class SystemVariableController extends GetxController {
  final SystemVariableService _systemVariableService = SystemVariableService();
  var systemVariable = SystemVariable().obs;
  var isLoading = false.obs;

  Future<void> fetchSystemVariable() async {
    try {
      isLoading.value = true;
      final SystemVariable data =
          await _systemVariableService.fetchSystemVariable();
      systemVariable.value = data;
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
