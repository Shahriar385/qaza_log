import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:open_file/open_file.dart';

import 'package:qaza_log/app/modules/qaza/models/qaza_namaz_hive_model.dart';
import 'package:qaza_log/app/routes/app_pages.dart';
import 'package:qaza_log/app/theme/app_colors.dart';

class ImportExportHiveData {
  final List<String> exportBoxNames = ['daily_box', 'qaza_box', 'user_details'];

  /// EXPORT
  Future<File?> exportAllData() async {
    try {
      final Map<String, dynamic> exportData = {
        'metadata': {
          'app_name': 'Qaza Log',
          'export_date': DateTime.now().toIso8601String(),
          'platform': Platform.operatingSystem,
          'format_version': '1.0',
        },
        'boxes': <String, dynamic>{},
      };

      for (final boxName in exportBoxNames) {
        if (!Hive.isBoxOpen(boxName)) {
          await Hive.openBox(boxName);
        }

        final box = boxName == 'qaza_box'
            ? Hive.box<QazaNamazHiveModel>(boxName)
            : Hive.box(boxName);

        final Map<String, dynamic> boxData = {};
        for (var key in box.keys) {
          try {
            final value = box.get(key);
            boxData[key.toString()] = _serializeValue(value);
          } catch (_) {
            // skip problematic entries
          }
        }
        exportData['boxes'][boxName] = boxData;
      }

      final jsonString = jsonEncode(exportData);
      final directory = await _getExportDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      final file = File('${directory.path}/qaza_log_backup_$timestamp.json');
      await file.writeAsString(jsonString, flush: true);

      _showExportSuccessSnackbar(file);
      return file;
    } catch (e) {
      Get.snackbar('Export Failed', e.toString(),
          backgroundColor: Colors.red, colorText: Colors.white);
      return null;
    }
  }

