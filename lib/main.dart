import 'dart:math';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:qaza_log/app/services/firebase_notification_service.dart';
import 'package:qaza_log/app/services/notification_service.dart';
import 'package:qaza_log/app/theme/theme.dart';
import 'app/modules/qaza/adapters/qaza_namaz_hive_model_adapter.dart';
import 'app/modules/qaza/models/qaza_namaz_hive_model.dart';
import 'app/routes/app_pages.dart';
import 'firebase_options.dart';



void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService().initialize();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );



  FirebaseNotificationService firebaseNotificationService = FirebaseNotificationService();
  await firebaseNotificationService .initFCM();

  FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);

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
      theme: lightMode,
      darkTheme: darkMode,
      themeMode: ThemeMode.system,
    ),
  );


}


Future<void> handleBackgroundMessage(RemoteMessage message) async {
  print("Background Message: ${message.notification?.title}");
}



