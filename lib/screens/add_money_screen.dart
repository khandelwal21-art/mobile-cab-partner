import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:razorpay_flutter/razorpay_flutter.dart';

import '../controller/kyc_controller.dart';
import '../controller/subscription_controller.dart';
import '../controller/wallet_controller.dart';
import '../service/auth_service.dart';

class AddMoneyScreen extends StatefulWidget {
  const AddMoneyScreen({super.key});

  @override
  State<AddMoneyScreen> createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends State<AddMoneyScreen> {
  late Razorpay razorpay;
  final TextEditingController amountController = TextEditingController();
  final KycController kycController = Get.find<KycController>();
  final AuthService auth = Get.find<AuthService>();
  final SubscriptionController subscriptionController = Get.find<SubscriptionController>();
  final WalletController walletController = Get.find<WalletController>();
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    razorpay = Razorpay();
    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void dispose() {
    razorpay.clear();
    amountController.dispose();
    super.dispose();
  }

  // void _handlePaymentSuccess(PaymentSuccessResponse response) async {
  //   // Payment ID received - now verify on backend
  //   var verifyResponse = await http.post(
  //     Uri.parse('https://yourdomain.com/api/verify_payment.php'),
  //     headers: {'Content-Type': 'application/json'},
  //     body: {
  //       'razorpay_order_id': response.orderId,
  //       'razorpay_payment_id': response.paymentId,
  //       'razorpay_signature': response.signature,
  //       'amount': amountController.text,
  //       'userId': auth.userId,
  //       'user_name': kycController.kycPersonName.value.trim(),
  //       'mobile': kycController.kycData.value?['mobile']?.toString().trim() ?? '',
  //       'timestamp': DateTime.now().toIso8601String(),
  //     },
  //   );
  //
  //   var result = jsonDecode(verifyResponse.body);
  //
  //   if (result['success'] == true) {
  //     walletController.addMoney(double.parse(amountController.text));
  //     Get.snackbar('Success', 'Amount added Successfully  ');
  //     Get.back();
  //   } else {
  //     Get.snackbar('Failed', 'Payment not verified ');
  //   }
  // }
  void _handlePaymentSuccess(PaymentSuccessResponse response) async {

    print("✅ PAYMENT SUCCESS");
    print("Full Response Object: $response");
    print('user id ${auth.userId}');
    print('user-name ${kycController.kycPersonName.value.trim()}');
    print('amount ${amountController.text}');
    print("paymentId => ${response.paymentId}");
    print("paymentId => ${response.data}"); 

    print("orderId   => ${response.orderId}");
    print("signature => ${response.signature}");

    final double amount = double.parse(amountController.text.trim());

    /// 🔥 UPDATE WALLET LOCALLY
    await walletController.addMoney(amount);

    Get.snackbar(
      'Payment Successful',
      '''
Payment ID: ${response.paymentId}
Amount: ₹$amount
Wallet updated successfully
''',
      duration: const Duration(seconds: 6),
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    Get.back();
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    Get.snackbar('Error', 'Payment failed: ${response.message}');
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    Get.snackbar('External Wallet', 'Payment via ${response.walletName}');
  }

  // Future<void> _createOrderAndPay() async {
  //   final amountText = amountController.text.trim();
  //   if (amountText.isEmpty || double.tryParse(amountText) == null || double.parse(amountText) <= 0) {
  //     Get.snackbar('Error', 'Enter a valid amount');
  //     return;
  //   }
  //
  //   setState(() => isLoading = true);
  //
  //   try {
  //     // Call your backend to create order
  //     final response = await http.post(
  //       Uri.parse('https://mobilecabpartner.com/api/create_razorpay_order'),
  //       headers: {'Content-Type': 'application/json'},
  //       body: jsonEncode({
  //         'amount': double.parse(amountText),
  //         'user_id': auth.userId,
  //       }),
  //     );
  //
  //     if (response.statusCode != 200) throw Exception('Order creation failed');
  //
  //     final data = jsonDecode(response.body);
  //     final orderId = data['order_id'];
  //
  //     var options = {
  //       'key': 'rzp_test_hiJHmpYgui2cUJ', // CHANGE TO LIVE KEY LATER
  //       'amount': (double.parse(amountText) * 100).toInt(),
  //       'name': 'MobileCabPartner',
  //       'order_id': orderId,
  //       'description': 'Add money to wallet',
  //       'prefill': {
  //         'contact': _formatIndianPhone(kycController.kycData.value?['mobile']?.toString()),
  //         'name': kycController.kycPersonName.value.trim().isEmpty
  //             ? 'Driver'
  //             : kycController.kycPersonName.value.trim(),        },
  //       'theme': {'color': '#FF7F50'},
  //       'retry': {'enabled': true, 'max_count': 4},
  //     };
  //
  //     razorpay.open(options);
  //   } catch (e) {
  //     Get.snackbar('Error', 'Failed to initiate payment: $e');
  //   } finally {
  //     setState(() => isLoading = false);
  //   }
  // }
  void _payWithoutOrderId() {
    final amountText = amountController.text.trim();

    if (amountText.isEmpty ||
        double.tryParse(amountText) == null ||
        double.parse(amountText) <= 0) {
      Get.snackbar('Error', 'Enter valid amount');
      return;
    }

    var options = {
      'key': 'rzp_test_hiJHmpYgui2cUJ', // test key
      'amount': (double.parse(amountText) * 100).toInt(),
      'currency': 'INR',
      'name': 'MobileCabPartner',
      'description': 'Add money to wallet',
      'prefill': {
        'contact': _formatIndianPhone(
          kycController.kycData.value?['mobile']?.toString(),
        ),
        'name': kycController.kycPersonName.value.trim().isEmpty
            ? 'User'
            : kycController.kycPersonName.value.trim(),
      }, 'config': {
        'display': {
          'blocks': {
            'upi': {
              'name': 'Pay using UPI',
              'instruments': [
                {'method': 'upi', 'apps': ['google_pay', 'phonepe', 'paytm']}
              ]
            }
          },
          'sequence': ['block.upi']
        }
      },
      // 🔥 Force UPI flow
      'method': {
        'upi': true,
      },
      'retry': {'enabled': true, 'max_count': 2},
    };

    print('📤 RAZORPAY OPTIONS => $options');

    razorpay.open(options);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add Money',
          style: GoogleFonts.lato(
            color: Colors.deepOrange,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enter Amount',
              style: GoogleFonts.lato(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
           const  SizedBox(height: 10,),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Amount',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : _payWithoutOrderId,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Add Money',
                  style: GoogleFonts.lato(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}String _formatIndianPhone(String? phone) {
  if (phone == null || phone.isEmpty) return '';
  // Remove any existing +91, spaces, or leading zeros
  phone = phone.replaceAll(RegExp(r'[\s\+-]'), '').replaceFirst(RegExp(r'^0+'), '');
  if (phone.length == 10) {
    return '+91$phone';
  }
  return phone; // return as is if already formatted or invalid
}
