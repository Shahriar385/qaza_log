import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:qaza_log/app/modules/qaza/controllers/qaza_controller.dart';
import 'package:qaza_log/app/modules/qaza/models/qaza_namaz_hive_model.dart';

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
  Box user_details = Hive.box('user_details');
  // This is the final list for one day
  List previousPrayerDetailsList = [];


  // Map will be added inside previousPrayerDetailsList
  late Map previousPrayerDetailsMap = {
    "date": formattedDate(DateTime.now()),
    "completedPrayers": "${dailyPrayerCompleted}/5",
    "completedPrayersList": dailyPrayers
  };

  @override
  void onInit() async{
    super.onInit();


    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200), // fast exit
    );

    _configureAnimations(ExitDirection.right);

    scrollController = ScrollController();
    historySectionKey = GlobalKey();


    // Check and process new day (but only once per session)
    await _checkAndProcessNewDay();



    previousPrayerDetailsList = box.get("previousPrayerDetailsList", defaultValue: []);
    dailyPrayerCompleted.value = box.get("dailyPrayerCompleted", defaultValue: 0);
    allLogComplete.value = box.get("allLogComplete", defaultValue: false);
    dailyPrayers = box.get("dailyPrayersList", defaultValue: []);



  }



  Future<void> _checkAndProcessNewDay() async {

    final today = formattedDate(DateTime.now());
    final lastTime = box.get("last_time", defaultValue: "never");

    print("🔄 New day check:");
    print("  Today: $today");
    print("  Last time: $lastTime");

    // Only process if it's a new day AND we have data from yesterday
    if (today != lastTime && lastTime != "never") {
      await _processYesterdayData();
    }

  }



