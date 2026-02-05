import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive/hive.dart';
import '../modules/qaza/models/qaza_namaz_hive_model.dart';

class SyncWithFirebase {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Box qazaBox = Hive.box('qaza_box');

  // Upload Hive data to Firestore
  Future<void> uploadToFirestore() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      print("No user logged in");
      return;
    }

    final qazaData = qazaBox.get('qaza_box') as QazaNamazHiveModel?;
    if (qazaData == null) {
      print("No data to upload");
      return;
    }

    try {
      await _firestore
          .collection('qaza_prayers')
          .doc(user.uid)
          .set(qazaData.toMap());

      print("Data uploaded successfully");
    } catch (e) {
      print("Upload error: $e");
    }
  }

  // Download data from Firestore to Hive
  Future<void> downloadFromFirestore() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final snapshot = await _firestore
          .collection('qaza_prayers')
          .doc(user.uid)
          .get();

      if (snapshot.exists) {
        final data = snapshot.data();
        if (data != null) {
          final qazaData = QazaNamazHiveModel.fromMap(data);
          qazaBox.put('qaza_box', qazaData);
          print("Data downloaded successfully");
        }
      } else {
        print("No data found in cloud");
      }
    } catch (e) {
      print("Download error: $e");
    }
  }

  // Sync both ways
  Future<void> syncData() async {
    await uploadToFirestore();
    await downloadFromFirestore();
  }
}