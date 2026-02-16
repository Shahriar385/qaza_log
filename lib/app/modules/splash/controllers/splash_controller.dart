import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  //TODO: Implement SplashController

  Box user_box = Hive.box('user_details');
  late bool isLoggedIn;
  late bool isGetStarted;

  @override
  void onInit()  {
    super.onInit();

    isGetStarted =  user_box.get('getStarted', defaultValue: false);
    isLoggedIn =  user_box.get('isLoggedIn', defaultValue: false);
    _startSplash();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  // Splash duration + navigation logic
  Future<void> _startSplash() async {
    await Future.delayed(const Duration(seconds: 2));


    if (!isGetStarted && !isLoggedIn) {
      Get.offAllNamed(Routes.AUTH);
    }
    else if (isLoggedIn || isGetStarted) {
      Get.offAllNamed(Routes.LAUNCHER);
    }

  }

}
