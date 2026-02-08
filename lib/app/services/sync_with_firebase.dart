import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
import '../modules/qaza/models/qaza_namaz_hive_model.dart';

class SyncWithFirebase {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<List<QazaNamazHiveModel>> getQazaDataFromHive() async {
    try {
      var box = Hive.box<QazaNamazHiveModel>('qaza_box');
      return box.values.toList();
    } catch (e) {
      return [];
    }
  }

  Future<List> getDailyPrayerDataFromHive() async {
    try {
      var box = Hive.box('daily_box');
      return box.get("previousPrayerDetailsList");
    } catch (e) {
      return [];
    }
  }

  Future<void> uploadToFirestore(uid) async {
    List<QazaNamazHiveModel> qazaNamazData = await getQazaDataFromHive();
    List dailyPrayerData = await getDailyPrayerDataFromHive();

    if (qazaNamazData.isEmpty) return;
    if (dailyPrayerData.isEmpty) return;

    for (var item in qazaNamazData) {
      try {
        await firestore.collection("qaza_prayers").doc(uid).set(item.toMap());
        print("Uid: $uid");
      } catch (e) {
        print("Error uploading to Firestore: $e");
      }
    }

    try {
      await firestore.collection("daily_prayers").doc(uid).set({
        'dailyPrayers': dailyPrayerData,
      });
      print("Uid: $uid");
    } catch (e) {
      print("Error uploading to Firestore: $e");
    }

  }
}