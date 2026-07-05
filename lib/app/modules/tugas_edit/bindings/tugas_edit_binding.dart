import 'package:get/get.dart';

import '../controllers/tugas_edit_controller.dart';

class TugasEditBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TugasEditController>(() => TugasEditController());
  }
}
