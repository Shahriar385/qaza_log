import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

enum ExitDirection { left, right }

class DailyController extends GetxController with GetSingleTickerProviderStateMixin{
  //TODO: Implement DailyController

  late  AnimationController controller;
  late  Animation<Offset> slideAnimation;
  late  Animation<double> opacityAnimation;
  late  Animation<double> rotationAnimation;

  late ScrollController scrollController;
  late GlobalKey historySectionKey;

  RxInt dailyPrayerCompleted = 0.obs;

  RxBool allLogComplete = false.obs;

  // This list will be added inside previousPrayerDetailsMap
  List<dynamic> dailyPrayers = [];

  Box box = Hive.box('daily_box');

  // This is the final list for one day
  List previousPrayerDetailsList = [];

  // Map will be added inside previousPrayerDetailsList
  late Map previousPrayerDetailsMap = {
    "date": formattedDate(DateTime.now()),
    "completedPrayers": "${dailyPrayerCompleted}/5",
    "completedPrayersList": dailyPrayers
  };

  @override
  void onInit() {
    super.onInit();

    scrollController = ScrollController();
    historySectionKey = GlobalKey();

    previousPrayerDetailsList = box.get("previousPrayerDetailsList", defaultValue: []);

    dailyPrayerCompleted.value = box.get("dailyPrayerCompleted", defaultValue: 0);
    allLogComplete.value = box.get("allLogComplete", defaultValue: false);
    dailyPrayers = box.get("dailyPrayersList", defaultValue: []);

    afterLoggingDailyPrayers();


    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200), // fast exit
    );

    _configureAnimations(ExitDirection.right);
  }




  void _configureAnimations(ExitDirection direction) {
    final double dx = direction == ExitDirection.right ? 1.3 : -1.3;
    final double rot = direction == ExitDirection.right ? 0.13 : -0.13;

    slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(dx, 0),
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeIn,
    ));

    opacityAnimation = Tween<double>(
      begin: 1,
      end: 0,
    ).animate(controller);

    rotationAnimation = Tween<double>(
      begin: 0,
      end: rot,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeOut,
    ));
  }


  /// LEFT button
  void markMiss() {
    if (controller.isAnimating) return;
    controller.reset();
    _configureAnimations(ExitDirection.left);
    controller.forward();
  }

  /// RIGHT button
  void markDone() {
    if (controller.isAnimating) return;
    controller.reset();
    _configureAnimations(ExitDirection.right);
    controller.forward();
  }


  void afterLoggingDailyPrayers(){
    if(allLogComplete.value){
      box.put("dailyPrayerCompleted", 0);
      dailyPrayerCompleted.value = 0;
    }
  }


  void reLog() {
    box.clear();
    dailyPrayerCompleted.value = 0;
    allLogComplete.value = false;
    dailyPrayers.clear();
  }


  String formattedDate(DateTime date){
    final dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

    String day = dayNames[date.weekday - 1]; // weekday is 1-7
    String month = monthNames[date.month - 1]; // month is 1-12

    return '$day, $month ${date.day}';
  }


  @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    super.dispose();
  }
}
