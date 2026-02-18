import 'package:get/get.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _initialize();
  }

  Future<void> _initialize() async {
    await Future.delayed(const Duration(seconds: 3));

    // Initialize Gemini with the provided API Key
    Gemini.init(apiKey: 'AIzaSyCZxMKGhuLtE4lSh6aE2sHF6fDZL-KiqoE');

    Get.offNamed('/home');
  }
}
