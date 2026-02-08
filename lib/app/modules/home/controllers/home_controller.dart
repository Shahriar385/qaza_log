import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:qaza_log/app/data/fetch_user_data.dart';
import 'package:qaza_log/app/utilities/scheduled_task.dart';
import 'package:workmanager/workmanager.dart';
import '../../qaza/models/qaza_namaz_hive_model.dart';

class HomeController extends GetxController with GetSingleTickerProviderStateMixin{

  late Animation<double> circleAnimation;
  late AnimationController controller;

  RxDouble totalRemainingPrayers = 0.0.obs;
  RxDouble totalQazaPrayers = 0.0.obs;

  FetchUserData fetchUserData = FetchUserData();


  late Box<QazaNamazHiveModel> qazaBox;
  late Box userBox;

  late RxBool isLoading = false.obs;


  @override
  void onInit() async {
    super.onInit();

    ScheduledTask().performATaskAfter10Sec();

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


    // If user is logged in then we are fetching users data from Cloud
      if(firstLogin){
      final uid = userBox.get('user_details')['uid'];
      await fetchUserData.fetchUserQazaNamazData(uid);
      await fetchUserData.fetchUserDailyNamazData(uid);
      userBox.put("first_login", false);
      isLoading.value = false;
    } else if(!firstLogin){

    }


    isLoading.value = false;

    qazaBox = Hive.box<QazaNamazHiveModel>('qaza_box');
    overAllProgress(qazaBox);

    // After getting all data and setting it perfectly we are changing the state


    // Circular Animation
    updateAnimation();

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

    final qazaData = qazaBox.get("qaza_box");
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





}
