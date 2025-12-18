import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../service/auth_service.dart';
class WalletService extends GetxService {
  final AuthService auth = Get.find();


  final String baseUrl = "https://mobilecabpartner.com/api";

  Map<String, String> getHeaders() {
     final token = auth.token;
    return {
      "Content-Type": "application/json",
      "Accept": "application/json",
      "Authorization": "Bearer $token",
    };
  }

  /// -------------------------
  /// GET ALL TRANSACTIONS
  /// -------------------------
  Future<List<dynamic>> getAllTransactions(int userId) async {
    final url = Uri.parse("$baseUrl/all_transaction");

    final response = await http.post(
      url,
      headers: getHeaders(),
      body: jsonEncode({"user_id": userId}),
    );
    print("🔍 WALLET API RESPONSE: ${response.body}");
    final data = jsonDecode(response.body);

    if (data["status"] == true) {
      return data["data"];
    }

    return [];
  }

  /// -------------------------
  /// ADD / UPDATE TRANSACTION
  /// -------------------------
  Future<bool> addTransaction(Map<String, dynamic> payload) async {
    final url = Uri.parse("$baseUrl/add_update_transaction");

    final response = await http.post(
      url,
      headers: getHeaders(),
      body: jsonEncode(payload),
    );

    final data = jsonDecode(response.body);
print(data);
    return data["status"] == true;
  }

  /// NEW FUNCTION (Fix for your second error)
  Future<double> getWalletBalanceForUser(int userId) async {
    final data = await getAllTransactions(userId);

    if (data.isEmpty) return 0.0;

    data.sort((a, b) =>
        int.parse(a["id"].toString()).compareTo(int.parse(b["id"].toString())));

    return double.tryParse(data.last["balance"].toString()) ?? 0.0;
  }
}
