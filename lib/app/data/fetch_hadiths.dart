import 'package:cloud_firestore/cloud_firestore.dart';

class FetchHadiths {


  Future<List<dynamic>> fetchHadiths() async {
    try{
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('hadith')
          .doc("motivational_hadith")
          .get();

      if(snapshot.exists){
        final data = snapshot.data() as Map;
        List<dynamic> hadithList = data['hadiths'] ?? [];
        return hadithList;
      }else {
        return [];
      }
    }catch(e){
      return [];
    }
  }


}