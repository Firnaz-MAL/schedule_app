import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../mediator/mediator.dart';

class AgendaController extends GetxController {
  final agendas = <Map<String, dynamic>>[].obs;
  final titleController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _loadAgendas();
  }

  void _loadAgendas() {
    agendas.assignAll(Mediator.instance.data.agendaItems);
  }

  void saveAgenda() {
    if (titleController.text.isEmpty) return;

    final agenda = {
      'id': DateTime.now().millisecondsSinceEpoch,
      'title': titleController.text,
      'dateTime': DateTime.now().toIso8601String(),
    };

    Mediator.instance.data.addAgendaItem(agenda);
    titleController.clear();
    _loadAgendas();
    Get.back(); // Close bottom sheet
  }

  void deleteAgenda(int id) {
    Mediator.instance.data.removeAgendaItem(id);
    _loadAgendas();
  }
}
