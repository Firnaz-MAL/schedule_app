import 'package:get/get.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import '../agenda/agenda_controller.dart';

class SummaryController extends GetxController {
  final summary = "".obs;
  final isLoading = false.obs;

  Future<void> generateSummary() async {
    final agendaController = Get.find<AgendaController>();
    final agendas = agendaController.agendas;

    if (agendas.isEmpty) {
      summary.value =
          "You don't have any agendas yet. Add some to get a motivational summary!";
      return;
    }

    isLoading.value = true;
    try {
      final prompt = _buildPrompt(agendas);
      final response = await Gemini.instance.prompt(
        parts: [Part.text(prompt)],
      );
      summary.value = response?.output ?? "Gagal mendapatkan respon AI";
    } catch (e) {
      summary.value = "Error: $e";
    } finally {
      isLoading.value = false;
    }
  }

  String _buildPrompt(List<Map<String, dynamic>> agendas) {
    final titles = agendas.map((a) => a['title']).join(', ');
    return "Tolong rangkum agenda saya berikut ini menjadi teks motivasi singkat dan penuh semangat: $titles";
  }
}
