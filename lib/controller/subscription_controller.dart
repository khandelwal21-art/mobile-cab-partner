import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobilecabpartnerr/controller/transaction_controller.dart';
import 'package:mobilecabpartnerr/controller/wallet_controller.dart';
import 'package:mobilecabpartnerr/model/subscription_plan_model.dart';
import 'package:mobilecabpartnerr/service/auth_service.dart';
import 'package:mobilecabpartnerr/service/subscription_model_service.dart';

class SubscriptionController extends GetxController {
  final SubscriptionModelService _service = Get.find();
  final WalletController wallet = Get.find();
  final AuthService auth = Get.find();
  int get userId => auth.userId;
  var selectedIndex = (-1).obs;
  var selectedPlan = Rxn<SubscriptionPlanModel>();
  var subscriptions = <SubscriptionPlanModel>[].obs;
  RxList previousSubscriptions = [].obs;
  RxList userSubscriptions = [].obs;
  RxMap activeSubscription = RxMap();
  var isLoading = false.obs;
  var errorMessage = "".obs;

  final List<String> defaultFeatures = [
    "Unlimited clients and projects",
    "Invoices and payment",
    "Proposals and contract",
    "Priority customer support",
  ];

  @override
  void onInit() {
    super.onInit();
    getAllSubscription();
    loadUserSubscriptions();
  }

  void clearSubscriptionData() {
    selectedIndex.value = -1;
    selectedPlan.value = null;
    subscriptions.clear();
    previousSubscriptions.clear();
    userSubscriptions.clear();
    activeSubscription.clear();
    errorMessage.value = '';
  }

  void selectPlan(int index) {
    selectedIndex.value = index;
  }

  /// ----------------------------------------------------------
  /// PURCHASE SUBSCRIPTION
  /// ----------------------------------------------------------
  Future<void> purchaseSubscription(SubscriptionPlanModel plan) async {
    Get.dialog(
         const Center(child: CircularProgressIndicator()), barrierDismissible: false);

    if (wallet.walletBalance.value < plan.offerPrice) {
      Get.back();
      Get.snackbar("Error", "Insufficient wallet balance");
      return;
    }

    /// 1. Deduct amount
    double newBalance = wallet.walletBalance.value - plan.offerPrice;

    final transactionPayload = {
      "booking_id": "15",
      "user_id": auth.userId.toString(),
      "description": "Purchased Subscription - ${plan.subscriptionType}",
      "credit": "0",
      "debit": plan.offerPrice.toString(),
      "balance": newBalance.toString(),
    };

    bool deductSuccess = await wallet.addTransaction(transactionPayload);

    if (!deductSuccess) {
      Get.back();
      Get.snackbar("Error", "Failed to deduct wallet balance");
      return;
    }

    DateTime now = DateTime.now();
    String activeDate = now.toIso8601String().split("T").first;

    DateTime expiryDate = _calculateExpiryDate(now, plan.subscriptionType);
    String expiryDateStr = expiryDate.toIso8601String().split("T").first;

    /// 2. SUBSCRIPTION API CALL
    final payload = {
      "user_id": userId,
      "subscription_type": plan.subscriptionType,
      "status": plan.status,
      "active_date": activeDate,
      "expiry_date": expiryDateStr,
      "price": plan.price,
      "offer_price": plan.offerPrice,
    };

    final result = await _service.addSubscriptionPackage(payload);

    if (result != null && result["status"] == true) {
      await wallet.loadWallet();
      await loadUserSubscriptions();

      // 🔥 THIS WILL UPDATE THE UI
      Get.find<TransactionController>().loadTransactions();
      Get.back();
      Get.snackbar("Success", "${plan.subscriptionType} purchased successfully!",
          backgroundColor: Colors.green, colorText: Colors.white);
    } else {
      Get.back();
      Get.snackbar("Error", "Subscription purchase failed. Wallet deducted.");
    }
  }

  /// ----------------------------------------------------------
  /// FETCH ALL SUBSCRIPTIONS
  /// ----------------------------------------------------------
  Future<void> getAllSubscription() async {
    try {
      isLoading.value = true;
      errorMessage.value = "";

      final result = await _service.getAllSubscriptions();

      if (result.isEmpty) {
        errorMessage.value = 'No subscriptions found';
      }

      subscriptions.value = result;
    } catch (e) {
      errorMessage.value = 'Error fetching subscriptions: $e';
      subscriptions.clear();
    } finally {
      isLoading.value = false;
    }
  }

  /// ----------------------------------------------------------
  /// LOAD USER SUBSCRIPTIONS & CHECK ACTIVE PLAN
  /// ----------------------------------------------------------
  Future<void> loadUserSubscriptions() async {
    isLoading.value = true;

    final result = await _service.fetchAllSubscriptions();

    if (result == null || result['status'] != true) {
      isLoading.value = false;
      return;
    }

    final List allSubs = result['data'];

    /// Filter only user's subscriptions
    final List userSubs = allSubs
        .where((item) => item['user_id'].toString() == userId.toString())
        .toList();

    userSubscriptions.value = userSubs;

    activeSubscription.value = {};
    previousSubscriptions.clear();

    DateTime today = DateTime.now();

    for (var item in userSubs) {
      String expiry = item['expiry_date'] ?? "";
      DateTime? expiryDate =
      expiry.isNotEmpty ? DateTime.tryParse(expiry) : null;

      if (expiryDate != null && expiryDate.isAfter(today)) {
        activeSubscription.value = item;
      } else {
        previousSubscriptions.add(item);
      }
    }

    isLoading.value = false;
  }

  /// ----------------------------------------------------------
  /// CHECK ACTIVE SUBSCRIPTION
  /// ----------------------------------------------------------
  Future<bool> hasActiveSubscription() async {
    await loadUserSubscriptions();
    return activeSubscription.isNotEmpty;
  }

  /// ----------------------------------------------------------
  /// MAIN VALIDATION LOGIC (KYC + SUBSCRIPTION)
  /// ----------------------------------------------------------
  Future<bool> canPerformBookingActions() async {
    final kyc = auth.kycStatus.toLowerCase();

    // 1. Check KYC
    if (kyc != "completed") {
      Get.snackbar(
        "KYC Required",
        "Please complete your KYC before continuing.",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return false;
    }

    // 2. Check Subscription
    bool isActive = await hasActiveSubscription();
    if (!isActive) {
      Get.snackbar(
        "Subscription Required",
        "Please purchase an active subscription.",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return false;
    }

    return true;
  }

  /// ----------------------------------------------------------
  /// EXPIRY DATE CALCULATOR
  /// ----------------------------------------------------------
  DateTime _calculateExpiryDate(DateTime start, String type) {
    String t = type.toLowerCase();

    if (t.contains("1 day") || t.contains("daily")) {
      return start.add(Duration(days: 1));
    } else if (t.contains("1 month") || t.contains("monthly")) {
      return start.add(Duration(days: 30));
    } else if (t.contains("3 month") || t.contains("quarter")) {
      return start.add(Duration(days: 90));
    } else if (t.contains("6 month") || t.contains("half")) {
      return start.add(Duration(days: 180));
    } else if (t.contains("year") || t.contains("12 month")) {
      return start.add(Duration(days: 365));
    }

    return start.add(Duration(days: 30));
  }
}
