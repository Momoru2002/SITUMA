import 'package:get/get.dart';

import '../controllers/tugas_form_controller.dart';

class TugasFormBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TugasFormController>(() => TugasFormController());
  }
}
