import 'package:hive/hive.dart';
import 'package:workmanager/workmanager.dart';

class ScheduledTask {

  Future<void> performATaskAfter10Sec() async {

    await Workmanager().cancelByUniqueName("daily3amTask");

    // Register a periodic task that runs approximately at 3 AM every day
    await Workmanager().registerPeriodicTask(
      "daily3amTask", // Unique name for the task
      "performTask", // Task name (must match your callback)
      frequency: Duration(hours: 24), // Run once a day
      initialDelay: _getInitialDelay(), // Calculate delay until next 3 AM
      constraints: Constraints(
        networkType: NetworkType.notRequired,
      ),
    );
  }

  Duration _getInitialDelay() {
    final now = DateTime.now();
    final today3AM = DateTime(now.year, now.month, now.day, 3, 0, 0);

    // If it's already past 3 AM today, schedule for 3 AM tomorrow
    DateTime scheduledTime = now.isAfter(today3AM)
        ? today3AM.add(Duration(days: 1))
        : today3AM;

    return scheduledTime.difference(now);
  }




  void performTask() async {

    print("Background task: Workinggggggggggggggggggggggggggggggggggg");
    final dailyBox = await Hive.openBox("daily_box");

    List<dynamic> dailyPrayersList = dailyBox.get("dailyPrayersList", defaultValue: []);
    List previousPrayerDetailsList = dailyBox.get("previousPrayerDetailsList", defaultValue: []);

    if(dailyPrayersList.length > 5){
      for(int i = dailyPrayersList.length; i < 5; i++){
        dailyPrayersList.add(0);
      }

      Map previousPrayerDetailsMap = {
        "date": formattedDate(DateTime.now().subtract(Duration(days: 1))),
        "completedPrayers": "${dailyBox.get("dailyPrayerCompleted", defaultValue: 0)}/5",
        "completedPrayersList": dailyPrayersList
      };

      previousPrayerDetailsList.add(previousPrayerDetailsMap);

      dailyBox.clear();
      dailyBox.put("dailyPrayerCompleted", 0);
      dailyBox.put("allLogComplete", false);
      dailyBox.put("dailyPrayersList", []);
    } else {
      dailyBox.clear();
      dailyBox.put("dailyPrayerCompleted", 0);
      dailyBox.put("allLogComplete", false);
      dailyBox.put("dailyPrayersList", []);
    }


  }




  String formattedDate(DateTime date){
    final dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

    String day = dayNames[date.weekday - 1]; // weekday is 1-7
    String month = monthNames[date.month - 1]; // month is 1-12

    return '$day, $month ${date.day}';
  }

}