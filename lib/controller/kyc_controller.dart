import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobilecabpartnerr/service/auth_service.dart';
import '../service/kyc_service.dart';

class KycController extends GetxController {
  final  kycService = Get.put(KycService());
  final auth = Get.find<AuthService>();
  int get userId => auth.userId;
  // Loading and error state
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;
  RxString kycPersonName = ''.obs; // Add this line
  // Text fields
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final cityController = TextEditingController();
  final addressController = TextEditingController();
  final pinController = TextEditingController();
  final panNoController = TextEditingController();
  final aadhaarNoController = TextEditingController();
  final drivingLicenseController = TextEditingController();
  final vehicleNumberController = TextEditingController();

  // Images picked
  Rx<File?> panFrontImage = Rx<File?>(null);
  Rx<File?> panBackImage = Rx<File?>(null);
  Rx<File?> aadhaarFrontImage = Rx<File?>(null);
  Rx<File?> aadhaarBackImage = Rx<File?>(null);
  Rx<File?> profileImage = Rx<File?>(null);

  var kycData = Rxn<Map<String, dynamic>>();
  // Set image pickers
  void setPanFrontImage(File? file) => panFrontImage.value = file;
  void setPanBackImage(File? file) => panBackImage.value = file;
  void setAadhaarFrontImage(File? file) => aadhaarFrontImage.value = file;
  void setAadhaarBackImage(File? file) => aadhaarBackImage.value = file;
  void setProfileImage(File? file) => profileImage.value = file;

  @override
  void onInit() {
    super.onInit();
    if (auth.isLoggedIn) {
      loadKyc();
    }
  }


  Future<void> loadKyc() async {
    await fetchKycDetails(userId);
  }

  Future<void> submitKyc(int userId) async {
    if (isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = '';
    if (userId <= 0) {
      Get.snackbar('Error', 'Invalid user ID. Please login again.');
      return;
    }
    try {
      await kycService.submitKyc(
        userId: userId,
        name: nameController.text.trim(),
        mobile: mobileController.text.trim(),
        city: cityController.text.trim(),
        address: addressController.text.trim(),
        pinCode: pinController.text.trim(),
        panNo: panNoController.text.trim(),
        aadhaarNo: aadhaarNoController.text.trim(),
        panFrontImage: panFrontImage.value,
        panBackImage: panBackImage.value,
        aadhaarFront: aadhaarFrontImage.value,
        aadhaarBack: aadhaarBackImage.value,
        profileImage: profileImage.value,
      );
      auth.updateKycStatus("completed");
      await fetchKycDetails(userId);
      Get.snackbar('Success', 'KYC submitted successfully');
      // Navigate or reset form as needed
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception:', '').trim());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchKycDetails(int userId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
        kycData.value = null;
      print('user-id=========$userId');

      final result = await kycService.fetchAllKycDetails();

      if (result == null) {
        errorMessage.value = 'Failed to load KYC details';
        print('No data received');
        return;
      }

      print('Data received: $result');

      if (result['status'] == true) {
        final data = result['data'];
        print(data.first);
        if (data is List) {
          final userKyc = data.firstWhere(
                (item) => item['user_id'].toString() == userId.toString(),
            orElse: () => null,
          );

          if (userKyc != null) {
            kycData.value = Map<String, dynamic>.from(userKyc);
            print('User KYC data: $kycData');
            kycPersonName.value = userKyc['name'] ?? '';
            print('User KYC data: $kycData');
          } else {
            errorMessage.value = 'No KYC records found for this user';
            print('No data for user $userId');
          }
        } else {
          errorMessage.value = 'No KYC records found';
          print('No data in list');
        }
      } else {
        errorMessage.value = (result['message'] ?? 'KYC not found').toString();
        print('Error message: ${errorMessage.value}');
      }
    } catch (e) {
      errorMessage.value = 'Error loading KYC details: $e';
      print('Exception: $e');
    } finally {
      isLoading.value = false;
    }
  }

}
