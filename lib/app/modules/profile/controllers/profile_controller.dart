import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:qaza_log/app/modules/qaza/controllers/qaza_controller.dart';
import 'package:qaza_log/app/modules/settings/controllers/settings_controller.dart';

class ProfileController extends GetxController {

  QazaController qazaController = Get.put(QazaController());
  late RxDouble remainingPrayers = 0.0.obs;
  late final RxDouble totalQazaNamaz = 0.0.obs;
  RxInt dailyStreak = 0.obs;

  Box user_box = Hive.box('user_details');
  late bool isLoggedIn = user_box.get('isLoggedIn');

  late final name;
  late final email;
  late final photoUrl;

  SettingsController settingsController = Get.put(SettingsController());



  @override
  void onInit() {
    super.onInit();

    onRefresh();

    try{
      name = user_box.get('user_details')['displayName'];
      email = user_box.get('user_details')['email'];
      photoUrl = user_box.get('user_details')['photoUrl'];
    }catch(e){
      name = "Guest";
      email = "No email assigned";
      photoUrl = "";
      print(e);
    }
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void onRefresh(){
    remainingPrayers.value = qazaController.remainingFajrPrayers.value + qazaController.remainingIshaPrayers.value + qazaController.remainingMaghribPrayers.value + qazaController.remainingAsrPrayers.value + qazaController.remainingDhuhrPrayers.value;
    totalQazaNamaz.value = qazaController.totalFajrPrayers + qazaController.totalIshaPrayers + qazaController.totalMaghribPrayers + qazaController.totalAsrPrayers + qazaController.totalDhuhrPrayers;
    dailyStreak.value = user_box.get("dailyStreak", defaultValue: 0);
    print("NAMAZES: ${remainingPrayers.value},  ${totalQazaNamaz.value}");
  }

  String currentBadge(){
    var percent = ((totalQazaNamaz.value - remainingPrayers.value) / totalQazaNamaz.value) * 100;

    if(percent >= 100){
      return "Al-Kamil";
    }else if(percent >= 90){
      return "Guardian of Salah";
    }else if(percent >= 75){
      return "Sajdah Champion";
    }else if(percent >= 60){
      return "Prayer Reviver";
    }else if(percent >= 50){
      return "Disciplined";
    } else if(percent >= 40){
      return "Committed";
    } else if(percent >= 30){
      return "Devoted";
    } else if(percent >= 20){
      return "Consistent";
    } else if(percent >= 10){
      return "Beginner";
    } else {
      return "Seeker";
    }
  }

}
