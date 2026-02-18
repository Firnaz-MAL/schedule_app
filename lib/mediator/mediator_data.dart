part of 'mediator.dart';

class MediatorData implements IMediatorData {
  @override
  List<Map<String, dynamic>> get agendaItems {
    final data = LiteStorage.read('agendas');
    if (data == null) return [];
    return List<Map<String, dynamic>>.from(data);
  }

  @override
  void addAgendaItem(Map<String, dynamic> item) {
    final list = agendaItems;
    list.add(item);
    LiteStorage.write('agendas', list);
  }

  @override
  void removeAgendaItem(int id) {
    final list = agendaItems;
    list.removeWhere((element) => element['id'] == id);
    LiteStorage.write('agendas', list);
  }
}
