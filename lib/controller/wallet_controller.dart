import 'package:get/get.dart';
import '../service/wallet_service.dart';
import '../service/auth_service.dart';

class WalletController extends GetxController {
  final WalletService walletService = Get.find();
  final AuthService auth = Get.find();


  RxDouble walletBalance = 0.0.obs;
  RxList transactions = [].obs;
  RxBool isLoading = false.obs;

  // For loading other user's wallet (driver)
  RxDouble otherUserWalletBalance = 0.0.obs;
  RxList otherUserTransactions = [].obs;


  @override
  void onInit() {
    super.onInit();
    loadWallet();
  }

  /// Fetch wallet transactions & calculate balance
  Future<void> loadWallet() async {
    isLoading.value = true;

    final data = await walletService.getAllTransactions(auth.userId);
    final userTransactions = data.where((txn) => txn['user_id'].toString() == auth.userId.toString()).toList();
    userTransactions.sort((a, b) {
      return int.parse(a['id'].toString())
          .compareTo(int.parse(b['id'].toString()));
    });
    transactions.value = userTransactions;

    if (userTransactions.isEmpty) {
      walletBalance.value = 0.0;
    } else {
      // last transaction balance = latest wallet balance
      walletBalance.value =
          double.tryParse(userTransactions.last["balance"].toString()) ?? 0.0;    }

    isLoading.value = false;
  }

  /// Add money to wallet
  Future<void> addMoney(double amount) async {
    double newBalance = walletBalance.value + amount;

    final payload = {
      "booking_id": "15",
      "user_id": auth.userId.toString(),
      "description": "Wallet Top-up",
      "credit": amount.toString(),
      "debit": "0",
      "balance": newBalance.toString(),
    };

    final success = await walletService.addTransaction(payload);
    print("Add transaction success? $success");
    if (success) {
      await loadWallet();
      Get.snackbar("Success", "Amount added successfully");
    }

  }

  /// Generic transaction method (for both add & deduct)
  Future<bool> addTransaction(Map<String, dynamic> payload, {
    bool autoRefresh = true,  // 👈 default true for old usages
  }) async {
    final success = await walletService.addTransaction(payload);
    if (success && autoRefresh) {
      await loadWallet();   // 👈 Only refresh creator wallet by default
    }

    return success;
  }

  Future<double> getWalletBalance(int userId) async {
    final data = await walletService.getAllTransactions(userId);
    final userTransactions = data.where((txn) => txn['user_id'].toString() == userId.toString()).toList();
    userTransactions.sort((a, b) {
      return int.parse(a['id'].toString()).compareTo(int.parse(b['id'].toString()));
    });

    if (userTransactions.isEmpty) {
      return 0.0;
    } else {
      return double.tryParse(userTransactions.last["balance"].toString()) ?? 0.0;
    }
  }

  /// Generic loader
  Future<void> loadWalletByUserId(int userId) async {
    final data = await walletService.getAllTransactions(userId);

    final userTxns = data
        .where((txn) => txn['user_id'].toString() == userId.toString())
        .toList();

    userTxns.sort((a, b) =>
        int.parse(a["id"].toString()).compareTo(int.parse(b["id"].toString())));

    otherUserTransactions.value = userTxns;

    if (userTxns.isEmpty) {
      otherUserWalletBalance.value = 0.0;
    } else {
      otherUserWalletBalance.value =
          double.tryParse(userTxns.last["balance"].toString()) ?? 0.0;
    }

    otherUserWalletBalance.refresh();
    otherUserTransactions.refresh();
  }


}
