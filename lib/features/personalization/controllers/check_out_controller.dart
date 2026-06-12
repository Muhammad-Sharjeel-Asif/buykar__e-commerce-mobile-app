import 'package:get/get.dart';

class BCheckOutController extends GetxController {
  static BCheckOutController get instance => Get.find();

  final RxString selectedPaymentMethod = 'Cash on delivery'.obs;

  void selectPaymentMethod(String method) {
    selectedPaymentMethod.value = method;
  }
}
