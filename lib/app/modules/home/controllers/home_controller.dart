import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:qaza_log/app/data/fetch_hadiths.dart';
import 'package:qaza_log/app/data/fetch_user_data.dart';
import 'package:qaza_log/app/modules/profile/controllers/profile_controller.dart';
import '../../qaza/models/qaza_namaz_hive_model.dart';

class HomeController extends GetxController with GetSingleTickerProviderStateMixin{

  late Animation<double> circleAnimation;
  late AnimationController controller;

  RxDouble totalRemainingPrayers = 0.0.obs;
  RxDouble totalQazaPrayers = 0.0.obs;

  RxInt dailyPrayerCompleted = 0.obs;

  FetchUserData fetchUserData = FetchUserData();

  late RxString hadithText = "The most beloved of deeds to Allah are those that are most consistent, even if they are small.".obs;
  late RxString hadithRefText = "Sahih al-Bukhari 6464".obs;


  late Box<QazaNamazHiveModel> qazaBox;
  late Box userBox = Hive.box('user_details');
  late Box dailyBox = Hive.box('daily_box');

  late RxBool isLoading = false.obs;

  RxString currentMileStone = "".obs;



  @override
  void onInit() async {
    super.onInit();

    isLoading.value = true;


    // Controller initialization
    controller = AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 5000)
    );

    // Initialize animation with default value
    circleAnimation = Tween(begin: 0.0, end: 0.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeOutCubic,
      ),
    );

    // Getting the login status

    userBox = Hive.box('user_details');
    final firstLogin = userBox.get('first_login', defaultValue: false);
    dailyPrayerCompleted.value = dailyBox.get("dailyPrayerCompleted", defaultValue: 0);


    // If user is logged in then we are fetching users data from Cloud
    if(firstLogin){
      final uid = userBox.get('user_details')['uid'];
      await fetchUserData.fetchUserQazaNamazData(uid);
      await fetchUserData.fetchUserDailyNamazData(uid);
      userBox.put("first_login", false);
      isLoading.value = false;
    } else if(!firstLogin){

    }

    // Fetching the hadiths
    await loadHadith();

    qazaBox = Hive.box<QazaNamazHiveModel>('qaza_box');
    overAllProgress(qazaBox);



    // Circular Animation
    updateAnimation();


    if(userBox.get("currentMilestone") != null){
      currentMileStone.value = userBox.get("currentMilestone", defaultValue: "");
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller.dispose();
    userBox.close();
    qazaBox.close();
  }

  @override
  void onClose() {
    super.onClose();
    Box<QazaNamazHiveModel> qazaBox = Hive.box<QazaNamazHiveModel>('qaza_box');
    overAllProgress(qazaBox);
  }

  void overAllProgress(qazaBox){
    loadHadith();
    dailyPrayerCompleted.value = dailyBox.get("dailyPrayerCompleted", defaultValue: 0);
    final qazaData = qazaBox.get("qaza_box");
    if(userBox.get("currentMilestone") != null){
      currentMileStone.value = userBox.get("currentMilestone", defaultValue: "");
      print("MILESTONE: ${currentMileStone.value}");
    }
    if (qazaData != null) {
      if(qazaData.remainingFajrPrayers == null && qazaData.remainingDhuhrPrayers == null && qazaData.remainingAsrPrayers == null && qazaData.remainingMaghribPrayers == null && qazaData.remainingIshaPrayers == null && qazaData.totalFajrPrayers+qazaData.totalDhuhrPrayers+qazaData.totalAsrPrayers+qazaData.totalMaghribPrayers+qazaData.totalIshaPrayers == 0){
        totalRemainingPrayers.value = 0;
        totalQazaPrayers.value = 0;
        return;
      }
      totalRemainingPrayers.value = qazaData.remainingFajrPrayers+qazaData.remainingDhuhrPrayers+qazaData.remainingAsrPrayers+qazaData.remainingMaghribPrayers+qazaData.remainingIshaPrayers;
      totalQazaPrayers.value = qazaData.totalFajrPrayers+qazaData.totalDhuhrPrayers+qazaData.totalAsrPrayers+qazaData.totalMaghribPrayers+qazaData.totalIshaPrayers;
    }

  }


  Future<void> loadHadith() async {
    List hadiths = await FetchHadiths().fetchHadiths();
    for(int i = 0; i < hadiths.length; i++){
      if(hadiths[i]["active"]){
        hadithText.value = hadiths[i]["main_text"];
        hadithRefText.value = hadiths[i]["reference"];
        break;
      }
    }
    isLoading.value = false;

  }


  void updateAnimation() {

    // Calculate progress safely
    double progress = 0.0;
    if (totalQazaPrayers.value > 0) {
      progress = (totalQazaPrayers.value - totalRemainingPrayers.value) / totalQazaPrayers.value;
    }

    // Update animation
    circleAnimation = Tween(begin: 0.0, end: progress).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeOutCubic,
      ),
    );

    // Reset and play animation
    controller.reset();
    controller.forward();
  }

  String currentBadge(){
    ProfileController profileController = Get.put(ProfileController());
    var percent = 0.0;
    if(profileController.currentBadge() == "Prayer Reviver"){
      percent = (((totalQazaPrayers.value - totalRemainingPrayers.value) / totalQazaPrayers.value) * 100) + 15;
    }else {
      percent = (((totalQazaPrayers.value - totalRemainingPrayers.value) / totalQazaPrayers.value) * 100) + 10;
    }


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
