import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mobilecabpartnerr/constants/my_string_constants.dart';
import 'package:mobilecabpartnerr/controller/subscription_controller.dart';
import 'package:mobilecabpartnerr/controller/transaction_controller.dart';
import 'package:mobilecabpartnerr/controller/wallet_controller.dart';
import 'package:mobilecabpartnerr/service/auth_service.dart';
import 'package:mobilecabpartnerr/service/loginService.dart';

import '../model/user.dart';
import '../screens/main_screen.dart';

class LoginController extends GetxController {
  final LoginService loginService = Get.find();

  late final WalletController walletController;
  late final SubscriptionController subscriptionController;
  late final TransactionController transactionController;
  late final AuthService auth;

  RxBool isLoading = false.obs;
  final RxnString kycStatus = RxnString();
  var isLoggedIn = false.obs;
  final RxInt userId = 0.obs;
  final RxString errorMessage = ''.obs;
  Rx<User?> loggedInUser = Rx<User?>(null);

  final TextEditingController numberController = TextEditingController();

  //initializing get storage

  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    walletController = Get.find<WalletController>();
    subscriptionController = Get.find<SubscriptionController>();
    transactionController = Get.find<TransactionController>();
    auth = Get.find<AuthService>();
  }

  Future<void> loginWithPhone(String phone) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      await loginService.loginWithPhone(phone);

    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar(
          MyStringConstants.errorText, errorMessage.value, snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loginCheck(String otp) async {
    try {
      Get.dialog(const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,);
      errorMessage.value = '';
      final result = await loginService.loginCheckWithOtp(
          numberController.text, otp);
      loggedInUser.value = User.fromJson(result['user']);

      print(loggedInUser.value);

      int id = loggedInUser.value!.id;
      String kyc = loggedInUser.value!.kyc ?? "";
      String token = result['token'];      // ✅ Save login state
      box.write("isLoggedIn", true);
      box.write("userId", id);
      box.write("phone", numberController.text);
      box.write("kycStatus", kyc);
      box.write("authToken", token);
      // Reload data in controllers

      await walletController.loadWallet();
      await subscriptionController.getAllSubscription();
      await subscriptionController.loadUserSubscriptions();
      await transactionController.loadTransactions();
      Get.snackbar('Success ', 'Login Success full',
          snackPosition: SnackPosition.BOTTOM);
      // Redirect to home
      Get.offAll(() =>  MainScreen());
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar(
          MyStringConstants.errorText, errorMessage.value, snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }


}