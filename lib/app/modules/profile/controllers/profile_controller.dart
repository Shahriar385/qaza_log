import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:qaza_log/app/modules/settings/controllers/settings_controller.dart';

class ProfileController extends GetxController {

  Box user_box = Hive.box('user_details');
  late bool isLoggedIn = user_box.get('isLoggedIn');

  SettingsController settingsController = Get.put(SettingsController());




  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