// Parse "Thu, Feb 19" format
  DateTime _parseFormattedDate(String formattedDate) {
    final monthMap = {
      'Jan': 1, 'Feb': 2, 'Mar': 3, 'Apr': 4, 'May': 5, 'Jun': 6,
      'Jul': 7, 'Aug': 8, 'Sep': 9, 'Oct': 10, 'Nov': 11, 'Dec': 12
    };

    try {
      List<String> parts = formattedDate.split(', ');
      String monthDay = parts[1]; // "Feb 19"
      List<String> monthDayParts = monthDay.split(' ');

      String monthStr = monthDayParts[0]; // "Feb"
      String dayStr = monthDayParts[1]; // "19"

      int month = monthMap[monthStr] ?? 1;
      int day = int.parse(dayStr);
      int year = DateTime.now().year; // Assuming current year

      return DateTime(year, month, day);
    } catch (e) {
      return DateTime.now();
    }
  }

  Future<void> _processYesterdayData() async {
    print("📅 Processing yesterday's data...");

    final now = formattedDate(DateTime.now());
    try{

      String nowFormatted = formattedDate(DateTime.now());
      String lastTime = box.get("last_time", defaultValue: "never");

      if (lastTime == "never") {
        Duration(days: 999); // Large duration for "never"
        return;
      }

      // Parse your formatted dates
      DateTime nowDate = _parseFormattedDate(nowFormatted);
      DateTime lastDate = _parseFormattedDate(lastTime);

      final difference = nowDate.difference(lastDate);

      print("Difference: ${difference.inDays.abs()}");

      if(difference.inDays.abs() == 1){
        print("Inside day difference 1");
        var dailyStreak = user_details.get("dailyStreak", defaultValue: 0);
        dailyStreak++;
        user_details.put("dailyStreak", dailyStreak);
        print("Daily Streak: $dailyStreak");
      }

      if(difference.inDays.abs() > 1) {
        user_details.put("dailyStreak", 0);
        // CHECK: If we already have entries for the gap period, skip
        List previousPrayerDetailsList = box.get("previousPrayerDetailsList", defaultValue: []);

        // Get the last recorded date
        String lastTime = box.get("last_time", defaultValue: "never");
        DateTime lastDate = _parseFormattedDate(lastTime);

        // Check if Feb 12 already exists in history
        bool gapAlreadyFilled = false;
        for(int i = 1; i < difference.inDays.abs(); i++) {
          String gapDate = formattedDate(lastDate.add(Duration(days: i)));
          bool exists = previousPrayerDetailsList.any((entry) =>
          entry is Map && entry["date"] == gapDate);

          if (exists) {
            gapAlreadyFilled = true;
            break;
          }
        }

        // If gap is already filled, skip
        if (gapAlreadyFilled) {
          print("Gap days already filled, skipping...");

          // Still need to update last_time and reset daily data
          await box.put("dailyPrayerCompleted", 0);
          await box.put("allLogComplete", false);
          await box.put("dailyPrayersList", []);
          await box.put("last_time", now);
          return;
        }

        // Only fill gap if not already filled
        final List newList = [];

        for(int i = 1; i < difference.inDays.abs(); i++) {
          Map previousMap = {
            "date": formattedDate(lastDate.add(Duration(days: i))),
            "completedPrayers": "0/5",
            "completedPrayersList": [0,0,0,0,0]
          };

          addQazaFromDailyPrayer([0,0,0,0,0]);
          newList.add(previousMap);
        }

        List<dynamic> updatedList = List.from(previousPrayerDetailsList);
        updatedList.addAll(newList);

        await box.put("previousPrayerDetailsList", updatedList);
        await box.put("dailyPrayerCompleted", 0);
        await box.put("allLogComplete", false);
        await box.put("dailyPrayersList", []);
        await box.put("last_time", now);
        return;
      }
    } catch (e){
      print("Difference: $e");
    }

    try {


      // Get yesterday's data
      final dailyPrayersList = box.get("dailyPrayersList", defaultValue: []);
      final List previousList = box.get("previousPrayerDetailsList", defaultValue: []);


      // Check if entry for yesterday already exists
      DateTime yesterday = DateTime.now().subtract(const Duration(days: 1));
      String yesterdayStr = formattedDate(yesterday);

      bool entryExists = false;
      for (var entry in previousList) {
        if (entry is Map && entry["date"] == yesterdayStr) {
          entryExists = true;
          box.put("allLogComplete", false);
          box.put("dailyPrayerCompleted", 0);
          box.put("dailyPrayersList", []);
          await box.put("last_time", now);
          addQazaFromDailyPrayer(entry["completedPrayersList"]);
          print("  Entry already exists for $yesterdayStr");
          break;
        }
      }

      if (entryExists) {
        return; // Don't create duplicate
      }

      if(dailyPrayersList.length < 5){
        for(int i = dailyPrayersList.length; i < 5; i++){
          dailyPrayersList.add(0);
        }

        addQazaFromDailyPrayer(dailyPrayersList);

        Map previousPrayerDetailsMap = {
          "date": formattedDate(DateTime.now().subtract(Duration(days: 1))),
          "completedPrayers": "${box.get("dailyPrayerCompleted")}/5",
          "completedPrayersList": dailyPrayersList
        };

        previousPrayerDetailsList.add(previousPrayerDetailsMap);

        await box.put("previousPrayerDetailsList", previousPrayerDetailsList);

        // Reset for new day
        await box.put("dailyPrayerCompleted", 0);
        await box.put("allLogComplete", false);
        await box.put("dailyPrayersList", []);

        // CRITICAL: Update last_time to current date
        await box.put("last_time", now);


      } else {

        List<dynamic> dailyPrayersList = box.get("dailyPrayersList", defaultValue: []);

        addQazaFromDailyPrayer(dailyPrayersList);

        await box.put("dailyPrayerCompleted", 0);
        await box.put("allLogComplete", false);
        await box.put("dailyPrayersList", []);

        // CRITICAL: Update last_time to current date
        await box.put("last_time", now);


      }



    } catch (e) {
      print("❌ Error processing yesterday's data: $e");
    }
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

    box.put("last_time", formattedDate(DateTime.now()));
  }

  /// RIGHT button
  void markDone() {
    if (controller.isAnimating) return;
    controller.reset();
    _configureAnimations(ExitDirection.right);
    controller.forward();

    box.put("last_time", formattedDate(DateTime.now()));
  }




  void reLog() {

    dailyPrayerCompleted.value = 0;
    print("DailyPrayerCompleted: ${dailyPrayerCompleted.value.toString()}");
    allLogComplete.value = false;
    dailyPrayers.clear();
    box.put("dailyPrayerCompleted", 0);
    box.put("allLogComplete", false);
    box.put("dailyPrayersList", []);

  }


  String formattedDate(DateTime date){
    final dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

    String day = dayNames[date.weekday - 1]; // weekday is 1-7
    String month = monthNames[date.month - 1]; // month is 1-12

    return '$day, $month ${date.day}';
  }


  Future<void> startingOfANewDay() async {

    final now = formattedDate(DateTime.now());

    if(now == box.get("last_time", defaultValue: "null")){
      return;
    }

    List<dynamic> dailyPrayersList = box.get("dailyPrayersList", defaultValue: []);
    List previousPrayerDetailsList = box.get("previousPrayerDetailsList", defaultValue: []);

    if(dailyPrayersList.length < 5){
      
      print("Inside If");
      
      for(int i = dailyPrayersList.length; i < 5; i++){
        dailyPrayersList.add(0);
      }

      addQazaFromDailyPrayer(dailyPrayersList);

      Map previousPrayerDetailsMap = {
        "date": formattedDate(DateTime.now().subtract(Duration(days: 1))),
        "completedPrayers": "${box.get("dailyPrayerCompleted", defaultValue: 0)}/5",
        "completedPrayersList": dailyPrayersList
      };

      previousPrayerDetailsList.add(previousPrayerDetailsMap);

      await box.put("previousPrayerDetailsList", previousPrayerDetailsList);

      // Reset for new day
      await box.put("dailyPrayerCompleted", 0);
      await box.put("allLogComplete", false);
      await box.put("dailyPrayersList", []);

      // CRITICAL: Update last_time to current date
      await box.put("last_time", now);


    } else {

      print("Inside else");

      List<dynamic> dailyPrayersList = box.get("dailyPrayersList", defaultValue: []);

      addQazaFromDailyPrayer(dailyPrayersList);

      await box.put("dailyPrayerCompleted", 0);
      await box.put("allLogComplete", false);
      await box.put("dailyPrayersList", []);

      // CRITICAL: Update last_time to current date
      await box.put("last_time", now);


    }
  }


  void addQazaFromDailyPrayer(dailyPrayersList) {
    QazaController qazaController = Get.put(QazaController());

    for(int i = 0; i < dailyPrayersList.length; i++){
      switch(i){
        case 0:
          if(dailyPrayersList[i] == 0) {
            qazaController.remainingFajrPrayers.value++;
            qazaController.totalFajrPrayers++;
          }
          break;
        case 1:
          if(dailyPrayersList[i] == 0) {
            qazaController.remainingDhuhrPrayers.value++;
            qazaController.totalDhuhrPrayers++;
          }
          break;
        case 2:
          if(dailyPrayersList[i] == 0) {
            qazaController.remainingAsrPrayers.value++;
            qazaController.totalAsrPrayers++;
          }
          break;
        case 3:
          if(dailyPrayersList[i] == 0) {
            qazaController.remainingMaghribPrayers.value++;
            qazaController.totalMaghribPrayers++;
          }
          break;
        case 4:
          if(dailyPrayersList[i] == 0) {
            qazaController.remainingIshaPrayers.value++;
            qazaController.totalIshaPrayers++;
          }
          break;
      }
    }
    qazaController.totalRemainingPrayers.value = qazaController.remainingFajrPrayers.value + qazaController.remainingDhuhrPrayers.value + qazaController.remainingAsrPrayers.value + qazaController.remainingMaghribPrayers.value + qazaController.remainingIshaPrayers.value;
    qazaController.saveDataIntoLocal();
  }


  void fixDuplicateEntries() {
    List<dynamic> history = box.get("previousPrayerDetailsList", defaultValue: []);
    Map<String, dynamic> uniqueEntries = {};

    // Remove duplicates
    for (var entry in history) {
      if (entry is Map) {
        String date = entry["date"]?.toString() ?? "unknown";
        if (!uniqueEntries.containsKey(date)) {
          uniqueEntries[date] = entry;
        }
      }
    }

    // Save unique entries back
    List<dynamic> uniqueList = uniqueEntries.values.toList();
    box.put("previousPrayerDetailsList", uniqueList);

    print("✅ Removed duplicates. Now have ${uniqueList.length} unique entries");
  }

  @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    super.dispose();
  }
}
