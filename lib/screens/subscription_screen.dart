import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/controller/subscription_controller.dart';
import 'package:mobilecabpartnerr/routes/app_pages.dart';
import 'package:mobilecabpartnerr/screens/add_money_screen.dart';

import '../controller/wallet_controller.dart';
import 'booking_list/test_screen.dart';

class SubscriptionScreen extends StatelessWidget {
  final SubscriptionController controller = Get.find();
  final WalletController walletController = Get.find(); // Get WalletController

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.toNamed(Routes.mainScreen),
        ),
        title: Text(
          'Subscription',
          style: GoogleFonts.lato(
            color: const Color(0xFFFF7F50),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        /// USER HAS NO SUBSCRIPTIONS
        if (controller.userSubscriptions.isEmpty) {
          return _buildPurchasePlans();
        }

        /// USER HAS SUBSCRIPTIONS
        return _buildUserSubscriptionDetails();
      }),
    );
  }

  // ---------------------------------------------------------
  // SECTION 1 — USER HAS NO SUBSCRIPTION → Show Purchase Plans
  // ---------------------------------------------------------
  Widget _buildPurchasePlans() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Obx(() =>   _buildWalletBalanceCard(walletController.walletBalance.value)),
        const SizedBox(height: 20),
        Text("Choose a plan", style: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.bold)),

        const SizedBox(height: 10),

        ...List.generate(controller.subscriptions.length, (index) {
          final plan = controller.subscriptions[index];
          return Obx(() {
            final isSelected = controller.selectedIndex.value == index;
            return GestureDetector(
              onTap: () => controller.selectPlan(index),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: _buildSubscriptionCard(
                  duration: plan.subscriptionType,
                  price: plan.price,
                  offer_price: plan.offerPrice,
                  description: 'Active: ${plan.activeDate} - Expiry: ${plan.expiryDate}',
                  isCurrent: isSelected,
                  features: controller.defaultFeatures,
                ),
              ),
            );
          });
        }),

        const SizedBox(height: 20),

        // BUY BUTTON
        ElevatedButton(
          onPressed: () {
            if (controller.selectedIndex.value < 0) {
              Get.snackbar('Error', 'Please select a plan');
              return;
            }
            final plan = controller.subscriptions[controller.selectedIndex.value];
            controller.purchaseSubscription(plan);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF7F50),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text("Buy Subscription", style: TextStyle(color: Colors.white, fontSize: 16)),
        )
      ],
    );
  }

  // ---------------------------------------------------------
  // SECTION 2 — USER HAS SUBSCRIPTION → Show Active + History
  // ---------------------------------------------------------
  Widget _buildUserSubscriptionDetails() {
    final active = controller.activeSubscription;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Obx(() => _buildWalletBalanceCard(walletController.walletBalance.value)),
        const SizedBox(height: 20),

        // ACTIVE SUBSCRIPTION
        Text("Active Subscription", style: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),

        _buildSubscriptionCard(
          duration: active['subscription_type'] ?? '',
          price: double.tryParse(active['price'] ?? "0") ?? 0,
          offer_price: double.tryParse(active['offer_price'] ?? "0") ?? 0,
          description: "From ${active['active_date']}  to  ${active['expiry_date']}",
          isCurrent: true,
          features: controller.defaultFeatures,
        ),

        const SizedBox(height: 30),

        // HISTORY
        Text("Previous Subscriptions", style: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),

        ...controller.userSubscriptions.map((sub) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _buildSubscriptionCard(
              duration: sub['subscription_type'],
              price: double.tryParse(sub['price']) ?? 0,
              offer_price: double.tryParse(sub['offer_price']) ?? 0,
              description: "From ${sub['active_date']} - To ${sub['expiry_date']}",
              isCurrent: false,
              features: controller.defaultFeatures,
            ),
          );
        }),
      ],
    );
  }
}

// ---------------------------------------------------------
// REUSABLE CARDS BELOW
// ---------------------------------------------------------

Widget _buildWalletBalanceCard(double balance) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(Icons.account_balance_wallet_outlined, color: Colors.blue.shade900),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Wallet Balance", style: TextStyle(color: Colors.grey[600])),
                Text("₹ $balance",
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black)),

              ],
            ),
          ],
        ),
        ElevatedButton(
          onPressed: () => Get.to(()=>AddMoneyScreen()),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange.shade100,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: Text("Add Money", style: TextStyle(color: Colors.orange.shade700)),
        ),
      ],
    ),
  );
}

Widget _buildSubscriptionCard({
  required String duration,
  required double price,
  required double offer_price,
  required String description,
  required bool isCurrent,
  required List<String> features,
}) {
  return Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: isCurrent ? Colors.orange.shade50 : Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: isCurrent ? Colors.orange : Colors.grey.shade200, width: 1),
      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$duration Plan",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),

        const SizedBox(height: 5),

        Row(
          children: [
            Text("₹ $offer_price",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black)),
            const SizedBox(width: 10),
            Text("₹ $price",
                style: TextStyle(
                    decoration: TextDecoration.lineThrough, color: Colors.grey, fontWeight: FontWeight.w500)),
          ],
        ),

        const SizedBox(height: 8),

        Text(description, style: TextStyle(color: Colors.grey[700])),

        const SizedBox(height: 14),

        Text("Features", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ...features.map((f) => Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 18),
              const SizedBox(width: 6),
              Text(f),
            ],
          ),
        )),
      ],
    ),
  );
}
