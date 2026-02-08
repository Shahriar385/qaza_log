import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:qaza_log/app/utilities/scheduled_task.dart';
import 'package:workmanager/workmanager.dart';
import 'app/modules/qaza/adapters/qaza_namaz_hive_model_adapter.dart';
import 'app/modules/qaza/models/qaza_namaz_hive_model.dart';
import 'app/routes/app_pages.dart';
import 'firebase_options.dart';




@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    switch(taskName){
      case "performTask":
        ScheduledTask().performTask();
        break;
    }
    return Future.value(true);
  });
}


void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  Workmanager().initialize(callbackDispatcher);

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await Hive.initFlutter();
  Hive.registerAdapter(QazaNamazHiveModelAdapter());
  await Hive.openBox<QazaNamazHiveModel>('qaza_box');
  await Hive.openBox('last_synced');
  await Hive.openBox('user_details');
  await Hive.openBox("daily_box");





  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    ),
  );
}





