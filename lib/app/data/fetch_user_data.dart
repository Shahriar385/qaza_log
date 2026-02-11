import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:hive/hive.dart';
import 'package:qaza_log/app/modules/qaza/controllers/qaza_controller.dart';

class FetchUserData {



  QazaController qazaController = Get.put(QazaController());


  // Fetching the data from cloud
  Future<void> fetchUserQazaNamazData(String uid) async {
    try {
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('qaza_prayers')
          .doc(uid)
          .get();

      if (snapshot.exists) {

        qazaController.qazaCalculated.value = true;

        final data = snapshot.data() as Map<String, dynamic>; // Converting the snapshot into Map
        qazaController.remainingFajrPrayers.value = data['remainingFajrPrayers'];
        qazaController.remainingDhuhrPrayers.value = data['remainingDhuhrPrayers'];
        qazaController.remainingAsrPrayers.value = data['remainingAsrPrayers'];
        qazaController.remainingMaghribPrayers.value = data['remainingMaghribPrayers'];
        qazaController.remainingIshaPrayers.value = data['remainingIshaPrayers'];
        qazaController.totalQazaNamaz = data['totalQazaNamaz'];
        qazaController.totalFajrPrayers = data['totalFajrPrayers'];
        qazaController.totalDhuhrPrayers = data['totalDhuhrPrayers'];
        qazaController.totalAsrPrayers = data['totalAsrPrayers'];
        qazaController.totalMaghribPrayers = data['totalMaghribPrayers'];
        qazaController.totalIshaPrayers = data['totalIshaPrayers'];
        qazaController.qazaCalculated.value = data['qazaCalculated'];


        qazaController.saveDataIntoLocal();

      } else {
        print("Document does not exist");
      }
    } catch (e) {
      print("Error fetching document: $e");
    }
  }




  Future<void> fetchUserDailyNamazData(String uid) async {
    try {

      final dailyBox = Hive.box('daily_box');

      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('daily_prayers')
          .doc(uid)
          .get();


      if (snapshot.exists) {
        final data = snapshot.data() as Map<String, dynamic>; // Converting the snapshot into List
        List<dynamic> previousPrayerDetailsList = data['dailyPrayers'];
        for(int i = 0; previousPrayerDetailsList.length > i; i++){
          if(previousPrayerDetailsList[i]["date"] == formattedDate(DateTime.now())){
            dailyBox.put("dailyPrayerCompleted", int.parse(previousPrayerDetailsList[i]["completedPrayers"].split('/')[0]));
            dailyBox.put("dailyPrayersList", previousPrayerDetailsList[i]["completedPrayersList"]);
          }
        }
        dailyBox.put("previousPrayerDetailsList", previousPrayerDetailsList);
      }
    } catch (e){
      print("Error fetching document: $e");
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