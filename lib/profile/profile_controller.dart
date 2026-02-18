import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lite_storage/lite_storage.dart';

class ProfileController extends GetxController {
  final isDarkMode = Get.isDarkMode.obs;

  @override
  void onInit() {
    super.onInit();
    final savedMode = LiteStorage.read('theme_mode');
    if (savedMode != null) {
      isDarkMode.value = savedMode == 'dark';
    }
  }

  void toggleTheme() {
    isDarkMode.toggle();
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
    LiteStorage.write('theme_mode', isDarkMode.value ? 'dark' : 'light');
  }
}
