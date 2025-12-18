import 'package:get/get.dart';
import 'package:mobilecabpartnerr/service/wallet_service.dart';
import 'package:mobilecabpartnerr/service/auth_service.dart';

class TransactionController extends GetxController {
  final WalletService walletService = Get.find();
  final AuthService auth = Get.find();

  var isLoading = false.obs;
  RxList transactions = [].obs;

  int get userId => auth.userId;

  @override
  void onInit() {
    super.onInit();
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    try {
      isLoading(true);

      final response = await walletService.getAllTransactions(userId);
      final userTransactions = response.where((txn) {
        return txn['user_id'].toString() == userId.toString();
      }).toList();

      transactions.value = userTransactions;

    } catch (e) {
      print("Error loading transactions: $e");
      transactions.clear();
    } finally {
      isLoading(false);
    }
  }
}
