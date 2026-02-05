import 'package:get/get.dart';

import '../controllers/qaza_controller.dart';

class QazaBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(QazaController());
  }
}
