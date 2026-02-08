
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../models/qaza_namaz_hive_model.dart';

class QazaController extends GetxController {

  /// These three controllers are for calculating the total qaza namaz ///
  TextEditingController ageController = TextEditingController();
  TextEditingController pubertyAgeController = TextEditingController();
  TextEditingController prayerController = TextEditingController();


  /// These are getX variable. These are for displaying the remaining prayers ///
  RxDouble remainingFajrPrayers = 0.0.obs;
  RxDouble remainingDhuhrPrayers = 0.0.obs;
  RxDouble remainingAsrPrayers = 0.0.obs;
  RxDouble remainingMaghribPrayers = 0.0.obs;
  RxDouble remainingIshaPrayers = 0.0.obs;
  RxDouble totalRemainingPrayers = 0.0.obs;




  /// These is for displaying the total prayers (all together fajr, dhuhr, asr, maghrib, isha) ///
  double totalQazaNamaz = 0.0;


  /// These is for displaying the total individual prayers ///
  double totalFajrPrayers = 0.0;
  double totalDhuhrPrayers = 0.0;
  double totalAsrPrayers = 0.0;
  double totalMaghribPrayers = 0.0;
  double totalIshaPrayers = 0.0;


  /// These is for keeping track of the qaza calculation ///
  RxBool qazaCalculated = false.obs;


  /* These is for saving the data into hive. We are using QazaNamazHiveModel for this hive box.  */
  late Box<QazaNamazHiveModel> qazaBox;



  @override
  void onInit() async {
    super.onInit();

    /// on init we are loading the saved data from local database ///
    qazaBox = Hive.box<QazaNamazHiveModel>('qaza_box');

    loadSavedDataFromLocal();

  }

  @override
  void dispose() {
    super.dispose();

    /// We are disposing all the controllers ///
    ageController.dispose();
    pubertyAgeController.dispose();
    prayerController.dispose();
  }



  /// These method is for calculating all waqt qaza namaz ///
  void calculateTotalQazaNamaz(){
    double age = double.parse(ageController.text);
    double pubertyAge = double.parse(pubertyAgeController.text);
    int prayer = int.parse(prayerController.text);

    double totalQazaYears = age - pubertyAge - prayer;
    double totalQazaDays = totalQazaYears * 365;

    totalQazaNamaz = totalQazaDays * 5;


    totalFajrPrayers = totalQazaNamaz / 5;
    totalDhuhrPrayers = totalQazaNamaz / 5;
    totalAsrPrayers = totalQazaNamaz / 5;
    totalMaghribPrayers = totalQazaNamaz / 5;
    totalIshaPrayers = totalQazaNamaz / 5;

    if(totalQazaNamaz == 0 || totalFajrPrayers == 0 || totalDhuhrPrayers == 0 || totalAsrPrayers == 0 || totalMaghribPrayers == 0 || totalIshaPrayers == 0){
      return;
    }

    qazaCalculated.value = true;
  }



  /// This method is for validating the qaza calculation form ///
  bool validateQazaCalculationForm(){
    if(ageController.text.isEmpty){
      Get.snackbar("Error", "Please enter your current age");
      return false;
    }else if(pubertyAgeController.text.isEmpty){
      Get.snackbar("Error", "Please enter your puberty age");
      return false;
    }else if(prayerController.text.isEmpty){
      Get.snackbar("Error", "Please enter how many years you have been praying for");
      return false;
    }else{
      return true;
    }
  }



  /// When user clicks plus button in the prayer card then this method calls and reduce 1 from the remaining prayers ///
  void prayedOneQaza(prayerName){
    switch(prayerName){
      case "Fajr":
        if(leftPrayer(prayerName) == 0) return;
        remainingFajrPrayers.value--;
        break;
      case "Dhuhr":
        if(leftPrayer(prayerName) == 0) return;
        remainingDhuhrPrayers.value--;
        break;
      case "Asr":
        if(leftPrayer(prayerName) == 0) return;
        remainingAsrPrayers.value--;
        break;
      case "Maghrib":
        if(leftPrayer(prayerName) == 0) return;
        remainingMaghribPrayers.value--;
        break;
      case "Isha":
        if(leftPrayer(prayerName) == 0) return;
        remainingIshaPrayers.value--;
        break;
    }
  }



