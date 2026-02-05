import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../../qaza/models/qaza_namaz_hive_model.dart';

class HomeController extends GetxController with GetSingleTickerProviderStateMixin{

  late Animation<double> circleAnimation;
  late AnimationController controller;

  RxDouble totalRemainingPrayers = 0.0.obs;
  RxDouble totalQazaPrayers = 0.0.obs;


  @override
  void onInit() {
    super.onInit();
    late Box<QazaNamazHiveModel> qazaBox;
    qazaBox = Hive.box<QazaNamazHiveModel>('qaza_box');
    overAllProgress(qazaBox);

    controller = AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 5000)
    );

    circleAnimation = Tween(begin: 0.0, end: (totalQazaPrayers.value - totalRemainingPrayers.value) / totalQazaPrayers.value).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeOutCubic,
      ),
    );;
    controller.forward();
  }

  @override
  void onReady() {
    super.onReady();

  }

  @override
  void onClose() {
    super.onClose();
    late Box<QazaNamazHiveModel> qazaBox;
    qazaBox = Hive.box<QazaNamazHiveModel>('qaza_box');
    overAllProgress(qazaBox);
  }

  void overAllProgress(qazaBox){
    final qazaData = qazaBox.get("qaza_box");
    if (qazaData != null) {

      totalRemainingPrayers.value = qazaData.remainingFajrPrayers+qazaData.remainingDhuhrPrayers+qazaData.remainingAsrPrayers+qazaData.remainingMaghribPrayers+qazaData.remainingIshaPrayers;
      totalQazaPrayers.value = qazaData.totalFajrPrayers+qazaData.totalDhuhrPrayers+qazaData.totalAsrPrayers+qazaData.totalMaghribPrayers+qazaData.totalIshaPrayers;
    }
  }


}
