import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/controller/kyc_controller.dart';
import 'package:mobilecabpartnerr/controller/subscription_controller.dart';
import 'package:mobilecabpartnerr/controller/transaction_controller.dart';

class LogoutButton extends StatelessWidget {
  LogoutButton({super.key});

  final KycController controller = Get.find();
  final TransactionController transactionController = Get.find();
  final SubscriptionController subscriptionController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              _showLogoutDialog();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout, color: Colors.red.shade700),
                  const SizedBox(width: 8),
                  Text(
                    'Logout',
                    style: GoogleFonts.lato(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Colors.red.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    Get.defaultDialog(
      title: "Confirm Logout",
      titleStyle: GoogleFonts.lato(
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),
      middleText: "Are you sure you want to logout?",
      middleTextStyle: GoogleFonts.lato(
        fontSize: 15,
      ),
      textConfirm: "Yes, Logout",
      textCancel: "Cancel",
      buttonColor: Colors.red,
      cancelTextColor: Colors.black,
      confirmTextColor: Colors.white,
      radius: 12,
      onConfirm: () {
        // Clear data
        GetStorage().erase(); // clears all stored values
        controller.kycData.value = null;
        transactionController.transactions.clear();
        subscriptionController.clearSubscriptionData();

        Get.back();
        Get.offAllNamed('/login');
      },
    );
  }
}
