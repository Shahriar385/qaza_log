import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:qaza_log/app/modules/qaza/models/qaza_namaz_hive_model.dart';
import 'firebase_auth.dart';

class AuthController extends GetxController {

  // When we work with firebase, this line is must. We have to create instance
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  // Storing the user data into Map which i get after user logs in
  Map<String, dynamic> userDetailsMap = {};

  // Initialize Hive box
  final Box user_details = Hive.box('user_details');
  final Box last_synced = Hive.box('last_synced');
  final Box qaza_box = Hive.box<QazaNamazHiveModel>('qaza_box');
  @override
  void onInit() {
    super.onInit();
  }

  // Google sign in method
  Future<bool> signInWithGoogle() async {
    final auth = GoogleFirebaseAuth();
    return await auth.signInWithGoogle();
  }
  // Google sign out method
  Future<void> signOut() async {
    final auth = GoogleFirebaseAuth();
    await auth.signOut();
    await auth.googleSignIn.signOut();
  }

  // Storing the data into cloud
  Future<void> storeUserDataIntoCloud() async {
    try {
      await firebaseFirestore.collection("users").doc(userDetailsMap["uid"]).set(userDetailsMap);
    } catch (e) {
      print("Error uploading user details to Firestore: $e");
    }
  }

  // Fetching the data from cloud
  Future<void> fetchUserQazaNamazData(String uid) async {
    try {
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('qaza_prayers')
          .doc(uid)
          .get();

      if (snapshot.exists) {
        final data = snapshot.data() as Map<String, dynamic>; // Converting the snapshot into Map
        qaza_box.put('qaza_box', QazaNamazHiveModel.fromMap(data));
      } else {
        print("Document does not exist");
      }
    } catch (e) {
      print("Error fetching document: $e");
    }
  }

  void signInSuccessful(){

    // This checks if user is logged in or not
    _auth.authStateChanges().listen((user) {
      if (user != null) {
        // When user logs in, first we clear all the boxes
        qaza_box.clear();
        user_details.clear();
        last_synced.clear();
        // Storing the user data into Map which i get after user logs in
        userDetailsMap['uid'] = user.uid;
        userDetailsMap['email'] = user.email;
        userDetailsMap['displayName'] = user.displayName;
        userDetailsMap['photoUrl'] = user.photoURL;
        // Storing the user data into Hive
        user_details.put('isLoggedIn', true);
        user_details.put('user_details', userDetailsMap);
        // Storing the data into cloud, that i received after user logs in
        storeUserDataIntoCloud(); // Storing the data as a map
        // Fetching the data from cloud and storing it into Hive Model
        fetchUserQazaNamazData(user.uid);
        // After user successfully logs in, navigating to the launcher page
        Get.offAllNamed('/launcher');
        Get.snackbar(user.displayName.toString(), "Logged in successfully"); // Successful message
      } else {
      }
    });
  }
}
