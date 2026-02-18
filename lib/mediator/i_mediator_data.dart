abstract class IMediatorData {
  List<Map<String, dynamic>> get agendaItems;
  void addAgendaItem(Map<String, dynamic> item);
  void removeAgendaItem(int id);
}
