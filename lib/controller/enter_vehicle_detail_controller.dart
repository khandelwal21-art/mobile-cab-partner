import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobilecabpartnerr/controller/transaction_controller.dart';
import 'package:mobilecabpartnerr/controller/wallet_controller.dart';
import 'package:mobilecabpartnerr/routes/app_pages.dart';
import '../screens/booking_list/test_screen.dart';
import '../service/auth_service.dart';
import '../service/enter_vehicle_detail_services.dart';
import 'all_booking_controller.dart';

class EnterVehicleDetailController extends GetxController
{
  final EnterVehicleDetailService _service = EnterVehicleDetailService();

  final AllBookingsController controller=Get.find();

  RxBool isLoading = false.obs;
  // Text controllers (change names based on your form fields)
  final driverNameController = TextEditingController();
  final driverNumberController = TextEditingController();
  final driverPhoneController = TextEditingController();
  final gadiNumberController = TextEditingController();
  final bookingIdController = TextEditingController();

  // Rx for files
  Rx<File?> vehiclePhoto = Rx<File?>(null);
  Rx<File?> driverLicense = Rx<File?>(null);
  Rx<File?> registrationCertificate = Rx<File?>(null);
  RxString currentDriverNumber = ''.obs;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage(int type) async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      File file = File(picked.path);
      if (type == 0) vehiclePhoto.value = file;
      else if (type == 1) driverLicense.value = file;
      else if (type == 2) registrationCertificate.value = file;
    }
  }

  String generateDriverNumber() {
    if (currentDriverNumber.value.isNotEmpty) {
      // Already generated and stored, return it
      return currentDriverNumber.value;
    }
    final random = Random();
    int num = 100000 + random.nextInt(900000);
    final driverNum = "DL$num";
    currentDriverNumber.value = driverNum;
    return driverNum;
  }

  void resetForm() {
    driverNameController.clear();
    driverNumberController.clear();
    driverPhoneController.clear();
    gadiNumberController.clear();

    vehiclePhoto.value = null;
    driverLicense.value = null;
    registrationCertificate.value = null;
  }

  Future<void> submitDriverDetails(int userId,String bookingId) async {
    if (isLoading.value) return;
    isLoading.value = true;

    try {

// 2️⃣ Fetch booking details
      final allBookings = await controller.fetchAllBookings();
      final booking = allBookings.firstWhere(
            (b) => b.bookingId == bookingId,
        orElse: () => throw Exception("Booking not found"),
      );
      final commission = booking.commission ;
      final driverId = Get.find<AuthService>().userId;
      final driverBalance = await Get.find<WalletController>().getWalletBalance(driverId);

      if (driverBalance < commission) {
        //  Not enough balance, redirect to wallet
        Get.snackbar(
          "Insufficient Balance",
          "Your balance is less than the commission. Please add money.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );

        Get.to(() => WalletTestScreen());
        return;
      }
      await _service.submitDriverDetails(
        userId: userId,
        driverName: driverNameController.text.trim(),
        driverNumber: generateDriverNumber(),
        driverPhone: driverPhoneController.text.trim(),
        gadiNumber: gadiNumberController.text.trim(),
        bookingId: bookingId,
        vehiclePhoto: vehiclePhoto.value,
        driverLicense: driverLicense.value,
        registrationCertificate: registrationCertificate.value,
      );

      Get.snackbar("Success", "Driver details submitted successfully");
       resetForm();
      Get.find<TransactionController>().loadTransactions();
      controller.fetchBookings();
      Get.offAllNamed(Routes.mainScreen);

    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