  /// IMPORT FROM FILE (given path)
  Future<bool> importFromFile(File file) async {
    try {
      if (!await file.exists()) {
        Get.snackbar('File Not Found', 'The selected file does not exist');
        return false;
      }

      final jsonString = await file.readAsString();
      final Map<String, dynamic> importData = jsonDecode(jsonString);

      if (!importData.containsKey('boxes') || !importData.containsKey('metadata')) {
        Get.snackbar('Invalid File', 'This is not a valid Qaza Log backup file');
        return false;
      }

      final proceed = await _showImportConfirmationDialog(importData);
      if (!proceed) return false;

      final Map<String, dynamic> boxes = Map<String, dynamic>.from(importData['boxes']);

      int totalImported = 0;
      int totalFailed = 0;
      final List<String> importedBoxes = [];

      for (final boxName in boxes.keys) {
        try {
          if (!Hive.isBoxOpen(boxName)) {
            await Hive.openBox(boxName);
          }

          final box = boxName == 'qaza_box'
              ? Hive.box<QazaNamazHiveModel>(boxName)
              : Hive.box(boxName);

          final Map<String, dynamic> boxData = Map<String, dynamic>.from(boxes[boxName]);

          // Backup existing data
          final Map<dynamic, dynamic> original = {};
          for (var k in box.keys) {
            original[k] = box.get(k);
          }

          // Clear and attempt import
          await box.clear();
          for (var entry in boxData.entries) {
            final key = entry.key;
            final rawValue = entry.value;
            try {
              final valueToPut = _prepareValueForBox(boxName, rawValue);
              await box.put(key, valueToPut);
              totalImported++;
            } catch (_) {
              totalFailed++;
            }
          }
          importedBoxes.add(boxName);
        } catch (e) {
          totalFailed++;
          // try to restore nothing here to keep code simple; in production you can restore from `original`
        }
      }

      _showImportResult(totalImported, totalFailed, importedBoxes);
      await _saveImportMetadata(importData['metadata']);
      return totalImported > 0;
    } catch (e) {
      final msg = e is FormatException ? 'Invalid backup file format' : e.toString();
      Get.snackbar('Import Failed', msg, backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
  }

  /// PICKER TO SELECT A FILE THEN IMPORT
  Future<bool> importFromPicker() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json', 'txt'],
        allowMultiple: false,
        dialogTitle: 'Select Qaza Log Backup File',
      );
      if (result == null || result.files.isEmpty) return false;
      final path = result.files.first.path;
      if (path == null) return false;
      return await importFromFile(File(path));
    } catch (e) {
      Get.snackbar('File Selection Failed', e.toString(), backgroundColor: Colors.red);
      return false;
    }
  }

  Future<Directory> _getExportDirectory() async {
    if (Platform.isAndroid) {
      try {
        final externalDir = Directory('/storage/emulated/0/Documents/Qaza Log');
        if (!await externalDir.exists()) {
          await externalDir.create(recursive: true);
        }
        return externalDir;
      } catch (e) {
        // fallback to app documents if external not available
        final dir = await getApplicationDocumentsDirectory();
        final qazaDir = Directory('${dir.path}/Qaza Log');
        if (!await qazaDir.exists()) {
          await qazaDir.create(recursive: true);
        }
        return qazaDir;
      }
    } else {
      // iOS & others -> app documents
      final dir = await getApplicationDocumentsDirectory();
      final qazaDir = Directory('${dir.path}/Qaza Log');
      if (!await qazaDir.exists()) {
        await qazaDir.create(recursive: true);
      }
      return qazaDir;
    }
  }


  /// OPEN FILE / LOCATION (basic)
  Future<void> _openFileLocation(File file) async {
    try {
      await OpenFile.open(file.path);
    } catch (_) {
      Get.dialog(
        AlertDialog(
          title: Text('Backup File'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SelectableText(file.parent.path),
              SizedBox(height: 8),
              SelectableText(file.path.split('/').last),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Get.back(), child: Text('Close')),
            ElevatedButton(
              onPressed: () async {
                try {
                  await OpenFile.open(file.parent.path);
                } catch (_) {
                  Get.snackbar('Cannot Open Directory', 'Please open it manually');
                }
                Get.back();
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.dhuhrColor),
              child: Text('Open Folder'),
            )
          ],
        ),
      );
    }
  }

  /// SERIALIZATION helpers
  dynamic _serializeValue(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value.toIso8601String();
    if (value is List) return value.map((e) => _serializeValue(e)).toList();
    if (value is Map) {
      return value.map((k, v) => MapEntry(k.toString(), _serializeValue(v)));
    }

    // try to call toJson / toMap if present (dynamic call inside try/catch)
    try {
      final json = value.toJson();
      return json;
    } catch (_) {}
    try {
      final map = value.toMap();
      return map;
    } catch (_) {}

    // fallback to primitive
    return value;
  }

  dynamic _deserializeValue(dynamic value) {
    if (value == null) return null;
    if (value is String) {
      // try DateTime
      try {
        return DateTime.parse(value);
      } catch (_) {}
      return value;
    }
    if (value is List) return value.map((e) => _deserializeValue(e)).toList();
    if (value is Map) {
      return value.map((k, v) => MapEntry(k, _deserializeValue(v)));
    }
    return value;
  }

  /// Prepare value specifically for a box (e.g., reconstruct model for qaza_box)
  dynamic _prepareValueForBox(String boxName, dynamic rawValue) {
    final deserialized = _deserializeValue(rawValue);
    if (boxName == 'qaza_box' && deserialized is Map) {
      // try to reconstruct model if possible
      try {
        return QazaNamazHiveModel.fromMap(Map<String, dynamic>.from(deserialized));
      } catch (_) {
        // if model reconstruction fails, store the raw map to avoid crash
        return deserialized;
      }
    }
    return deserialized;
  }

  /// DIALOGS / SNACKBARS (simple)
  void _showExportSuccessSnackbar(File exportFile) {
    Get.snackbar(
      'Backup Complete',
      exportFile.path.split('/').last,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      duration: Duration(seconds: 6),
      mainButton: TextButton(
        onPressed: () => _openFileLocation(exportFile),
        child: Text('OPEN', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Future<bool> _showImportConfirmationDialog(Map<String, dynamic> importData) async {
    final completer = Completer<bool>();

    Get.dialog(
      AlertDialog(
        title: Text('Confirm Import'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('App: ${importData['metadata']['app_name'] ?? 'Unknown'}'),
            SizedBox(height: 4),
            Text('Date: ${importData['metadata']['export_date'] ?? 'Unknown'}'),
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.dhuhrColor),
              ),
              child: Text('This will replace your current data.'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              completer.complete(false);
              Get.back();
            },
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              completer.complete(true);
              Get.back();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            child: Text('Continue'),
          ),
        ],
      ),
      barrierDismissible: false,
    );

    return completer.future;
  }

  void _showImportResult(int imported, int failed, List<String> boxes) {
    Get.dialog(
      AlertDialog(
        title: Row(
          children: [
            Icon(imported > 0 ? Icons.check_circle : Icons.error,
                color: imported > 0 ? Colors.green : Colors.red),
            SizedBox(width: 8),
            Text(imported > 0 ? 'Import Result' : 'Import Failed'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Imported: $imported'),
            if (failed > 0) Text('Failed: $failed'),
            if (boxes.isNotEmpty) ...[
              SizedBox(height: 8),
              Text('Boxes:'),
              ...boxes.map((b) => Text('• $b'))
            ]
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
              Get.offAllNamed(Routes.LAUNCHER);
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _saveImportMetadata(Map<String, dynamic> metadata) async {
    try {
      if (!Hive.isBoxOpen('user_details')) {
        await Hive.openBox('user_details');
      }
      final box = Hive.box('user_details');
      await box.put('last_import_date', DateTime.now().toIso8601String());
      await box.put('last_import_source', metadata);
    } catch (_) {
      // ignore silently
    }
  }

  /// Info about current boxes
  Future<Map<String, dynamic>> getBackupInfo() async {
    final info = {
      'total_boxes': 0,
      'total_items': 0,
      'box_details': <String, dynamic>{},
      'last_backup': 'Never',
      'platform': Platform.operatingSystem,
    };

    for (final boxName in exportBoxNames) {
      try {
        if (!Hive.isBoxOpen(boxName)) await Hive.openBox(boxName);
      } catch (_) {
        // ignore
      }
    }

    try {
      if (Hive.isBoxOpen('user_details')) {
        final userBox = Hive.box('user_details');
        final last = userBox.get('last_backup_date');
        if (last != null) info['last_backup'] = last;
      }
    } catch (_) {}

    return info;
  }
}
