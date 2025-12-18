import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobilecabpartnerr/controller/all_booking_controller.dart';
import 'package:mobilecabpartnerr/routes/app_pages.dart';
import '../controller/vehicle_detail_controller.dart';
import '../model/vehicle_driver.dart';
import '../widgets/action_button_widget.dart';
import '../widgets/detail_card_widget.dart';

class BuildVehicleDetailScreen extends StatelessWidget {
  final Map<String, String> args = Get.arguments as Map<String, String>;
  late final String bookingId = args['booking_id']!;
  final VehicleDetailController controller = Get.put(VehicleDetailController());
  final AllBookingsController bookingsController = Get.find<AllBookingsController>();
  @override
  Widget build(BuildContext context) {
    if (!_isFirstBuild) {
      _isFirstBuild = true;
      controller.fetchVehicleDetail(bookingId);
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
                  if (controller.vehicleDetail.value == null) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        DetailCardWidget(
                          vehicleDetail: controller.vehicleDetail.value!,
                        ),
                        const SizedBox(height: 30),
                        ActionButtonsWidget(
                          onVerify: () async {
                            await controller.verifyBooking(bookingId);
                            bookingsController.fetchBookings();
                            Get.offAllNamed(Routes.mainScreen);
                          },
                          onCancel: () async {
                            await controller.changeBookingStatus(bookingId, "Available");
                            bookingsController.fetchBookings();
                            Get.offAllNamed(Routes.mainScreen);
                          },
                        ),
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


  bool _isFirstBuild = false;
}
