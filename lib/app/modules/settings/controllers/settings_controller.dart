import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../../auth/controllers/firebase_auth.dart';
import '../../qaza/models/qaza_namaz_hive_model.dart';

class SettingsController extends GetxController {
  RxBool toggleOn = false.obs; // For Notification
  RxBool isSyncing = false.obs; // For Sync
  Rx<DateTime?> lastSyncTime = Rx<DateTime?>(null); // Stores last sync time on runtime

  // Initialize Hive box
  final Box lastSyncedBox = Hive.box('last_synced');
  final Box user_details = Hive.box('user_details');
  final Box qaza_box = Hive.box<QazaNamazHiveModel>('qaza_box');


  // Getting Login info from Hive
  late bool isLoggedIn = lastSyncedBox.get('isLoggedIn');


  @override
  void onInit() {
    super.onInit();
    // Read from Hive and convert string to DateTime
    String? savedTime = lastSyncedBox.get('last_sync');
    if (savedTime != null && savedTime.isNotEmpty) {
      lastSyncTime.value = DateTime.tryParse(savedTime);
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


  void signOut() async {
    lastSyncedBox.clear();
    qaza_box.clear();
    user_details.clear();
    isLoggedIn = false;
    lastSyncedBox.put("isLoggedIn", false);
    lastSyncTime.value = null;
    await Future.delayed(Duration(seconds: 2));
    Get.offAllNamed('/auth');
  }
}