  /// When user clicks minus  button in the prayer card then this method calls and increase 1 from the remaining prayers ///
  void addOneQaza(prayerName){
    switch(prayerName){
      case "Fajr":
        if(alreadyPrayed("Fajr") == 0) return;
        if(remainingFajrPrayers >= totalFajrPrayers){
          remainingFajrPrayers.value++;
          totalFajrPrayers++;
        }
        remainingFajrPrayers.value++;
        break;
      case "Dhuhr":
        if(alreadyPrayed("Dhuhr") == 0) return;
        if(remainingDhuhrPrayers >= totalDhuhrPrayers){
          remainingDhuhrPrayers.value++;
          totalDhuhrPrayers++;
        }
        remainingDhuhrPrayers.value++;
        break;
      case "Asr":
        if(alreadyPrayed("Asr") == 0) return;
        if(remainingAsrPrayers >= totalAsrPrayers){
          remainingAsrPrayers.value++;
          totalAsrPrayers++;
        }
        remainingAsrPrayers.value++;
        break;
      case "Maghrib":
        if(alreadyPrayed("Maghrib") == 0) return;
        if(remainingMaghribPrayers >= totalMaghribPrayers){
          remainingMaghribPrayers.value++;
          totalMaghribPrayers++;
        }
        remainingMaghribPrayers.value++;
        break;
      case "Isha":
        if(alreadyPrayed("Isha") == 0) return;
        if(remainingIshaPrayers >= totalIshaPrayers){
          remainingIshaPrayers.value++;
          totalIshaPrayers++;
        }
        remainingIshaPrayers.value++;
        break;
    }
  }



  /// This method is for calculating the already prayed prayers ///
  double alreadyPrayed(prayerName){
    switch(prayerName){
      case "Fajr":
        return totalFajrPrayers - remainingFajrPrayers.value;
      case "Dhuhr":
        return totalDhuhrPrayers - remainingDhuhrPrayers.value;
      case "Asr":
        return totalAsrPrayers - remainingAsrPrayers.value;
      case "Maghrib":
        return totalMaghribPrayers - remainingMaghribPrayers.value;
      case "Isha":
        return totalIshaPrayers - remainingIshaPrayers.value;
      default:
        return 0.0;
    }
  }


  double leftPrayer(prayerName){
    switch(prayerName){
      case "Fajr":
        return remainingFajrPrayers.value;
      case "Dhuhr":
        return remainingDhuhrPrayers.value;
      case "Asr":
        return remainingAsrPrayers.value;
      case "Maghrib":
        return remainingMaghribPrayers.value;
      case "Isha":
        return remainingIshaPrayers.value;
      default:
        return 0.0;
    }
  }



  /// This method is for loading the saved data from local database ///
  void loadSavedDataFromLocal(){
    // Load saved data if exists
    if (qazaBox.isNotEmpty) {
      final savedData = qazaBox.get('qaza_box'); // single entry
      if (savedData != null) {
        remainingFajrPrayers.value = savedData.remainingFajrPrayers;
        remainingDhuhrPrayers.value = savedData.remainingDhuhrPrayers;
        remainingAsrPrayers.value = savedData.remainingAsrPrayers;
        remainingMaghribPrayers.value = savedData.remainingMaghribPrayers;
        remainingIshaPrayers.value = savedData.remainingIshaPrayers;

        totalQazaNamaz = savedData.totalQazaNamaz;
        totalFajrPrayers = savedData.totalFajrPrayers;
        totalDhuhrPrayers = savedData.totalDhuhrPrayers;
        totalAsrPrayers = savedData.totalAsrPrayers;
        totalMaghribPrayers = savedData.totalMaghribPrayers;
        totalIshaPrayers = savedData.totalIshaPrayers;
        qazaCalculated.value = savedData.qazaCalculated;

      }
    }
  }



  /// This method is for saving the data into local database ///
  void saveDataIntoLocal (){
    // Save current state to Hive
    final qazaData = QazaNamazHiveModel(  // using model to save data
      remainingFajrPrayers: remainingFajrPrayers.value,
      remainingDhuhrPrayers: remainingDhuhrPrayers.value,
      remainingAsrPrayers: remainingAsrPrayers.value,
      remainingMaghribPrayers: remainingMaghribPrayers.value,
      remainingIshaPrayers: remainingIshaPrayers.value,
      totalQazaNamaz: totalQazaNamaz,
      totalFajrPrayers: totalFajrPrayers,
      totalDhuhrPrayers: totalDhuhrPrayers,
      totalAsrPrayers: totalAsrPrayers,
      totalMaghribPrayers: totalMaghribPrayers,
      totalIshaPrayers: totalIshaPrayers,
      qazaCalculated: qazaCalculated.value,
    );

    // Use a single key 'qaza'
    qazaBox.put('qaza_box', qazaData);  // putting that model inside hive box

  }


  bool isCompleted(prayer){
    if(prayer == "Fajr"){
      return remainingFajrPrayers.value == 0;
    }else if(prayer == "Dhuhr"){
      return remainingDhuhrPrayers.value == 0;
    }else if(prayer == "Asr"){
      return remainingAsrPrayers.value == 0;
    }else if(prayer == "Maghrib"){
      return remainingMaghribPrayers.value == 0;
    }else if(prayer == "Isha"){
      return remainingIshaPrayers.value == 0;
    }

    return false;
  }

  bool isAllCompleted(){
    if(remainingFajrPrayers.value == 0 && remainingDhuhrPrayers.value == 0 && remainingAsrPrayers.value == 0 && remainingMaghribPrayers.value == 0 && remainingIshaPrayers.value == 0){
      return true;
    }
    return false;
  }


}

