import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class ThemeController extends GetxController {
  var isDark = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadTheme();
  }

  // Load theme from Hive
  void _loadTheme() async {
    final box = await Hive.openBox('user_preferences');
    isDark.value = box.get('isDarkMode', defaultValue: false);
    _applyTheme();
  }

  // Toggle theme
  Future<void> toggleTheme() async {
    isDark.value = !isDark.value;
    await _saveTheme();
    _applyTheme();
  }

  // Save theme to Hive
  Future<void> _saveTheme() async {
    final box = await Hive.openBox('user_preferences');
    await box.put('isDarkMode', isDark.value);
  }

  // Apply theme to app
  void _applyTheme() {
    Get.changeThemeMode(
      isDark.value ? ThemeMode.dark : ThemeMode.light,
    );
  }

  // Alternative methods if needed
  Future<void> setDarkMode() async {
    isDark.value = true;
    await _saveTheme();
    _applyTheme();
  }

  Future<void> setLightMode() async {
    isDark.value = false;
    await _saveTheme();
    _applyTheme();
  }
}