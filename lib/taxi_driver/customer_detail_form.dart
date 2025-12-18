import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/controller/customer_detail_controller.dart';
import 'package:mobilecabpartnerr/widgets/buildTextField.dart';

import '../controller/enter_vehicle_detail_controller.dart';

class CustomerDetailForm extends StatefulWidget {
  const CustomerDetailForm({super.key});

  @override
  State<CustomerDetailForm> createState() => _CustomerDetailFormState();
}

class _CustomerDetailFormState extends State<CustomerDetailForm> {
  final CustomerDetailController controller=Get.find();
  final EnterVehicleDetailController vehicleController = Get.find();  // Add this
  late final String bookingId;
  final _formKey = GlobalKey<FormState>();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arguments = Get.arguments as Map<String, dynamic>?;
    bookingId = arguments?['booking_id']?.toString() ?? '';
    controller.bookingIdController.text = bookingId;
    controller.driverNumberController.text = vehicleController.driverNumberController.text;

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
          'Enter Customer Details',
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
              BuildTextField(label:'Booking Id', hint: ' ', controller:controller.bookingIdController ,readOnly: true,),
              const SizedBox(height: 20),
              BuildTextField(label:'Full Name', hint: 'Enter full name', controller:controller.customerNameController ,),
              const SizedBox(height: 20),
              BuildTextField(label:'Phone Number',hint: 'Enter phone number', controller: controller.customerPhoneController, keyboardType: TextInputType.phone),
              const SizedBox(height: 20),
              BuildTextField(label:'Location',hint: 'Enter location',controller: controller.locationController),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: Obx(() => ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : () {
                    if (_formKey.currentState!.validate())
                    {
                    controller.submitCustomerDetails(bookingId);

                    } else {
                      Get.snackbar('Error', 'Please fill all fields and upload all documents');
                    }

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF7F50),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                    'Accept Booking',
                    style: GoogleFonts.lato(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
