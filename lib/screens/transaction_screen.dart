import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobilecabpartnerr/controller/transaction_controller.dart';


class TransactionScreen extends StatelessWidget {
  final TransactionController controller = Get.put(TransactionController());

   TransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Transactions"),
        backgroundColor: Colors.orange,
      ),

      body: RefreshIndicator(
        onRefresh: () =>  controller.loadTransactions(),
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.transactions.isEmpty) {
            return const Center(child: Text("No transactions found"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: controller.transactions.length,
            itemBuilder: (context, index) {
              final tx = controller.transactions[index];

              bool isCredit = tx["credit"] != "0";

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 2,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: isCredit ? Colors.green : Colors.red,
                    child: Icon(
                      isCredit ? Icons.arrow_downward : Icons.arrow_upward,
                      color: Colors.white,
                    ),
                  ),

                  title: Text(
                    tx["description"] ?? "Transaction",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Date: ${tx["created_at"] ?? ""}"),
                      Text("Balance: ₹${tx["balance"] ?? "0"}"),
                    ],
                  ),

                  trailing: Text(
                    isCredit
                        ? "+ ₹${tx["credit"]}"
                        : "- ₹${tx["debit"]}",
                    style: TextStyle(
                      color: isCredit ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
