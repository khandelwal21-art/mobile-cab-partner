import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobilecabpartnerr/controller/customer_detail_controller.dart';
import 'package:mobilecabpartnerr/controller/all_booking_controller.dart';
import 'package:mobilecabpartnerr/routes/app_pages.dart';
import '../widgets/action_button_widget.dart';
import '../widgets/customer_detail_widget.dart'; // optional if you want buttons

class BuildCustomerDetailScreen extends StatelessWidget {
  final Map<String, String> args = Get.arguments as Map<String, String>;
  late final String bookingId = args['booking_id']!;

  final CustomerDetailController controller = Get.put(CustomerDetailController());
  final AllBookingsController bookingsController = Get.put(AllBookingsController());

  bool _isFirstBuild = false;

  @override
  Widget build(BuildContext context) {
    // fetch customer details only on first build
    if (!_isFirstBuild) {
      _isFirstBuild = true;
      controller.fetchCustomerDetails(bookingId);
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back, color: Colors.black, size: 22),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Obx(() {
                  // show loader if data is still fetching
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // check if customer data is available
                  if (controller.customerData.isEmpty) {
                    return const Center(child: Text("No customer details available"));
                  }

                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        CustomerDetailCardWidget(
                          customerData: controller.customerData,
                        ),
                        // const SizedBox(height: 30),
                        //
                        // // OPTIONAL: Only show action buttons if driver is assigned and booking is verified
                        //   ActionButtonsWidget(
                        //     onVerify: () async {
                        //       await controller.submitCustomerDetails(bookingId);
                        //       bookingsController.fetchBookings();
                        //       Get.offAllNamed(Routes.mainScreen);
                        //     },
                        //     onCancel: () async {
                        //       // Optional: set status to available if canceled
                        //       bookingsController.updateBookingStatus(bookingId, "Available");
                        //       Get.offAllNamed(Routes.mainScreen);
                        //     },
                        //   ),
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
