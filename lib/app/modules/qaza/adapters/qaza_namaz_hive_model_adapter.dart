import 'package:hive/hive.dart';
import '../models/qaza_namaz_hive_model.dart';

class QazaNamazHiveModelAdapter
    extends TypeAdapter<QazaNamazHiveModel> {
  @override
  final int typeId = 1;

  @override
  QazaNamazHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++)
        reader.readByte(): reader.read(),
    };

    return QazaNamazHiveModel(
      remainingFajrPrayers: fields[0] as double,
      remainingDhuhrPrayers: fields[1] as double,
      remainingAsrPrayers: fields[2] as double,
      remainingMaghribPrayers: fields[3] as double,
      remainingIshaPrayers: fields[4] as double,
      totalQazaNamaz: fields[5] as double,
      totalFajrPrayers: fields[6] as double,
      totalDhuhrPrayers: fields[7] as double,
      totalAsrPrayers: fields[8] as double,
      totalMaghribPrayers: fields[9] as double,
      totalIshaPrayers: fields[10] as double,
      qazaCalculated: fields[11] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, QazaNamazHiveModel obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.remainingFajrPrayers)
      ..writeByte(1)
      ..write(obj.remainingDhuhrPrayers)
      ..writeByte(2)
      ..write(obj.remainingAsrPrayers)
      ..writeByte(3)
      ..write(obj.remainingMaghribPrayers)
      ..writeByte(4)
      ..write(obj.remainingIshaPrayers)
      ..writeByte(5)
      ..write(obj.totalQazaNamaz)
      ..writeByte(6)
      ..write(obj.totalFajrPrayers)
      ..writeByte(7)
      ..write(obj.totalDhuhrPrayers)
      ..writeByte(8)
      ..write(obj.totalAsrPrayers)
      ..writeByte(9)
      ..write(obj.totalMaghribPrayers)
      ..writeByte(10)
      ..write(obj.totalIshaPrayers)
      ..writeByte(11)
      ..write(obj.qazaCalculated);
  }
}
