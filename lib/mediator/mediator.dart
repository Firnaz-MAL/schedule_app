import 'package:get/get.dart';
import 'package:lite_storage/lite_storage.dart';
import 'i_mediator.dart';
import 'i_mediator_data.dart';

part 'mediator_data.dart';

class Mediator implements IMediator {
  Mediator._();
  static final Mediator instance = Mediator._();

  IMediatorData get data => MediatorData();

  @override
  Future<void>? navigateTo(String routeName, {Object? arguments}) {
    return Get.toNamed(routeName, arguments: arguments);
  }
}
