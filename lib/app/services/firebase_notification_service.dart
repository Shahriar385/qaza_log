import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class FirebaseNotificationService {
  final _firebaseMessaging = FirebaseMessaging.instance;

  initFCM()async{
    await _firebaseMessaging.requestPermission();

    final fcmToken = await _firebaseMessaging.getToken();
    print("FCM Token: $fcmToken");


    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message){
      print("Message Clicked: ${message.notification?.title}");
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message){
      print("Message Received: ${message.notification?.title}");
    });


  }

}