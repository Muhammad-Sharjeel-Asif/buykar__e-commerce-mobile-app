import 'package:buykar/data/repository/address_repository.dart';
import 'package:buykar/data/repository/authentication_repository.dart';
import 'package:buykar/features/personalization/models/address_model.dart';
import 'package:buykar/features/utils/helpers/network_manager.dart';
import 'package:buykar/features/utils/popups/full_screen_loader.dart';
import 'package:buykar/features/utils/popups/snackbar_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BAddressController extends GetxController {
  static BAddressController get instance => Get.find();

  final RxBool isLoading = false.obs;

  final RxList<BAddressModel> addresses = <BAddressModel>[].obs;

  Rx<BAddressModel?> selectedAddress = Rx<BAddressModel?>(null);

  final _addressRepo = Get.put(BAddressRespository(), permanent: true);

  // Form fields for Add New Address screen
  final addressFormKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final streetController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final postalController = TextEditingController();
  final countryController = TextEditingController();

  @override
  void onInit() {
    if (BAuthenticationRepository.instance.currentUser != null) {
      fetchAddress();
    }
    super.onInit();
  }

  Future<void> fetchAddress() async {
    try {
      isLoading.value = true;
      final list = await _addressRepo.getAddress();
      addresses.assignAll(list);

      selectedAddress.value =
          list.firstWhereOrNull((a) => a.isDefault) ??
          (list.isNotEmpty ? list.first : null);
    } catch (e) {
      debugPrint('fetchAddress error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addNewAddress() async {
    try {
      if (!addressFormKey.currentState!.validate()) return;

      final isInternet = await BNetworkManager.instance.isConnected();
      if (!isInternet) {
        BSnackBarHelpers.warningSnackBar(title: 'No Internet Connection');
        return;
      }

      BFullScreenLoader.openLoadingDialog('Saving Address...');

      final address = BAddressModel(
        id: '',
        name: nameController.text.trim(),
        phoneNumber: phoneController.text.trim(),
        street: streetController.text.trim(),
        city: cityController.text.trim(),
        state: stateController.text.trim(),
        postalCode: postalController.text.trim(),
        country: countryController.text.trim(),
        isDefault: addresses.isEmpty,
      );

      await _addressRepo.addAddress(address);
      addresses.add(address);

      if (address.isDefault) selectedAddress.value = address;

      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.successSnackBar(title: 'Address Saved Successfully');

      _clearFormFields();

      Get.back();
    } catch (e) {
      BFullScreenLoader.stopLoading();
      BSnackBarHelpers.errorSnackBar(title: 'Error', message: e.toString());
    }
  }

  Future<void> selectAddress(BAddressModel address) async {
    try {
      selectedAddress.value = address;
      await _addressRepo.updateAddress(address.id);
      // Refresh the list so isDefault ticks move to the right card
      await fetchAddress();
    } catch (e) {
      BSnackBarHelpers.errorSnackBar(
        title: 'Could not select address',
        message: e.toString(),
      );
    }
  }

  void _clearFormFields() {
    nameController.clear();
    phoneController.clear();
    streetController.clear();
    cityController.clear();
    stateController.clear();
    postalController.clear();
    countryController.clear();
  }
}
