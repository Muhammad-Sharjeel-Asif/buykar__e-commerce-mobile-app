import 'package:buykar/features/personalization/models/payment_method_model.dart';
import 'package:buykar/features/utils/constant/images.dart';
import 'package:get/get.dart';

class BPaymentMethodController extends GetxController {
  static BPaymentMethodController get instance => Get.find();

  final List<BPaymentMethodModel> methods = const [
    BPaymentMethodModel(
      id: 'cod',
      label: 'Cash on Delivery',
      image: BImages.codIcon,
    ),
    BPaymentMethodModel(
      id: 'visa',
      label: 'VISA',
      image: BImages.visa,
    ),
    BPaymentMethodModel(
      id: 'mastercard',
      label: 'Master Card',
      image: BImages.masterCard,
    ),
    BPaymentMethodModel(
      id: 'paypal',
      label: 'Paypal',
      image: BImages.paypal,
    ),
    BPaymentMethodModel(
      id: 'easypaisa',
      label: 'Easypaisa',
      image: BImages.easypaisaIcon,
    ),
  ];

  late final Rx<BPaymentMethodModel> selected = methods.first.obs;

  void selectMethod(BPaymentMethodModel method) {
    selected.value = method;
  }
}