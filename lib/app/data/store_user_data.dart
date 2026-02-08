import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:qaza_log/app/modules/settings/controllers/settings_controller.dart';

import '../services/sync_with_firebase.dart';

class StoreUserData {

  SettingsController controller = Get.put(SettingsController());


  Future<void> syncUserDataToCloud(uid) async {
    if(controller.isLoggedIn == false) {
      Get.snackbar("Error", "You are not logged in");
      return;
    }

    controller.isSyncing.value = true;

    try{
      await SyncWithFirebase().uploadToFirestore(uid);
      controller.lastSyncedBox.put('last_sync', DateTime.now().toString());
      controller.isSyncing.value = false;
      controller.lastSyncTime.value = DateTime.now();

    } catch (e){
      print("Sync error: $e");
    }
  }

}