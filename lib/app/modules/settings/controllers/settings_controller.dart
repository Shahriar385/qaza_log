import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:qaza_log/app/data/import_export_hive_data.dart';
import 'package:qaza_log/app/modules/auth/controllers/firebase_auth.dart';
import '../../qaza/models/qaza_namaz_hive_model.dart';

class SettingsController extends GetxController {
  RxBool toggleOn = true.obs; // For Notification
  RxBool isSyncing = false.obs; // For Sync
  Rx<DateTime?> lastSyncTime = Rx<DateTime?>(null); // Stores last sync time on runtime

  // Initialize Hive box
  final Box lastSyncedBox = Hive.box('last_synced');
  final Box user_details = Hive.box('user_details');
  final Box qaza_box = Hive.box<QazaNamazHiveModel>('qaza_box');
  final Box daily_box = Hive.box('daily_box');


  late final user_details_data = user_details.get('user_details');
  late String uid = "";
  late String displayName = "";
  late String email = "";
  late String photoURL = "";


  late bool isLoggedIn = false;



  @override
  void onInit() {
    super.onInit();

    toggleOn.value = user_details.get("toggleOn", defaultValue: true);
    // Read from Hive and convert string to DateTime
    String? savedTime = lastSyncedBox.get('last_sync');
    if (savedTime != null && savedTime.isNotEmpty) {
      lastSyncTime.value = DateTime.tryParse(savedTime);
    }

    if(user_details_data != null && user_details_data["uid"] != null){
      uid = user_details_data['uid'];
      displayName = user_details_data['displayName'];
      email = user_details_data['email'];
      photoURL = user_details_data['photoUrl'];

      // Getting Login info from Hive
      isLoggedIn = user_details.get('isLoggedIn', defaultValue: false);
    } else {
      email = "No email assigned";
      displayName = "Guest";
    }
  }


  /// Calculating the time from last sync ///
  String getTimeAgo() {
    final time = lastSyncTime.value;
    if (time == null) return "Never";

    final diff = DateTime.now().difference(time);

    if (diff.inSeconds < 60) return "${diff.inSeconds} seconds ago";
    if (diff.inMinutes < 60) return "${diff.inMinutes} minutes ago";
    if (diff.inHours < 24) return "${diff.inHours} hours ago";
    if (diff.inDays < 7) return "${diff.inDays} days ago";

    return "${diff.inDays ~/ 7} weeks ago";
  }

  void setToggle(bool value) {
    toggleOn.value = value;
    update(); // rebuild GetBuilder
  }


  void signOut(context) async {
    lastSyncedBox.clear();
    qaza_box.clear();
    user_details.clear();
    daily_box.clear();
    isLoggedIn = false;
    user_details.put("isLoggedIn", false);
    user_details.put("first_login", true);
    lastSyncTime.value = null;
    await GoogleFirebaseAuth().signOut();
    Get.offAllNamed('/auth');
  }





  void backupData() async {
    ImportExportHiveData backupService = ImportExportHiveData();
    var file = await backupService.exportAllData();
    if (file != null) {
      print("file_path: ${file.path}");
      Get.snackbar(
        'Backup Complete',
        'Backup saved to: ${file.path}',
        backgroundColor: Colors.green,
      );
    }
  }

  void restoreData() async {
    ImportExportHiveData backupService = ImportExportHiveData();
    bool success = await backupService.importFromPicker();
    if (success) {
    }
  }




}


