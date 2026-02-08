import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:qaza_log/app/modules/profile/views/profile_view.dart';
import '../../../controllers/navigation_controller_controller.dart';
import '../../daily/views/daily_view.dart';
import '../../home/views/home_view.dart';
import '../../qaza/views/qaza_view.dart';

class LauncherController extends GetxController {
  //TODO: Implement LauncherController

  late PageController pageController;
  final NavigationController navController = Get.put(NavigationController());

  Box user_box = Hive.box('user_details');
  late bool isLoggedIn = user_box.get('isLoggedIn');


  final List<Widget> screens = const [
    const HomeView(),
    const DailyView(),
    const QazaView(),
    const ProfileView(),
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
  
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    pageController.dispose();
  }

}
