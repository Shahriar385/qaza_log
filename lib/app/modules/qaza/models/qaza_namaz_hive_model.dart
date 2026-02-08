import 'package:hive/hive.dart';


class QazaNamazHiveModel extends HiveObject {
  // Remaining prayers
  @HiveField(0)
  double remainingFajrPrayers;

  @HiveField(1)
  double remainingDhuhrPrayers;

  @HiveField(2)
  double remainingAsrPrayers;

  @HiveField(3)
  double remainingMaghribPrayers;

  @HiveField(4)
  double remainingIshaPrayers;

  // Totals
  @HiveField(5)
  double totalQazaNamaz;

  @HiveField(6)
  double totalFajrPrayers;

  @HiveField(7)
  double totalDhuhrPrayers;

  @HiveField(8)
  double totalAsrPrayers;

  @HiveField(9)
  double totalMaghribPrayers;

  @HiveField(10)
  double totalIshaPrayers;

  @HiveField(11)
  bool qazaCalculated;




  /// Main constructor
  QazaNamazHiveModel({
    required this.remainingFajrPrayers,
    required this.remainingDhuhrPrayers,
    required this.remainingAsrPrayers,
    required this.remainingMaghribPrayers,
    required this.remainingIshaPrayers,
    required this.totalQazaNamaz,
    required this.totalFajrPrayers,
    required this.totalDhuhrPrayers,
    required this.totalAsrPrayers,
    required this.totalMaghribPrayers,
    required this.totalIshaPrayers,
    required this.qazaCalculated,
  });


  /// This method is for saving data from Hive to Firebase
  Map<String, dynamic> toMap() {
    return {
      "totalFajrPrayers": totalFajrPrayers,
      "remainingFajrPrayers": remainingFajrPrayers,
      "totalDhuhrPrayers": totalDhuhrPrayers,
      "remainingDhuhrPrayers": remainingDhuhrPrayers,
      "totalAsrPrayers": totalAsrPrayers,
      "remainingAsrPrayers": remainingAsrPrayers,
      "totalMaghribPrayers": totalMaghribPrayers,
      "remainingMaghribPrayers": remainingMaghribPrayers,
      "totalIshaPrayers": totalIshaPrayers,
      "remainingIshaPrayers": remainingIshaPrayers,
      "totalQazaNamaz": totalQazaNamaz,
      "qazaCalculated": qazaCalculated,
    };
  }


  /// This method is for getting data from Firebase
  /// Factory constructor ( It has return property )
  factory QazaNamazHiveModel.fromMap(Map<String, dynamic> map) {
    return QazaNamazHiveModel(
        remainingFajrPrayers: map["remainingFajrPrayers"],
        remainingDhuhrPrayers: map["remainingDhuhrPrayers"],
        remainingAsrPrayers: map["remainingAsrPrayers"],
        remainingMaghribPrayers: map["remainingMaghribPrayers"],
        remainingIshaPrayers: map["remainingIshaPrayers"],
        totalQazaNamaz: map["totalQazaNamaz"],
        totalFajrPrayers: map["totalFajrPrayers"],
        totalDhuhrPrayers: map["totalDhuhrPrayers"],
        totalAsrPrayers: map["totalAsrPrayers"],
        totalMaghribPrayers: map["totalMaghribPrayers"],
        totalIshaPrayers: map["totalIshaPrayers"],
        qazaCalculated: map["qazaCalculated"],
    );
  }

  QazaNamazHiveModel copyWith({
    double? remainingFajrPrayers,
    double? remainingDhuhrPrayers,
    double? remainingAsrPrayers,
    double? remainingMaghribPrayers,
    double? remainingIshaPrayers,
    double? totalQazaNamaz,
    double? totalFajrPrayers,
    double? totalDhuhrPrayers,
    double? totalAsrPrayers,
    double? totalMaghribPrayers,
    double? totalIshaPrayers,
    bool? qazaCalculated,
  }){
    return QazaNamazHiveModel(
      remainingFajrPrayers: remainingFajrPrayers ?? this.remainingFajrPrayers,
      remainingDhuhrPrayers: remainingDhuhrPrayers ?? this.remainingDhuhrPrayers,
      remainingAsrPrayers: remainingAsrPrayers ?? this.remainingAsrPrayers,
      remainingMaghribPrayers: remainingMaghribPrayers ?? this.remainingMaghribPrayers,
      remainingIshaPrayers: remainingIshaPrayers ?? this.remainingIshaPrayers,
      totalQazaNamaz: totalQazaNamaz ?? this.totalQazaNamaz,
      totalFajrPrayers: totalFajrPrayers ?? this.totalFajrPrayers,
      totalDhuhrPrayers: totalDhuhrPrayers ?? this.totalDhuhrPrayers,
      totalAsrPrayers: totalAsrPrayers ?? this.totalAsrPrayers,
      totalMaghribPrayers: totalMaghribPrayers ?? this.totalMaghribPrayers,
      totalIshaPrayers: totalIshaPrayers ?? this.totalIshaPrayers,
      qazaCalculated: qazaCalculated ?? this.qazaCalculated,
    );
  }

}