import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../controllers/navigation_controller_controller.dart';
import '../../daily/views/daily_view.dart';
import '../../home/views/home_view.dart';
import '../../qaza/views/qaza_view.dart';
import '../../settings/views/settings_view.dart';

class LauncherController extends GetxController {
  //TODO: Implement LauncherController

  late PageController pageController;
  final NavigationController navController = Get.put(NavigationController());


  final List<Widget> screens = const [
    const HomeView(),
    const DailyView(),
    const QazaView(),
    const SettingsView(),
  ];

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: 0);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

}
