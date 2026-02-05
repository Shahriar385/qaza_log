import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'app/modules/qaza/adapters/qaza_namaz_hive_model_adapter.dart';
import 'app/modules/qaza/models/qaza_namaz_hive_model.dart';
import 'app/routes/app_pages.dart';
import 'firebase_options.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await Hive.initFlutter();
  Hive.registerAdapter(QazaNamazHiveModelAdapter());
  await Hive.openBox<QazaNamazHiveModel>('qaza_box');
  await Hive.openBox('last_synced');
  await Hive.openBox('user_details');





  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    ),
  );
}
