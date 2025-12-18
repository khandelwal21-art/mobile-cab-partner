import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mobilecabpartnerr/controller/loginController.dart';
import '../controller/all_booking_controller.dart';
import '../widgets/buildTextField.dart';

class AddBookingScreen extends StatefulWidget {
  const AddBookingScreen({Key? key}) : super(key: key);

  @override
  State<AddBookingScreen> createState() => _AddBookingScreenState();
}

class _AddBookingScreenState extends State<AddBookingScreen> {
  final AllBookingsController controller = Get.find();
  final _formKey = GlobalKey<FormState>();

  String generateBookingId() {
    final rand = Random();
    final num = 100000 + rand.nextInt(900000);
    return '$num';
  }

  @override
  void initState() {
    super.initState();
    if (controller.tripTypeController.text.isEmpty) {
      controller.tripTypeController.text = "One Way";
    }
    if (controller.vehicleTypeController.text.isEmpty) {
      controller.vehicleTypeController.text = "SUV";
    }
    controller.bookingIdController.text = generateBookingId();
  }

  // ⏳ DATE PICKER
  Future<void> pickDate(TextEditingController dateController) async {
    DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
      initialDate: DateTime.now(),
    );

    if (picked != null) {
      dateController.text = picked.toString().split(" ")[0]; // YYYY-MM-DD
    }
  }

  // ⏰ TIME PICKER
  Future<void> pickTime(TextEditingController controller, BuildContext context) async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      final now = DateTime.now();

      // Convert TimeOfDay → DateTime
      final dt = DateTime(now.year, now.month, now.day, picked.hour, picked.minute);

      // Format to HH:mm (24 hour format)
      controller.text = DateFormat("HH:mm").format(dt);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Add New Booking',
          style: GoogleFonts.lato(
            color: const Color(0xFFFF7F50),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BuildTextField(
                label: 'Booking Id',
                hint: '',
                controller: controller.bookingIdController,
                readOnly: true,
              ),
              const SizedBox(height: 20),

              BuildTextField(
                label: 'Pickup Location',
                hint: 'Enter pickup location',
                controller: controller.pickupLocationController,
              ),
              const SizedBox(height: 20),

              BuildTextField(
                label: 'Dropoff Location',
                hint: 'Enter drop location',
                controller: controller.dropoffLocationController,
              ),
              const SizedBox(height: 20),

              // 🔥 DATE & TIME PICKERS
              Row(
                children: [
                  // Pickup Date
                  Expanded(
                    child: BuildTextField(
                      label: 'Pickup Date',
                      hint: 'Select Date',
                      controller: controller.dateController,
                      readOnly: true,
                      onTap: () => pickDate(controller.dateController),
                    ),
                  ),
                  const SizedBox(width: 20),

                  // Pickup Time
                  Expanded(
                    child: BuildTextField(
                      label: 'Pickup Time',
                      hint: 'Select Time',
                      controller: controller.timeController,
                      readOnly: true,
                      onTap: () => pickTime(controller.timeController,context),
                    ),
                  ),
                  const SizedBox(width: 20),

                  // Dropoff Date
                  Expanded(
                    child: BuildTextField(
                      label: 'DropOff Date',
                      hint: 'Select Date',
                      controller: controller.dropTimeController,
                      readOnly: true,
                      onTap: () => pickDate(controller.dropTimeController),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              BuildTextField(
                label: 'Total Amount (₹)',
                hint: 'Enter total amount',
                controller: controller.totalAmountController,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),

              BuildTextField(
                label: 'Commission Amount (₹)',
                hint: 'Enter commission amount',
                controller: controller.commissionAmountController,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),

              // 🔽 TRIP TYPE DROPDOWN
              DropdownButtonFormField<String>(
                value: controller.tripTypeController.text.isEmpty
                    ? null
                    : controller.tripTypeController.text,
                decoration: InputDecoration(
                  labelText: "Trip Type",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: ["One Way", "Round"].map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: (value) {
                  controller.tripTypeController.text = value!;
                },
                validator: (value) =>
                value == null ? "Please select trip type" : null,
              ),

              const SizedBox(height: 20),

              // 🚗 VEHICLE TYPE DROPDOWN
              DropdownButtonFormField<String>(
                value: controller.vehicleTypeController.text.isEmpty
                    ? null
                    : controller.vehicleTypeController.text,
                decoration: InputDecoration(
                  labelText: "Vehicle Type",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: ["SUV", "Sedan", "Maruti"].map((vehicle) {
                  return DropdownMenuItem(
                    value: vehicle,
                    child: Text(vehicle),
                  );
                }).toList(),
                onChanged: (value) {
                  controller.vehicleTypeController.text = value!;
                },
                validator: (value) =>
                value == null ? "Please select vehicle type" : null,
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      await controller.addBooking();
                    } else {
                      Get.snackbar('Error', 'Please fix the errors in the form');
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF7F50),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Obx(
                        () => controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                      'Submit Booking',
                      style: GoogleFonts.lato(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
