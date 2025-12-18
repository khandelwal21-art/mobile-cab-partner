import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/wallet_controller.dart';

class WalletTestScreen extends StatelessWidget {
  final WalletController walletController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:const  Text('Wallet Test', style: TextStyle(color: Colors.deepOrange)),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Current Balance
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue, width: 2),
              ),
              child: Obx(() => Column(
                children: [
                 const Text('Current Balance:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text(
                    '₹${walletController.walletBalance.value.toStringAsFixed(2)}',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue.shade700),
                  ),
                ],
              )),
            ),
           const  SizedBox(height: 30),

            // Add Money Buttons
            ElevatedButton(
              onPressed: () => walletController.addMoney(100),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding:const  EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Add ₹100', style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => walletController.addMoney(500),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text('Add ₹500', style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => walletController.addMoney(1000),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text('Add ₹1000', style: TextStyle(fontSize: 18, color: Colors.white)),
            ),

            SizedBox(height: 30),

            // Reload Button
            ElevatedButton(
              onPressed: () => walletController.loadWallet(),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
              child: Text('Reload Balance'),
            ),
          ],
        ),
      ),
    );
  }
}
